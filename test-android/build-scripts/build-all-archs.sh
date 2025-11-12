#!/bin/bash

source ./build-env.sh

mkdir -p $DEV

# build

#export ANDROID_ABI_CMAKE='armeabi-v7a'
#./extract.sh || exit 1
#export ARCH='arm'
#export ANDROID_ARCH='armv7a'
#export ANDROID_TARGET_ABI='eabi'
#export AUTOTOOLS_TARGET="$ARCH-none-linux-android$ANDROID_TARGET_ABI"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"

export ANDROID_ABI_CMAKE='arm64-v8a'
./extract.sh || exit 1
export ARCH='aarch64'
export ANDROID_ARCH='aarch64'
export ANDROID_TARGET_ABI=''
export AUTOTOOLS_TARGET="$ARCH-none-linux-android"
./build.sh || exit 1
echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"

#export ANDROID_ABI_CMAKE='x86'
#./extract.sh || exit 1
#export ARCH='i686'
#export ANDROID_ARCH='i686'
#export ANDROID_TARGET_ABI=''
#export AUTOTOOLS_TARGET="$ARCH-pc-linux-android"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"
#
#export ANDROID_ABI_CMAKE='x86_64'
#./extract.sh || exit 1
#export ARCH='x86_64'
#export ANDROID_ARCH='x86_64'
#export ANDROID_TARGET_ABI=''
#export AUTOTOOLS_TARGET="$ARCH-pc-linux-android"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"
