# Building JaxonOS

Use Debian 13 Trixie amd64. Recommended build host: 8 GiB RAM and 35 GiB free disk space. Install `live-build debootstrap xorriso squashfs-tools dosfstools mtools rsync`, then run `sudo ./build/build-iso.sh`. Test the resulting ISO in a virtual machine before writing it to USB. The prototype has no disk installer.
