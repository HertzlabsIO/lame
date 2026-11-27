#!/bin/sh
# How LampSystem builds libmp3lame.so.0 for the Hertzlabs mark1 (riscv64, FreeBSD 16).
# Same steps as LampSystem's build script; CC is clang for riscv64-unknown-freebsd16.0
# with the board's /usr/include, /lib and /usr/lib as the sysroot and lld as the linker:
#   CC='clang --target=riscv64-unknown-freebsd16.0 --sysroot=/path/to/sysroot -fuse-ld=lld'
set -eu
: "${CC:?set CC to the riscv64 FreeBSD cross compiler}"
HOST=riscv64-unknown-freebsd16.0
DEST=${DEST:-$PWD/out}
echo "ddfe36cab873794038ae2c1210557ad34857a4b6bdc515785d1da9e175b1da1e  lame-3.100.tar.gz" | sha256sum -c -
tar -xzf lame-3.100.tar.gz
(cd lame-3.100 && patch -p1 < ../patches/0001-riscv64-skip-freebsd-fpsetmask.patch)
# lld refuses the version script's symbols that 3.100 no longer has: --undefined-version.
(cd lame-3.100 && CC="$CC" LDFLAGS="-Wl,--undefined-version" ./configure --host=$HOST --enable-shared \
    --disable-static --disable-frontend --disable-decoder --prefix=/usr/local &&
    make && make install DESTDIR="$DEST")
ls -l "$DEST/usr/local/lib/libmp3lame.so.0.0.0"
