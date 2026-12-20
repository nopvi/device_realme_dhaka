# realme Note 80 (RMX5388, dhaka) device tree

LineageOS and AOSP device configuration for the realme Note 80, based on the Unisoc UMS9230 platform.

- Android target: 16; vendor base: Android 13
- Kernel: 5.15.189
- Partition layout: A/B with dynamic partitions
- Boot image headers: version 4

## Build

Place the device, kernel, and vendor trees in the paths expected by their build files. The vendor path currently used by this tree is `vendor/realme/dhaka`. Then run `lunch lineage_dhaka-userdebug` or `lunch aosp_dhaka-userdebug` from an initialized Android source tree.

To refresh blobs from a mounted firmware dump, run `./extract-files.sh /path/to/fw_dump/mounted`, then `./setup-makefiles.sh`.

The stock `vendor_dlkm` image has a damaged EROFS directory index, so its modules could not be recovered.

## License

No repository-level license file is present. Check file headers and upstream project terms before redistribution.
