# syntax=docker/dockerfile:1.7
#
# Builds the SD card image. Run from the root of a git clone (not a worktree):
#
#   docker build -f image/Dockerfile --build-context bitfiles=<folder> --output build/image .
#
# <folder> holds daq_xc7z010clg400-1.bit and daq_xc7z020clg400-1.bit. The image contains a
# clone of the commit checked out in the build context (HEAD); uncommitted changes outside
# image/ are not in it. Docker must run linux/arm/v7 containers (QEMU user emulation;
# Docker Desktop has it, Docker Engine needs it registered once).
#
# Output: the SD card zip, its SHA-256, and a CycloneDX SBOM of everything that went into
# the image or built it.

# ---------------------------------------------------------------------------------------
# Versions. Every download is pinned by digest, commit or SHA-256; apt installs from the
# Debian snapshot of the base image's date. Alpine packages are the latest of the branch
# at build time; the SBOM lists them.
ARG DEBIAN_IMAGE=debian:trixie-20261123-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG DEBIAN_SNAPSHOT=20261123T000000Z
ARG ARM_GNU_VERSION=13.3.rel1
ARG ARM_GNU_SHA256=95c011cee430e64dd6087c75c800f04b9c49832cc1000127a92a97f9c8d83af4
ARG LOPPER_COMMIT=5f1c62dc0226054bc9ea57b75127715765119842
ARG EMBEDDEDSW_COMMIT=c0aed2eff7a30f307238ec853fa8fbc45dcabdda
ARG BOOTGEN_COMMIT=7a2efe227896df91e57f7d4bd32a7a60c2b1afde
ARG LINUX_VERSION=6.18.67
ARG LINUX_SHA256=5101aecb9198c8153f6915b5f5186333b8e5f01b7f19ae465f39c14dc3a0a54c
# red-pitaya-notes commit that image/kernel/linux-6.18.patch, cma.c, xilinx_devcfg.c and
# xilinx_zynq_defconfig come from
ARG RPN_COMMIT=71c3402a015df6136bdb751e8b1531388b8e4f92
ARG UBOOT_VERSION=2026.10
ARG UBOOT_SHA256=2f880997fd893bc73f9bb17ae41c1eb6042bcbeda0d4a26b5eefe31db4fd0740
ARG ALPINE_BRANCH=3.25
ARG ALPINE_IMAGE=alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc
ARG ALPINE_UBOOT_VERSION=3.25.0
ARG ALPINE_UBOOT_SHA256=7861ab8c2f303486887132803eaa7c763a0e0fe8a130e7993688c9d6bcb6d448

# ---------------------------------------------------------------------------------------
# x86-64 tools: ARM Linux cross compiler with the kernel and U-Boot build dependencies,
# FSBL tool chain (arm-none-eabi, lopper, embeddedsw), bootgen
FROM ${DEBIAN_IMAGE} AS tools

