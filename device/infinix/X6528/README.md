# Android device tree for Infinix HOT 40i (X6528)

Generated from a stock firmware dump (X6528-F069-T-OP-V1996-250917, Android 13 / TP1A.220624.014).
This is a bring-up skeleton intended for a custom ROM build (LineageOS-style). It is **not** a complete, booting tree out of the box.

## Device specifications

| Basic                   | Spec Sheet                                              |
| ----------------------- | ------------------------------------------------------- |
| SoC                     | Unisoc T606/T616 (ums9230)                              |
| CPU                     | Octa-core (2x Cortex-A75 + 6x Cortex-A55)               |
| GPU                     | Mali-G57                                                |
| Memory                  | 4/8 GB RAM                                              |
| Shipped Android Version | 13                                                      |
| Storage                 | 128/256 GB                                              |
| Battery                 | 5000 mAh                                                |
| Display                 | 720 x 1612                                              |

## Status

- [x] Partitions / super layout (from `lpdump` of super.img)
- [x] A/B + virtual A/B (VABC with userspace snapshots, compressed)
- [x] Prebuilt kernel (boot.img v4) + DTB (from vendor_boot v4)
- [x] fstab / init rc (X6528-specific, from vendor)
- [x] VINTF manifest + compatibility matrix (from vendor)
- [x] Proprietary blobs list (auto-extracted from dump)
- [ ] Kernel source build (prebuilt kernel used for bring-up)
- [ ] SELinux policies (permissive for bring-up)
- [ ] Full hardware bring-up (audio/camera/sensors/modem/etc.)

## Build (LineageOS 20 / Android 13 base)

```bash
source build/envsetup.sh
lunch lineage_X6528-userdebug
mka bacon
```

## Notes

- The stock firmware uses a Unisoc/Spreadtrum `ums9230` platform with EROFS system/vendor/product/odm partitions inside a dynamic `super` (VABC).
- `vendor_boot` is header v4; DTB is extracted from vendor_boot. A prebuilt kernel image is included.
- `extract-files.py` / `setup-makefiles.py` follow the LineageOS extract-utils (AOSP dtgen style). Run them against a mounted dump to populate `vendor/infinix/X6528/`.
- This tree was generated on Windows; line endings and executable bits for scripts may need `chmod +x` on Linux.
