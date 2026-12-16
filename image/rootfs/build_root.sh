#!/bin/sh
# Builds the diskless Alpine root file system in an emulated armv7 Alpine container:
# package cache and server build on the SD card folder, configuration as apkovl.
# Input: /media/mmcblk0p1/apps/RedPitayaDAQServer (server checkout), /in/etc, /epoch (commit
# time, used where the build would otherwise write the current time).
# Output: /out/red-pitaya.apkovl.tar.gz, /out/cache, /out/apps, and the package records
# /out/apk-installed.txt, /out/cache.sha256 and /out/apk-not-cached.txt.
set -eu
SOURCE_DATE_EPOCH=$(cat /epoch)
alpine_url=http://dl-cdn.alpinelinux.org/alpine/v${ALPINE_BRANCH:?}
sd=/media/mmcblk0p1
app=$sd/apps/RedPitayaDAQServer
passwd=root

mkdir -p $sd/cache /etc/apk /out
ln -sfn $sd/cache /etc/apk/cache
cp -r /in/etc/. /etc/

echo $alpine_url/main > /etc/apk/repositories
echo $alpine_url/community >> /etc/apk/repositories

apk update
# The container image's packages must be at the repository's versions to be cacheable.
apk upgrade --available
# base system; ssh; network address, mDNS name (avahi needs dbus), clock; iptables for
# the hardware tests; git and compilers for `make server` on the board;
# expect (scripts/add_key); interactive conveniences
apk add alpine-base openssh dhcpcd avahi dbus chrony iptables git build-base expect htop nano dos2unix bc less

for s in bootmisc hostname hwdrivers modloop swclock sysctl syslog seedrng; do rc-update add $s boot; done
for s in killprocs mount-ro savecache; do rc-update add $s shutdown; done
for s in devfs dmesg mdev; do rc-update add $s sysinit; done
for s in avahi-daemon chronyd dhcpcd local sshd; do rc-update add $s default; done

sed -i 's/^#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
chmod 400 /etc/ssh/*

mkdir -p /root/.ssh
cp $app/rootkey.pub /root/.ssh/authorized_keys
# Fixed salt and date of the last password change, so that two builds give the same
# /etc/shadow. The password is public; the salt protects nothing here.
echo "root:$(cryptpw -m sha512 -S redpitayadaq $passwd)" | chpasswd -e
sed -i -E "s/^(root:[^:]*:)[0-9]*:/\1$((SOURCE_DATE_EPOCH / 86400)):/" /etc/shadow

setup-hostname red-pitaya
sed -i 's/^# LBU_MEDIA=.*/LBU_MEDIA=mmcblk0p1/' /etc/lbu/lbu.conf

cat > /root/.profile <<'EOF_CAT'
alias rw='mount -o rw,remount /media/mmcblk0p1'
alias ro='mount -o ro,remount /media/mmcblk0p1'
EOF_CAT

cat >> /etc/fstab <<'EOF_CAT'
/dev/mmcblk0p1 /media/mmcblk0p1 vfat rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro 0 0
tmpfs / tmpfs rw,relatime,size=1048576k,mode=755 0 0
EOF_CAT

cat > /etc/motd <<'EOF_CAT'
Welcome to the Red Pitaya DAQ Server Alpine Linux!

Please head to ~/apps/RedPitayaDAQServer for working with the server and its components.
For further help please refer to the documentation at https://ibiresearch.github.io/RedPitayaDAQServer/dev/index.html.
EOF_CAT

ln -sfn $sd/apps /root/apps

lbu add root
lbu delete etc/resolv.conf
lbu delete root/.ash_history
# /etc/hosts and /etc/mtab come from Docker, not from the image
lbu exclude etc/hosts etc/mtab
# The dbus service creates /etc/machine-id at boot, so every board gets its own.
lbu exclude etc/machine-id

git config --global --add safe.directory $app
git config --global --add safe.directory $app/libs/scpi-parser

make -C $app server

lbu include /etc/init.d
lbu package /out/red-pitaya.apkovl.tar.gz

# The board installs the world from the SD card cache without network, and apk 3 with
# --initramfs-diskless-boot reports success with nothing installed when a package is
# missing. `apk add` does not cache the container image's packages, so fetch them, then
# repeat the board's offline install into an empty root.
apk cache download
rm -rf /tmp/sysroot && mkdir -p /tmp/sysroot/etc/apk
apk add --root /tmp/sysroot --initdb --quiet
cp -a /etc/apk/keys /etc/apk/repositories /etc/apk/world /tmp/sysroot/etc/apk/
ln -sfn $sd/cache /tmp/sysroot/etc/apk/cache
apk add --root /tmp/sysroot --no-network $(cat /etc/apk/world)
test -e /tmp/sysroot/sbin/init
rm -rf /tmp/sysroot

cp -r $sd/cache /out/cache
cp -r $sd/apps /out/apps
apk list --installed | sort > /out/apk-installed.txt
(cd $sd/cache && sha256sum *.apk) > /out/cache.sha256

# apk does not store packages without files (metapackages such as alpine-base) in the
# cache. Every other installed package must be there, or the board cannot install it.
apk list --installed | cut -d' ' -f1 | sort > /tmp/installed
(cd $sd/cache && ls *.apk) | sed -E 's/\.[0-9a-f]{8}\.apk$//' | sort > /tmp/cached
comm -23 /tmp/installed /tmp/cached > /out/apk-not-cached.txt
for p in $(cat /out/apk-not-cached.txt); do
  name=$(echo "$p" | sed -E 's/-[^-]+-r[0-9]+$//')
  test "$(apk info -L "$name" | grep -c .)" -le 1 \
    || { echo "$p has files but is not in the SD card's package cache" >&2; exit 1; }
done
