#!/bin/bash

source ./build-env.sh

mkdir -p $DEV

# build

#export HMOS_ABI_CMAKE='armeabi-v7a'
#./extract.sh || exit 1
#export ARCH='arm'
#export ANDROID_ARCH='armv7a'
#export ANDROID_TARGET_ABI='eabi'
#export AUTOTOOLS_TARGET="$ARCH-none-linux-android$ANDROID_TARGET_ABI"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"

export HMOS_ABI_CMAKE=''
export HMOS_ABI_PLATFORM='arm64-v8a'
./extract.sh || exit 1
export HMOS_ARCH='aarch64'
#这里使用-unknown-linux-android替代-unknown-linux-ohos标记，现在主流库暂未支持ohos宏定义
export AUTOTOOLS_TARGET="$HMOS_ARCH-unknown-linux-android"
./build.sh || exit 1
echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"

#export HMOS_ABI_CMAKE='x86'
#./extract.sh || exit 1
#export ARCH='i686'
#export ANDROID_ARCH='i686'
#export ANDROID_TARGET_ABI=''
#export AUTOTOOLS_TARGET="$ARCH-pc-linux-android"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"
#
#export HMOS_ABI_CMAKE='x86_64'
#./extract.sh || exit 1
#export ARCH='x86_64'
#export ANDROID_ARCH='x86_64'
#export ANDROID_TARGET_ABI=''
#export AUTOTOOLS_TARGET="$ARCH-pc-linux-android"
#./build.sh || exit 1
#echo "AUTOTOOLS_TARGET:$AUTOTOOLS_TARGET"
