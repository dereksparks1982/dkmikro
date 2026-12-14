# DK MIKRO 0.1.0

**Maximum capability. Minimum bytes.** A DK Softworks project, independent of DK Media Window.

Cartridge '85 is a Linux x86-64 media player inspired by the grey, charcoal and red of the original NES. The first target is a 32 KiB (32,768-byte) executable. The reference build is 31,456 bytes (1,312 bytes spare).

## Run

Double-click the executable `DK-MIKRO` in a file manager, or run `./DK-MIKRO [file]`. Use OPEN to choose a file. No installer or network access is required. The executable uses the host's X11/XWayland and C runtime; audio uses the system ALSA library. These host libraries are not included in the 32 KiB budget.

## Formats in 0.1.0

- Video: YUV4MPEG2 (Y4M), progressive 8-bit 4:2:0 or monochrome; silent video only.
- Audio: RIFF/WAVE, 8- or 16-bit PCM, mono or stereo.
- Images: P6 PPM, QOI, uncompressed 24/32-bit BMP. Image alpha is ignored.
- No MP4, MKV, MP3, MPEG-1 or other compressed video/audio formats yet.

## Controls

OPEN or O: file browser; arrows and Enter select; `/` enters a path; Esc closes the browser. Space: play/pause; Left/Right: seek five seconds; Up/Down: volume; M: mute; L: loop; F: fullscreen; Esc: exit fullscreen; S: stop; Home/End: first/last position. Mouse controls and clickable seek/volume bars are provided.

## Build

Requires a C compiler and X11 development headers. On Ubuntu these are provided by `build-essential` and `libx11-dev`. Run `sh build.sh`; the build fails if the executable exceeds 32,768 bytes. Binary size varies with compiler and linker. Audio needs `libasound.so.2` at runtime. There are no bundled third-party codecs or media engines.

## Roadmap

Keep the exact executable byte count as a hard gate. Next: improve UI and playback testing, benchmark compressed audio/video decoders, and prioritize formats that can fit without using external codec libraries. No increase in budget without explicit approval. No Windows or macOS binaries in this first version.
