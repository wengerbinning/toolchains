#!/usr/bin/env bash
set -e
PROJECT=$(cd $PWD && pwd)

MANIFEST=mainfest.json
DWN=download
RES=released
BUILD=.build
# TMP=.tmp
# SRC=.src
# ROOT=root


build_glibc () {
	local name='glibc'
	local version='2.44'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local cwd="$home/$name-target"
	local dst="$home/.dst/$name-target"
	local src="$home/.src/$name"


	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		export PATH="$root/usr/bin:$PATH"

		#
		"$src/configure" \
			--prefix=/usr \
			--with-sysroot=$root
		#
		make -j$(nproc)
		#
		make install DESTDIR=$dst
		#
		cp -r $dst/* $root
		#
		tar czf $res/$name-target.tar.gz $dst
	cd - >/dev/null; }
}


build_glibc
