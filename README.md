# DK MIKRO 0.4.0 | Gold Cartridge

DK Softworks. A separate Linux x86-64 media player inspired by the green and gold of the original Legend of Zelda. The executable ceiling is 128 KiB (131,072 bytes). All application source is GNU assembler (Intel syntax); no C source or C compiler is used. The reference executable is 22,800 bytes.

## Run
Double-click DK-MIKRO or run `./DK-MIKRO [media-file]`. OPEN brings up the native file picker. The existing window title is DK MIKRO only. The console-style gold casing, recessed black screen, green accents, two compact control rows, elapsed/total clocks restore the approved design. The lower row places volume/mute on the left and repeat, fullscreen and OPEN on the right. Slider handles are inset; the speaker and repeat symbols are drawn from assembly bitmap masks. The decorative power indicator is removed. Controls: first/last position, five-second seeking, play/pause, stop, seek slider, volume, mute, fullscreen and loop. A 540 ms mechanical cartridge-insertion sound is generated once at launch in assembly, with no audio asset. It is not played when selecting media.

## Important scope of the size challenge
This is a **host-codec prototype**, not a self-contained cartridge. It uses GTK3, Cairo, GLib, libc, GStreamer and installed GStreamer codec plugins. Their sizes do not count toward the executable ceiling and they are not bundled. The strict self-contained codec challenge remains open. No C application source remains on main; dependencies themselves may be implemented in C. No external player process is launched.

Tested via Xvfb with H.264/AAC MP4 and MKV, VP9/Opus WebM and MP3; audio is decoded to a fake sink in tests, not verified on physical speakers. The startup sound pipeline passed a fake-sink EOS test; real speakers remain unverified. Other media support depends on installed plugins. Image formats from the previous native prototype are not guaranteed. The GTK client uses a gold console casing with forest-green and charcoal controls. The host window title bar styling is unchanged. Controls and rendering still need real desktop testing. Video rendering currently assumes packed BGRx frames and can need improvement for unusual padded layouts.

## Build
On Debian/Ubuntu x86-64, install prerequisites if absent: `binutils libc6-dev libgtk-3-0t64 libcairo2 libgstreamer1.0-0 libgstreamer-plugins-base1.0-0 gstreamer1.0-plugins-base gstreamer1.0-plugins-good gstreamer1.0-plugins-bad gstreamer1.0-libav gstreamer1.0-pulseaudio`. Older Ubuntu releases may use libgtk-3-0 instead. `sh build.sh` uses as, ld and strip and fails above 131072 bytes. Runtime requires the shared libraries and codec plugins. No installation of DK MIKRO itself is needed.

`./DK-MIKRO --test path/to/media` plays with an audio fake sink and exits at EOS (nonzero on media error). Use `timeout 15s xvfb-run -a ./DK-MIKRO --test sample.mp4` for a short test clip in headless Linux.

`./DK-MIKRO --startup-test` validates the generated cartridge sound through a fake sink and exits. It does not produce audible output.

## Roadmap
1. Validate real audio and controls on Ubuntu Wayland/XWayland.
2. Replace GTK and Cairo with leaner native interfaces, benchmark each change.
3. Investigate original assembly decoders and demuxers; account for all dependencies in a separate strict size ledger. Do not present host codec playback as self-contained.
4. Keep the 128 KiB executable gate. No C application code.
