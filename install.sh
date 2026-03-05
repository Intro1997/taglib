#!/bin/zsh

if [ ! -d release ]; then
	mkdir release
fi

git submodule update --init

# set -DCMAKE_SH to avlid cover default path `/bin/sh`, which cannot be accessed in rootless jb environment.
cmake -DCMAKE_SYSTEM_NAME=iOS \
	-DCMAKE_OSX_ARCHITECTURES=arm64 \
	-DCMAKE_OSX_SYSROOT=$(xcrun --sdk iphoneos --show-sdk-path) \
	-DCMAKE_OSX_DEPLOYMENT_TARGET=15.0 \
  -DBUILD_SHARED_LIBS=ON \
	-DCMAKE_SH=/var/jb/bin/sh -DCMAKE_INSTALL_PREFIX=./release/ -DCMAKE_BUILD_TYPE=Release .

make && make install
