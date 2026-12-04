#!/usr/bin/env bash

set -euo pipefail

case "${3:-$(uname -s)}" in
	darwin_arm64|Darwin)
		objcopy=${OBJCOPY:-$(rustc --print target-libdir)/../bin/llvm-objcopy}
		"${objcopy}" --remove-section=__LLVM,__bitcode --remove-section=__LLVM,__cmdline "$1" "$2"
		;;
	*)
		"${OBJCOPY:-objcopy}" --remove-section=.llvmbc --remove-section=.llvmcmd "$1" "$2"
		;;
esac
