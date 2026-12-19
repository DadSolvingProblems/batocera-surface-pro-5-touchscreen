# Corresponding source and build inputs

The driver directory contains unmodified Linux Surface IPTS source with its original metadata and license. Apply eds1-report-size.patch once to reproduce the source change tested December 15, 2026. In src/spec-hid.h the allocation and submitted report length increase from 7,485 to 7,488 bytes. The descriptor still counts 7,485 payload bytes. One report ID byte and two scan-time bytes account for the difference.

Use a clean Linux x86_64 environment with Bash, GCC 14, binutils, make, patch, tar, xz, flex, bison, bc, kmod, libelf and OpenSSL development headers. The original environment was Ubuntu under WSL. Obtain linux-7.2.8.tar.xz from [kernel.org](https://www.kernel.org/pub/linux/kernel/v7.x/) and verify the upstream signature before extraction. The full external kernel archive is not bundled.

After checking SHA256SUMS, run `bash build.sh /absolute/path/to/linux-7.2.8.tar.xz` as an ordinary user. Use paths without spaces. The script adapts the original build to an isolated temporary directory, avoiding original machine paths and waiting loops. It applies the driver patch and the Batocera kernel patches, merges the configs, prepares the kernel and builds the external module. It leaves the candidate in the printed build directory under driver/src/ipts.ko. It never overwrites the tested module.

The included Module.symvers is a reconstruction for this experiment. CRCs came from shipped modules via modprobe --show-modversions and from MEI via modprobe --show-exports. Some provider and export fields were inferred. For a new target prefer the exact kernel build’s symbol table. modules_prepare alone does not regenerate these versions. Do not reuse this table on another kernel.

The portable script has been syntax checked and the driver patch dry-run tested. A complete clean build and binary equivalence have not been verified. Record each new hash and test that binary independently.