ARG DEBIAN_SNAPSHOT
RUN sed -i \
      -e "s|^URIs: http://deb.debian.org/debian$|URIs: http://snapshot.debian.org/archive/debian/${DEBIAN_SNAPSHOT}|" \
      -e "s|^URIs: http://deb.debian.org/debian-security$|URIs: http://snapshot.debian.org/archive/debian-security/${DEBIAN_SNAPSHOT}|" \
      /etc/apt/sources.list.d/debian.sources \
 && ! grep -q deb.debian.org /etc/apt/sources.list.d/debian.sources \
 && apt-get -o Acquire::Check-Valid-Until=false update \
 && apt-get install -y --no-install-recommends \
      bc bison ca-certificates cpio curl device-tree-compiler file flex g++ gcc \
      gcc-arm-linux-gnueabihf git kmod libc6-dev libgnutls28-dev libssl-dev make patch \
      python3 python3-dev python3-setuptools python3-venv squashfs-tools swig \
      u-boot-tools xxd xz-utils zip \
 && rm -rf /var/lib/apt/lists/*

# Bare-metal compiler for the FSBL
ARG ARM_GNU_VERSION
ARG ARM_GNU_SHA256
ADD --checksum=sha256:${ARM_GNU_SHA256} \
    https://developer.arm.com/-/media/Files/downloads/gnu/${ARM_GNU_VERSION}/binrel/arm-gnu-toolchain-${ARM_GNU_VERSION}-x86_64-arm-none-eabi.tar.xz /tmp/arm.tar.xz
RUN mkdir -p /opt/arm-none-eabi \
 && tar -xJf /tmp/arm.tar.xz --strip-components=1 -C /opt/arm-none-eabi \
 && rm /tmp/arm.tar.xz

# lopper and the build tools of the embeddedsw scripts, at the versions that built the
# FSBL tested on the boards
ARG LOPPER_COMMIT
RUN python3 -m venv /opt/fsbl-venv \
 && /opt/fsbl-venv/bin/pip install --no-cache-dir \
      anytree==2.12.1 cmake==3.31.10 configparser==7.3.0 humanfriendly==10.0 \
      ninja==1.13.2 packaging==24.2 pcpp==1.30 pylibfdt==1.7.2.post2 pyyaml==6.0.2 \
      ruamel.yaml==0.18.10 ruamel.yaml.clib==0.2.15 setuptools==75.8.0 six==1.17.0 \
      "lopper @ git+https://github.com/Xilinx/lopper.git@${LOPPER_COMMIT}"

# FSBL sources
ARG EMBEDDEDSW_COMMIT
RUN git init -q /opt/embeddedsw \
 && git -C /opt/embeddedsw fetch -q --depth 1 https://github.com/Xilinx/embeddedsw.git ${EMBEDDEDSW_COMMIT} \
 && git -C /opt/embeddedsw checkout -q FETCH_HEAD \
 && rm -rf /opt/embeddedsw/.git

# bootgen, which writes boot.bin
ARG BOOTGEN_COMMIT
RUN git init -q /tmp/bootgen \
 && git -C /tmp/bootgen fetch -q --depth 1 https://github.com/Xilinx/bootgen.git ${BOOTGEN_COMMIT} \
 && git -C /tmp/bootgen checkout -q FETCH_HEAD \
 && make -C /tmp/bootgen -j4 \
 && install -m 755 /tmp/bootgen/build/bin/bootgen /usr/local/bin/bootgen \
 && rm -rf /tmp/bootgen

ENV PATH=/opt/fsbl-venv/bin:/opt/arm-none-eabi/bin:$PATH \
    ESW_REPO=/opt/embeddedsw \
    LOPPER_DTC_FLAGS="-b 0 -@"

# Parallel make jobs; the default leaves two cores free
ARG JOBS
ENV JOBS=${JOBS}

# ---------------------------------------------------------------------------------------
# Server checkout for the SD card: a clone of the build context's HEAD with submodules,
# plus the bitfiles. /epoch holds the commit time, which every stage uses as the build
# time (SOURCE_DATE_EPOCH), so that two builds of one commit give the same files.
FROM tools AS source
COPY . /context
COPY --from=bitfiles daq_xc7z010clg400-1.bit daq_xc7z020clg400-1.bit /bitfiles/
RUN test -d /context/.git \
      || { echo "The build context must be a git clone with a .git folder (a worktree does not work)." >&2; exit 1; } \
 && git -C /context log -1 --format=%ct HEAD > /epoch \
 # The reflogs of the clone record this identity and time.
 && export GIT_COMMITTER_NAME=builder GIT_COMMITTER_EMAIL=builder@red-pitaya-image \
      GIT_COMMITTER_DATE="@$(cat /epoch) +0000" \
 && git clone -q --no-checkout /context /out/RedPitayaDAQServer \
 && cd /out/RedPitayaDAQServer \
 && git checkout -q "$(git -C /context rev-parse HEAD)" \
 && git submodule -q update --init \
 && git remote set-url origin https://github.com/IBIResearch/RedPitayaDAQServer.git \
 && mkdir -p bitfiles && cp /bitfiles/*.bit bitfiles/ \
 && mkdir /sbom \
 && git rev-parse HEAD > /sbom/commit \
 && git submodule --quiet foreach --recursive 'echo "$displaypath $(git rev-parse HEAD)"' > /sbom/submodules.txt \
 && (cd bitfiles && sha256sum *.bit) > /sbom/bitfiles.sha256

# ---------------------------------------------------------------------------------------
# FSBL from the committed PS export (image/hw/sdt). The build directory is fixed, because
# the FSBL contains the source paths of its assertions.
FROM tools AS fsbl
COPY image/hw/sdt /in/sdt
COPY --from=source /epoch /epoch
WORKDIR /work
RUN export SOURCE_DATE_EPOCH=$(cat /epoch) \
 && P=$ESW_REPO/scripts/pyesw \
 && python3 $P/repo.py -st $ESW_REPO \
 && python3 $P/create_bsp.py -t zynq_fsbl -s /in/sdt/system-top.dts -p ps7_cortexa9_0 -w bsp -r .repo.yaml \
 && python3 $P/build_bsp.py -d bsp \
 && python3 $P/create_app.py -t zynq_fsbl -d bsp -w app -r .repo.yaml \
 && python3 $P/build_app.py -w app \
 && mkdir /out && cp app/build/zynq_fsbl.elf /out/fsbl.elf

# ---------------------------------------------------------------------------------------
# Linux kernel.org 6.18 with the red-pitaya-notes patches (/dev/xdevcfg, /dev/cma), the
# modules as modloop, and the device tree
FROM tools AS kernel
ARG LINUX_VERSION
ARG LINUX_SHA256
ADD --checksum=sha256:${LINUX_SHA256} \
    https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-${LINUX_VERSION}.tar.xz /dl/linux.tar.xz
COPY image/kernel /in/kernel
COPY --from=source /epoch /epoch
WORKDIR /work
RUN mkdir linux-6.18 \
 && tar -xJf /dl/linux.tar.xz --strip-components=1 -C linux-6.18 \
 && patch -p0 < /in/kernel/linux-6.18.patch \
 && cp /in/kernel/cma.c /in/kernel/xilinx_devcfg.c linux-6.18/drivers/char/ \
 && cp /in/kernel/xilinx_zynq_defconfig linux-6.18/arch/arm/configs/
WORKDIR /work/linux-6.18
ENV KBUILD_BUILD_USER=builder KBUILD_BUILD_HOST=red-pitaya-image
RUN export SOURCE_DATE_EPOCH=$(cat /epoch) KBUILD_BUILD_TIMESTAMP="@$(cat /epoch)" \
 && jobs=${JOBS:-$(( $(nproc) > 2 ? $(nproc) - 2 : 1 ))} \
 && make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- xilinx_zynq_defconfig \
 # Kconfig would otherwise ask for new options and take their defaults without notice.
 && test -z "$(make -s ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- listnewconfig)" \
 && make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- LOADADDR=0x8000 -j"$jobs" uImage modules \
 && grep -qx 'CONFIG_XILINX_DEVCFG=y' .config \
 && grep -qx 'CONFIG_DEVMEM=y' .config \
 && grep -qx '# CONFIG_STRICT_DEVMEM is not set' .config \
 && krel=$(make -s ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- kernelrelease) \
 && make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- INSTALL_MOD_PATH=/work/modroot modules_install \
 && rm -f /work/modroot/lib/modules/$krel/build \
 && mkdir /out \
 && cp arch/arm/boot/uImage /out/ \
 && env -u SOURCE_DATE_EPOCH mksquashfs /work/modroot/lib /out/modloop -b 1048576 -comp xz -Xdict-size 100% -noappend -all-root \
      -mkfs-time $SOURCE_DATE_EPOCH -all-time $SOURCE_DATE_EPOCH \
 && cpp -nostdinc -I include -I arch/arm/boot/dts/xilinx -I scripts/dtc/include-prefixes \
      -undef -D__DTS__ -x assembler-with-cpp /in/kernel/zynq-red-pitaya.dts -o /work/devicetree.pp \
 && dtc -@ -I dts -O dtb -W no-unit_address_vs_reg -o /out/devicetree.dtb /work/devicetree.pp \
 && echo "$krel" > /out/kernelrelease

# ---------------------------------------------------------------------------------------
# U-Boot from the release sources, with the board's device tree, defconfig and default
# environment added
FROM tools AS uboot
ARG UBOOT_VERSION
ARG UBOOT_SHA256
ADD --checksum=sha256:${UBOOT_SHA256} \
    https://source.denx.de/u-boot/u-boot/-/archive/v${UBOOT_VERSION}/u-boot-v${UBOOT_VERSION}.tar.gz /dl/u-boot.tar.gz
COPY image/uboot /in/uboot
COPY --from=source /epoch /epoch
WORKDIR /work/u-boot
RUN export SOURCE_DATE_EPOCH=$(cat /epoch) \
 && tar -xzf /dl/u-boot.tar.gz --strip-components=1 \
 && test "$(grep -c -P '^\tzynq-zybo-z7\.dtb' arch/arm/dts/Makefile)" = 1 \
 && sed -i 's|^\tzynq-zybo-z7.dtb|\tzynq-zybo-z7.dtb \\\n\tzynq-red-pitaya.dtb|' arch/arm/dts/Makefile \
 && cp /in/uboot/zynq-red-pitaya.dts arch/arm/dts/ \
 && cp /in/uboot/zynq_red_pitaya_defconfig configs/ \
 && cp /in/uboot/red-pitaya-default.env board/xilinx/zynq/ \
 && make ARCH=arm zynq_red_pitaya_defconfig \
 # Every option of the defconfig must survive Kconfig (renamed options vanish silently).
 && grep -v '^#' configs/zynq_red_pitaya_defconfig | grep . | while IFS= read -r line; do \
      grep -qxF "$line" .config || { echo "not in .config: $line" >&2; exit 1; }; done \
 && jobs=${JOBS:-$(( $(nproc) > 2 ? $(nproc) - 2 : 1 ))} \
 && make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- -j"$jobs" all \
 && mkdir /out && cp u-boot.bin /out/

# ---------------------------------------------------------------------------------------
# Alpine root file system, built in an emulated armv7 container: package cache, server
# build, apkovl
FROM --platform=linux/arm/v7 ${ALPINE_IMAGE} AS rootfs
ARG ALPINE_BRANCH
COPY --from=source /out/RedPitayaDAQServer /media/mmcblk0p1/apps/RedPitayaDAQServer
COPY --from=source /epoch /epoch
COPY image/rootfs/etc /in/etc
COPY image/rootfs/build_root.sh /in/
RUN sh /in/build_root.sh

# ---------------------------------------------------------------------------------------
# SD card content, zip and SBOM
FROM tools AS assemble
ARG ALPINE_BRANCH
ARG ALPINE_UBOOT_VERSION
ARG ALPINE_UBOOT_SHA256
ADD --checksum=sha256:${ALPINE_UBOOT_SHA256} \
    https://dl-cdn.alpinelinux.org/alpine/v${ALPINE_BRANCH}/releases/armv7/alpine-uboot-${ALPINE_UBOOT_VERSION}-armv7.tar.gz /dl/alpine-uboot.tar.gz
COPY --from=fsbl /out/fsbl.elf /work/boot/
COPY --from=uboot /out/u-boot.bin /work/boot/
COPY --from=kernel /out /work/kernel
COPY --from=rootfs /out /work/rootfs
COPY --from=source /sbom /work/source
COPY --from=source /epoch /epoch
COPY image/boot.bif image/uEnv.txt image/sbom.py /in/
WORKDIR /work
# initramfs of Alpine, without the parts that the modloop and the apkovl provide. All
# archives get sorted entries and the commit time as file time.
RUN export SOURCE_DATE_EPOCH=$(cat /epoch) LC_ALL=C \
 && mkdir initramfs \
 && tar -xzf /dl/alpine-uboot.tar.gz -O ./boot/initramfs-lts | gunzip | (cd initramfs && cpio -id --quiet) \
 && rm -rf initramfs/etc/modprobe.d initramfs/lib/firmware initramfs/lib/modules initramfs/var \
 && find initramfs -exec touch -h -d @$SOURCE_DATE_EPOCH {} + \
 && (cd initramfs && find . | sort | cpio --quiet --reproducible -o -H newc | gzip -9 -n) > initrd.gz \
 && mkdir sd \
 && mkimage -A arm -T ramdisk -C gzip -d initrd.gz sd/uInitrd \
 && (cd boot && bootgen -arch zynq -image /in/boot.bif -w on -o /work/sd/boot.bin) \
 && cp kernel/uImage kernel/modloop kernel/devicetree.dtb /in/uEnv.txt sd/ \
 && cp -r rootfs/cache rootfs/apps sd/ \
 # An index without file system data (times, inodes); git refreshes it on the board.
 && for r in sd/apps/RedPitayaDAQServer sd/apps/RedPitayaDAQServer/libs/scpi-parser; do \
      git -C $r -c safe.directory='*' read-tree HEAD || exit 1; done \
 && mkdir apkovl \
 && tar -xzpf rootfs/red-pitaya.apkovl.tar.gz --same-owner -C apkovl \
 && (cd apkovl && tar -c --sort=name --mtime=@$SOURCE_DATE_EPOCH --numeric-owner --format=gnu $(ls -A)) \
      | gzip -9 -n > sd/red-pitaya.apkovl.tar.gz \
 && find sd -exec touch -h -d @$SOURCE_DATE_EPOCH {} + \
 && name=red-pitaya-alpine-${ALPINE_BRANCH}-armv7-$(cut -c1-7 source/commit) \
 && mkdir /result \
 && (cd sd && find . -mindepth 1 -printf '%P\n' | sort | zip -q -X -@ /result/$name.zip) \
 && (cd /result && sha256sum $name.zip > $name.zip.sha256)

# sbom.py reads the versions from the environment, where RUN finds these ARGs.
ARG DEBIAN_IMAGE
ARG DEBIAN_SNAPSHOT
ARG ARM_GNU_VERSION
ARG ARM_GNU_SHA256
ARG LOPPER_COMMIT
ARG EMBEDDEDSW_COMMIT
ARG BOOTGEN_COMMIT
ARG LINUX_VERSION
ARG LINUX_SHA256
ARG RPN_COMMIT
ARG UBOOT_VERSION
ARG UBOOT_SHA256
ARG ALPINE_IMAGE
ARG ALPINE_BRANCH
ARG ALPINE_UBOOT_VERSION
ARG ALPINE_UBOOT_SHA256
RUN export SOURCE_DATE_EPOCH=$(cat /epoch) \
 && dpkg-query -W -f '${Package} ${Version} ${Architecture}\n' > /work/dpkg.txt \
 && pip list --format=json > /work/pip.json \
 && name=$(basename /result/*.zip .zip) \
 && python3 /in/sbom.py /work /result/$name.zip > /result/$name.cdx.json

FROM scratch
COPY --from=assemble /result /
