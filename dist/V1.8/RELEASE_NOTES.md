# smolnes Windows-native V1.8

## 4,256-byte compressed build

The smallest V1.8 executable is the **x86 Clang + Crinkler build at 4,256 B (4.16 KiB)**. It uses Clang `-Oz` with Crinkler 3.0b FAST, `/HASHSIZE:32`, `/HASHTRIES:100`, `/TRANSFORM:CALLS`, and `/TINYIMPORT`.

## Changes

- Replaces the default NES palette with VirtuaNES 0.97's 64-color palette.
- Uses one periodic 17 ms frame timer.
- Keeps the native ROM picker; the normal release build omits command-line ROM parsing, which is isolated behind `SMOLNES_AUTOREGRESSION` for headless regression builds.
- Gates error dialogs and timer failure/cleanup handling with `SMOLNES_DEBUG_ERROR_HANDLING`.

## Four release files

| Architecture | Build | Size |
|---|---|---:|
| x86 | Clang + LLD | 8,704 B |
| x86 | Clang + Crinkler FAST + TINYIMPORT | **4,256 B** |
| x64 | Clang + LLD | 10,752 B |
| x64 | Clang + UPX `--brute` | 8,192 B |

The four `.exe` files are attached to the GitHub release. PE architecture checks passed, and UPX integrity passed for the x64 compressed executable. GUI/gameplay was not runtime-tested for this release.
