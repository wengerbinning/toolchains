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

projects=(
	# toolchian
	"gmp:6.3.0 gmp-6.3.0.tar.xz"
	"mpfr:4.2.2 mpfr-4.2.2.tar.xz"
	"mpc:1.3.1 mpc-1.3.1.tar.gz"
	"isl:0.24 isl-0.24.tar.bz2"
	"binutils:2.47 binutils-2.47.tar.xz"
	"glibc:2.44 glibc-2.44.tar.xz"
	"linux:7.3.6 linux-7.3.6-arch1.tar.gz"
	"gcc:16.2.0 gcc-16.2.0.tar.xz"
	# rootfs
	"busybox:1.38.0 busybox-1.38.0.tar.bz2"

)

prepare() {
	local _k
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local src=${PROJECT:-$PWD}/${DWN:-download}
	local tmp=$home/.tmp
	local dst=$home/.src
	local path each name version url

	#
	for each in "${projects[@]}"; do _k=${each% *}
		name=${_k%:*}
		version=${_k#*:}
		file=${each#* }

		test -d $tmp/$name || mkdir -p $tmp/$name
		test -d $tmp/$name/${file%%.tar.*} ||
			tar -xf $src/$name/$file -C $tmp/$name
		test -d $dst  || mkdir -p $dst
		ln -sfn $(cd $tmp && pwd)/$name/${file%%.tar.*} $dst/$name
		echo $name $version
	done
}

build_linux_headers() {
	local _k
	local name='linux'
	local version='7.3.6'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name-headers"
	local src="$home/.src/$name"
	local cwd="$home/$name-headers"
	local path each

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd $cwd && {
		#
		make -C "$src" ARCH=x86 headers_install INSTALL_HDR_PATH="$dst/usr"
		#
		cp -r $dst/* $root
		#
		tar czf $res/$name-headers.tar.gz $dst
	cd - >/dev/null; }
}

build_gmp () {
	local name='gmp'
	local version='6.3.0'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		export CFLAGS="-O2 -std=gnu17"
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_mpfr () {
	local name='mpfr'
	local version='4.2.2'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		export CFLAGS="-O2 -std=gnu17"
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_mpc () {
	local name='mpc'
	local version='1.3.1'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		export CFLAGS="-O2 -std=gnu17"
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_isl () {
	local name='isl'
	local version='0.24'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		export CFLAGS="-O2 -std=gnu17"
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_binutils () {
	local name='binutils'
	local version='2.47'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		# export CFLAGS="-O2 -std=gnu17"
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_glibc () {
	local name='glibc'
	local version='2.44'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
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
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_gcc () {
	local name='gcc'
	local version='16.2.0'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		PATH="$root/usr/bin:$PATH" \
		"$src/configure" \
			--prefix=/usr \
			--with-sysroot=$root \
			--enable-languages=c,c++ \
			--disable-multilib
		#
		PATH="$root/usr/bin:$PATH" \
		make -j$(nproc)
		#
		PATH="$root/usr/bin:$PATH" \
		make install DESTDIR=$dst
		#
		cp -r $dst/* $root
		#
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

build_binutils () {
	local name='binutils'
	local version='1.38.0'
	local home=${PROJECT:-$PWD}/${BUILD:-.build}
	local root="${PROJECT:-$PWD}/${ROOT:-root}"
	local res="${PROJECT:-$PWD}/${RES:-released}"
	local dst="$home/.dst/$name"
	local src="$home/.src/$name"
	local cwd="$home/$name"

	test -d $root || mkdir -p $root
	test -d $res || mkdir -p $res
	test -d $cwd || mkdir -p $cwd
	cd "$cwd" && {
		#
		PATH="$root/usr/bin:$PATH" \
		make -j$(nproc)
		#
		PATH="$root/usr/bin:$PATH" \
		make install DESTDIR=$dst
		#
		cp -r $dst/* $root
		#
		tar czf $res/$name.tar.gz $dst
	cd - >/dev/null; }
}

prepare


# build_linux_headers
# build_gmp
# build_mpfr
# build_mpc
# build_isl
# build_binutils
# build_glibc
# build_gcc
