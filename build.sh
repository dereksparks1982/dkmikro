#!/bin/sh
set -eu
cd "$(dirname "$0")"
as --64 -o mikro.o src/mikro.S
ld -o DK-MIKRO -dynamic-linker /lib64/ld-linux-x86-64.so.2 /usr/lib/x86_64-linux-gnu/crt1.o mikro.o -L/usr/lib/x86_64-linux-gnu -lc -l:libgtk-3.so.0 -l:libgdk-3.so.0 -l:libgstreamer-1.0.so.0 -l:libgstapp-1.0.so.0 -l:libgobject-2.0.so.0 -l:libglib-2.0.so.0 -l:libcairo.so.2
strip --strip-all DK-MIKRO
rm mikro.o
size=$(wc -c < DK-MIKRO)
printf '%s / 131072 bytes\n' "$size"
[ "$size" -le 131072 ]
