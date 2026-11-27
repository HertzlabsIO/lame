# LAME 3.100 as shipped in LampSystem

LampSystem is the operating system of the Hertzlabs mark1 audio amplifier. It ships the LAME MP3
encoder library, `libmp3lame.so.0`, as a separate shared library under
`/usr/local/lib/`. The LampSystem audio service loads it with `dlopen` to encode MP3 network streams.

LAME is licensed under the GNU Library General Public License, version 2 or later; see [COPYING](COPYING).
This repository holds the complete corresponding source of the library as shipped. You may replace
the library on a device with a modified build.

| | |
|---|---|
| Upstream | https://lame.sourceforge.io/ — `lame-3.100.tar.gz` from https://downloads.sourceforge.net/project/lame/lame/3.100/lame-3.100.tar.gz |
| sha256 | `ddfe36cab873794038ae2c1210557ad34857a4b6bdc515785d1da9e175b1da1e` |
| Our changes | [patches/0001-riscv64-skip-freebsd-fpsetmask.patch](patches/0001-riscv64-skip-freebsd-fpsetmask.patch): riscv64 has no `fpsetmask` exception masks, so the FreeBSD-only block is skipped there. |
| Build | [build.sh](build.sh): configure flags and the linker option we use |
| Source archive | the [release](../../releases) assets carry the exact upstream tarball |

Each LampSystem release that ships LAME is listed in [RELEASES.md](RELEASES.md) with the version used.

## Source on request

For at least three years after Hertzlabs last ships a product that contains this software, anyone may ask for
its complete corresponding source code by writing to o.zhabotynskyi@hertzlabs.io. We supply it on a medium
customarily used for software interchange for no more than our cost of physically performing the distribution.
The same source is published here free of charge.
