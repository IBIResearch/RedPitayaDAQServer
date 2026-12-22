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
download Julia 1.10 or later and go into the package manager mode by intering `]`.
Then with 
```
add RedPitayaDAQServer
```
the latest release of the Julia client is added. To install a different version, please consult the [Pkg documentation](https://pkgdocs.julialang.org/dev/managing-packages/#Adding-packages). The Julia client and the RedPitaya image have to be from the same release: connecting throws an error if the minor versions of the client, the server and the FPGA image differ, for example 0.11 and 0.12.

To try out the Julia examples one can either download them from Github directly, clone the whole repository or use the alternative way of installing Julia packages described [here](building.md#Developing-Julia-Client-Library).
## Network Connection
The system as provided here should not be made accessible from the internet since it uses a default public password and ssh-key.

### DHCP Server on the Computer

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

### Static IP Address

Without a DHCP server you can give a board a fixed address. Log in over ssh (password `root`):
```
ssh root@rp-f?????.local
```
where `f?????` are the last six digits of the MAC address printed on the board. Open `/etc/dhcpcd.conf`, for example with `nano`, and replace the lines
```
interface eth0
fallback static_eth0
```
by
```
interface eth0
static ip_address=192.168.1.101/24
static routers=192.168.1.1
static domain_name_servers=192.168.1.1
```
with your own addresses; each board needs a different one. The system of the board runs in memory, so save the change to the SD card, then restart the board:
```
lbu commit -d
reboot
```
The computer must be in the same network, here for example with the address 192.168.1.1 and the netmask 255.255.255.0.

If you leave the file as it is, the board asks for an address by DHCP. Without an answer within 20 s it uses 192.168.1.100, so a single board can be connected to a computer without any configuration. Several boards would all get this same address.

A new SD card image replaces this setting. Keep a copy of the file, or enter it again.

### Internet Access of the Board

If you need internet at your RedPitaya you need to configure the firewall to allow this using iptables. In this repository there is in the `scripts` directory a script `rp-internet.sh` where you need to change the network adapters to allow traffic going from the internet network adapter to the RedPitaya network adapter.
