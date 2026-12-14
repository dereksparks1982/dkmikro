#!/bin/sh
set -eu
cd "$(dirname "$0")"
${CC:-cc} -std=c11 -Os -flto -ffunction-sections -fdata-sections -fno-asynchronous-unwind-tables -fno-unwind-tables -Wl,--gc-sections,--build-id=none -s src/mikro.c -o DK-MIKRO -lX11 -ldl
size=$(wc -c < DK-MIKRO)
printf 'DK MIKRO: %s / 32768 bytes\n' "$size"
[ "$size" -le 32768 ] || { echo 'CARTRIDGE BUDGET EXCEEDED'; exit 1; }
