# smolnes Windows-native V1.8

![V1.8 smallest compressed executable: 4,256 bytes](../../docs/assets/v1x-v1.8-minimum-size.svg)

## Smallest output

**The x86 Clang + Crinkler executable is 4,256 B (4.16 KiB).** It is the smallest of the four V1.8 outputs.

## Changes

- Uses VirtuaNES 0.97's built-in 64-color palette, packed for the Win32 DIB channel masks.
- Uses a single periodic 17 ms frame timer.
- Keeps the ROM file picker. Command-line ROM parsing is compiled only for `SMOLNES_AUTOREGRESSION` builds; the release outputs open the file picker.
- Places error handling and timer cleanup behind `SMOLNES_DEBUG_ERROR_HANDLING`; normal size-oriented builds leave this macro disabled.
- Builds with Clang `-Oz`; x64 also uses LTO. The x86 build disables jump tables and vectorization, and uses Crinkler FAST with a 32 MB hash table, 100 tries, CALLS transform, and TINYIMPORT.

## Outputs

| Architecture | Output | Size |
|---|---|---:|
| x86 | Clang + LLD, uncompressed | 8,704 B |
| x86 | Clang + Crinkler 3.0b FAST + TINYIMPORT | **4,256 B** |
| x64 | Clang `-Oz -flto` + LLD, uncompressed | 10,752 B |
| x64 | Clang `-Oz -flto` + UPX 5.3.0 `--brute` | 8,192 B |

## Verification

All four outputs were built from the V1.8 source. PE architecture checks passed; the x64 UPX integrity check passed. No GUI or game runtime test was run for this release.

Build from the repository root with `scripts/build-v1.8-clang.cmd`. The `release/` directory contains the four executables, per-file build information, and `SHA256SUMS.txt`; maps and objects are under `build-support/`.
