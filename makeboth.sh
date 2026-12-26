#!/bin/bash

# set to the pick SDK path
export PICO_SDK_PATH=/home/pico-sdk

mkdir Build2040
cd Build2040
cmake -DPICO_PLATFORM=rp2040 ..
make -j7
mv RomWBW.uf2 RomWBW2040.uf2
cd ..
echo .
echo .

mkdir Build2350
cd Build2350
cmake -DPICO_PLATFORM=rp2350 ..
make -j7
mv RomWBW.uf2 RomWBW2350.uf2
cd ..
echo .
echo .

mkdir Build2350display
cd Build2350display
cmake -DPICO_PLATFORM=rp2350 -DWithDisplay=1 ..
make -j7
mv RomWBW.uf2 RomWBW2350LCD.uf2
cd ..




