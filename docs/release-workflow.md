# Release workflow conventions

## ROM loading and automated tests

Keep command-line ROM loading available in automated regression builds through `SMOLNES_AUTOREGRESSION`. Define this macro only in the regression build; release builds leave it undefined and open the Windows file picker instead. This keeps repeatable automated launch, rendering, and regression checks without shipping the command-line parser in release binaries.

V1.3 is a special-case size experiment that opens the Windows file picker at startup and does not accept a ROM path from the command line. Do not copy that V1.3 behavior into later versions unless the user explicitly requests it.

Automated smoke tests should use the regression build, pass a known test ROM on the command line, verify that the emulator starts and renders, then close it cleanly. Keep runtime validation results separate from static checks such as PE inspection, file hashes, and packer integrity checks.
