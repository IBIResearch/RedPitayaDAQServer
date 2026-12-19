# Installation
The RedPitayaDAQServer project uses a custom RedPitaya image. It consists of an Alpine Linux with some development tools installed, as well as the server and the FPGA images; its Linux kernel carries the drivers of the [red-pitaya-notes](https://github.com/pavel-demin/red-pitaya-notes) project for loading FPGA images and allocating contiguous memory. The Linux image reserves the upper 128 MB of main memory for the FPGA, which is used as a buffer for recording the data from the ADCs. The latest releases of the project can be downloaded [here](https://github.com/IBIResearch/RedPitayaDAQServer/releases).

To install the project on a RedPitaya, format an SD card in FAT32 and enable the bootable flag. On Linux this can be done with:
```
sudo fdisk /dev/sdb
```
on the correct device. In the prompt create a new partition with `n` and change its type to FAT32 with the `t` command and the hex code `b`. With the command `a` the bootable flag can be toggled. Finish formatting with the `w` command.

Afterwards a file system can be created with:
```
sudo mkfs -t vfat /dev/sdb1
```
To finish installing the RedPitaya, simply unzip one of the releases and copy the files into the now empty and formatted SD card.

When the RedPitaya is now booted, the server should start and load the FPGA image. One can then use a client to connect. If loading fails, for example because of a damaged bitfile, the server tries again at every connection and closes it if that fails too; the log of the server then contains an error.

The client library provided with the project is not an executable program, but it can be used to implement one. The library encapsulates the communication with the server and implements various optimizations. As the communication with the server is language agnostic one could therefore implement their own client in a different language. The Julia reference client library found in `src/client/julia`, the [SCPI commands](scpi.md) and the sections on the signal [acquisition](acquisition.md) and [generation](generation.md) are starting points for such a custom client.

## Julia Client
To use the provided Julia client library you need to install RedPitayaDAQServer Julia package within Julia. To this end 
download Julia 1.7 or later and go into the package manager mode by intering `]`.
Then with 
```
add RedPitayaDAQServer
```
the latest release of the Julia client is added. To install a different version, please consult the [Pkg documentation](https://pkgdocs.julialang.org/dev/managing-packages/#Adding-packages). The Julia client and the RedPitaya image should be from the same release to avoid errors due to communication protocol changes.

To try out the Julia examples one can either download them from Github directly, clone the whole repository or use the alternative way of installing Julia packages described [here](installation.md#julia-client-library).
# Network Connection
The system as provided here should not be made accessible from the internet since it uses a default public password and ssh-key.

One possible configuration to run single or a cluster of RedPitayas is to directly connect them with the measurement computer. In case of a cluster one can use a switch such that only a single network connector is required. In case that the measurement computer has no free ethernet port one can use a USB network adapter.


In order to get this setup running you need to install a dhcp server on the measurement computer, such as `dhcpd`, and give the measurement computer a static IP address (e.g. 192.168.1.1). This can be installed with 
```
sudo apt-get install isc-dhcp-server
```

One can then edit the `/etc/dhcp/dhcpd.conf` configuration file with a setup similar to the following example:
```
subnet 192.168.1.0 netmask 255.255.255.0 {
        interface ????;

        #range dynamic-bootp 192.168.1.100 192.168.1.102;
        option broadcast-address 192.168.1.255;
        option routers 192.168.1.1;

        host rp1 {
                hardware ethernet 00:26:32:F0:70:83;
                fixed-address 192.168.1.100;
        }

        host rp2 {
                hardware ethernet 00:26:32:F0:92:97;
                fixed-address 192.168.1.101;
        }

        host rp3 {
                hardware ethernet 00:26:32:F0:61:F5;
                fixed-address 192.168.1.102;
        }
}
```
The example defines three fixed IP addresses for three RedPitayas based on their MAC addresses. You may also need to specify DNS servers or alternatively create a network with a range of IPs (e.g. 192.168.1.100-105).

Afterwards with
```
service isc-dhcp-server start
```
or 
```
service isc-dhcp-server restart 
```
one can start the DHCP service and should see the RedPitayas using the DHCP protocol to get their IP addresses with:
```
journalctl -f -u isc-dhcp-server
```
This displays the latest log messages of the DHCP service. 

If you need internet at your RedPitaya you need to configure the firewall to allow this using iptables. In this repository there is in the `scripts` directory a script `rp-internet.sh` where you need to change the network adapters to allow traffic going from the internet network adapter to the RedPitaya network adapter.
# Building Components

## SD Card Image
The SD card image is built by `image/Dockerfile` with a single `docker build` command. It runs on Linux, Windows and macOS and needs only Docker with BuildKit and an internet connection. Docker must be able to run `linux/arm/v7` containers: Docker Desktop can do this out of the box; with Docker Engine on Linux, register QEMU user emulation once, e.g. with
```
docker run --privileged --rm tonistiigi/binfmt --install arm
```

Docker Engine is open source (Apache 2.0) and free for any use. Docker Desktop requires a paid subscription for commercial use in companies with 250 or more employees or more than USD 10 million annual revenue. Free alternatives are Docker Engine installed in a Linux distribution under WSL2 on Windows, or [Rancher Desktop](https://rancherdesktop.io/), which runs Docker Engine on Windows and macOS.

The build takes the FPGA images as a required input: a folder with `daq_xc7z010clg400-1.bit` and `daq_xc7z020clg400-1.bit`, either built as described [below](#FPGA-Images) or taken from a release. From the root of a git clone of the repository (not a `git worktree`, whose `.git` points outside the build context) run
```
docker build -f image/Dockerfile --build-context bitfiles=<folder> --output build/image .
```

The image contains a clone of the checked-out commit (`HEAD`) with the server built on the target architecture; uncommitted changes outside `image/` are not included. `build/image` then holds
* `red-pitaya-alpine-<alpine version>-armv7-<commit>.zip`, the files for the SD card,
* its SHA-256 checksum in a `.zip.sha256` file,
* a CycloneDX SBOM (`.cdx.json`) that lists every package and source that went into the image or was used to build it, with versions and checksums.

All file dates in the image are set to the commit time, so building the same commit with the same bitfiles twice gives byte-identical zips.

Every download is pinned by version and checksum in the `ARG` block at the top of `image/Dockerfile`; to update a component, change its version and checksum there. The Alpine packages are the latest of the Alpine branch at build time; the SBOM records the versions that were used. The configuration of the Zynq processing system (`image/hw/sdt`), from which the first-stage boot loader is built, is committed. It only needs to be regenerated with Vivado 2025.1 when the processing system configuration changes:
```
vivado -mode batch -nojournal -nolog -source image/hw/export_ps.tcl
sdtgen image/hw/sdt.tcl
```

## FPGA Images
To build the FPGA images yourself, install [Vivado 2025.1](https://www.xilinx.com/support/download/index.html/content/xilinx/en/downloadNav/vivado-design-tools/archive.html) and clone the project with

```
git clone https://github.com/IBIResearch/RedPitayaDAQServer
```

Then switch into this directory. With
```
make daq_bitfiles
```
one can build both the 7010 and the 7020 versions of the FPGA image into `bitfiles/`. Further options are described in [FPGA Development](fpga.md).

## Server

To build the RedPitaya server connect the RedPitaya to your local network and access the device via ssh:
```
ssh root@rp-f?????.local
```
where ????? is the ID that is printed on the RedPitaya. The default password is `root`.
After logging into the RedPitaya go to the folder
```
/root/apps/
```
and clone the RedPitayaDAQServer project if it does not exist already:
```
git clone https://github.com/IBIResearch/RedPitayaDAQServer
```
Sometimes you might need to make the file system writable by entering
```
mount -o remount,rw /dev/mmcblk0p1
```
Then cd into RedPitayaDAQServer
```
cd /root/apps/RedPitayaDAQServer
```
and enter `make server`. This will compile the library, the server, and some example applications. After you restart the RedPitaya the DAQ server will automatically run and you can access it via TCP.
## Developing Julia Client Library
Another option when installing the Julia client is to add the package with the  `dev` command:
```
dev RedPitayaDAQServer
```
in the package mode `]`.

This installs the package in development mode and puts the files into `~/.julia/dev/RedPitayaDAQServer/`. There you can the also modify the files, which is handy when trying out the examples. You need to manually `git pull` if you want to get updates, i.e. Julia will not update developed packages automatically.
