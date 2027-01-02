#!/bin/sh
# Rebuild linux.bin from source (Linux host; needs git and gcc-arm-linux-gnueabi).  Run from this folder.
set -e
here=$(pwd)
git clone https://github.com/iPodLinux/linux-2.4.32-ipod.git kernel-src
cd kernel-src
git checkout b062b7d1e0df7957b4bb292cb185ba4e41d534aa
git apply "$here/nanocore-kernel.patch"
cp arch/armnommu/def-configs/ipod .config
(yes "" | make ARCH=armnommu CROSS_COMPILE=arm-linux-gnueabi- oldconfig) >/dev/null
F="-marm -march=armv4t -mtune=arm7tdmi -mabi=apcs-gnu -mfloat-abi=soft -fno-pic -fno-pie -fno-stack-protector -std=gnu89 -fgnu89-inline -fno-strict-aliasing -fcommon -fno-delete-null-pointer-checks -fno-optimize-sibling-calls -w"
for target in dep linux; do
    make ARCH=armnommu CROSS_COMPILE=arm-linux-gnueabi- CC="arm-linux-gnueabi-gcc $F -D__KERNEL__ -I$PWD/include" \
        AS="arm-linux-gnueabi-as -march=armv4t -mapcs-32" $target
done
arm-linux-gnueabi-objcopy -O binary linux "$here/linux.bin"
