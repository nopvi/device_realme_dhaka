# Device tree for realme RMX5388 (RE647C)

- Board: ums9230_dhaka
- SoC: Unisoc ums9230
- Android: 16 (BP2A.250605.031.A3), vendor 13 (TP1A.220624.014)
- Kernel: 5.15.189 (android13)
- Layout: A/B, dynamic partitions in a 8.95 GiB super image
- Boot headers: boot 4, vendor_boot 4, init_boot 4

Build with `lunch lineage_RE647C-userdebug` after placing the vendor tree at
`vendor/realme/RE647C`. Run `./extract-files.sh /path/to/fw_dump/mounted` to
refresh proprietary blobs and `./setup-makefiles.sh` to refresh copy rules.

Kernel modules are taken from the vendor boot ramdisk and from system_dlkm.
Known limitation: the stock vendor_dlkm image has a damaged EROFS directory
index, so modules from that partition could not be recovered.
