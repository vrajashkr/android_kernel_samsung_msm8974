#!/bin/bash

export ARCH=arm
export CROSS_COMPILE=$(pwd)/arm-linux-androideabi-4.9/bin/arm-linux-androideabi-

mkdir output

make O=output clean
make O=output mrproper
make -C $(pwd) O=output lineageos_lt03lte_defconfig
make -j64 -C $(pwd) O=output

echo "build is at output/arch/arm/boot/"
