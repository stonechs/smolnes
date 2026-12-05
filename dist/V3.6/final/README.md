# smolnes Windows-native V3.6

V3.6 is based on V3.5. It uses the VirtuaNES 0.97 default 64-color palette. The x86 size-focused build disables Clang vectorization and uses Crinkler SLOW; its compressed executable is 8,373 B, 58 B smaller than the V3.5 FAST release asset. The four output sizes are unchanged from the local V3.5 build except for code and palette changes reflected in the hashes.

## Features

- Windows-native host with no SDL dependency; Win32 handles window input and the ROM picker, GDI presents frames, and WinMM outputs audio.
- V3.3 added NES DMC (1-bit DPCM) playback. V3.4 uses integer audio synthesis/mixing, a nominal 60 fps audio clock, a 50 ms WinMM queue, and dual-timer frame pacing.
- x86 supports single-file, single-stream LZMA1 `.7z` ROMs. x64 supports uncompressed `.nes` ROMs only.
- Release 7z loading expects trusted, complete archives. It does not run the debug archive/size checks. The input and output buffers are each limited to 1 MiB plus 16 bytes.

## Build

Run `build-v3.6.cmd` from this package or from the repository root. It builds all four outputs from repository-root `src/`, using Clang/LLD, NASM, Crinkler, and UPX. The x86 C flags include `-Oz -fno-vectorize -fno-slp-vectorize`; the x64 C build uses `-Oz -flto`. Crinkler uses `/COMPMODE:SLOW /HASHSIZE:32 /HASHTRIES:100 /TRANSFORM:CALLS`; x64 UPX uses `--brute`.

The included source files are a snapshot of the sources used for this release. `vendor/lzmacapi/` contains the x86 LZMA decoder source and attribution. The build script compiles the decoder C and NASM sources directly from the repository `src/lzmacapi/SRC/` directory.

## Outputs

| Output | Bytes | V3.5 GitHub asset | Change |
| --- | ---: | ---: | ---: |
| x86 Clang + LLD | 16,384 | 16,384 | 0 |
| x86 Clang + Crinkler SLOW | 8,373 | 8,431 | -58 |
| x64 Clang + LLD | 17,920 | 17,920 | 0 |
| x64 Clang + UPX | 12,288 | 12,288 | 0 |

The x86 LLD PE has `.text` virtual/raw sizes of 2,293,564 / 14,848 B and `.lzma` sizes of 547 / 1,024 B. The x64 LLD PE has `.text`, `.rdata`, `.data`, and `.pdata` sections; the x64 UPX output has `UPX0`, `UPX1`, and `UPX2`. Crinkler's output has no standard PE section table.

SHA-256 values for the four outputs are in `release/SHA256SUMS.txt`. The build completed successfully and UPX's integrity check passed. The V3.5 headless 7z regression result is recorded in `results/7z-validation-results.csv`; it was not rerun for V3.6. No GUI, gameplay, or audio-device test was run for this release.
