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
and enter `make server`. This will compile the library, the server, and some example applications. It also installs the script that starts the server at boot and again after a crash.

The system of the board runs in memory, so save the start script to the SD card and restart the board:
```
lbu commit -d
reboot
```
The DAQ server then runs automatically and you can access it via TCP.

These steps are only needed if you update or change the server on a board by hand. The SD card image of a release contains the built server and the start script.

## Developing Julia Client Library
Another option when installing the Julia client is to add the package with the  `dev` command:
```
dev RedPitayaDAQServer
```
in the package mode `]`.

This installs the package in development mode and puts the files into `~/.julia/dev/RedPitayaDAQServer/`. There you can the also modify the files, which is handy when trying out the examples. You need to manually `git pull` if you want to get updates, i.e. Julia will not update developed packages automatically.

## Alpine Linux

* The root folder is a file system in RAM with a size of 1 GB. Packages installed with `apk add`
are lost at the next reboot unless the configuration is saved to the SD card with `lbu commit`.
