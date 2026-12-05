@echo off
setlocal
for %%I in ("%~dp0..\..\..") do set "ROOT=%%~fI"
set "DIST=%~dp0"
set "SRC=%ROOT%\src"
set "OBJ=%DIST%build-support\objects"
set "MAP=%DIST%build-support\maps"
set "REL=%DIST%release"
set "LZMA_SRC=%ROOT%\src\lzmacapi\SRC"
set "MALLOC_DEF=%DIST%build-support\msvcrt-malloc.def"
set "MALLOC_LIB=%OBJ%\msvcrt-malloc.lib"
set "CLANG=C:\Users\maco\AppData\Local\Programs\LLVM\bin\clang.exe"
set "LLD=C:\Users\maco\AppData\Local\Programs\LLVM\bin\lld-link.exe"
set "LIBTOOL=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Tools\MSVC\14.44.35207\bin\Hostx64\x86\lib.exe"
set "CRINKLER=%ROOT%\tools\crinkler\crinkler30b\Win32\Crinkler.exe"
set "UPXBIN=%ROOT%\tools\upx.exe"
set "NASM=C:\Users\maco\AppData\Local\Microsoft\WinGet\Packages\BrechtSanders.WinLibs.POSIX.UCRT_Microsoft.Winget.Source_8wekyb3d8bbwe\mingw64\bin\nasm.exe"
if exist "%REL%\smolnes-v3.5-clang-x86.exe" del /q "%REL%\smolnes-v3.5-clang-x86.exe"
if exist "%REL%\smolnes-v3.5-clang-x86-crinkler.exe" del /q "%REL%\smolnes-v3.5-clang-x86-crinkler.exe"
if exist "%REL%\smolnes-v3.5-clang-x64.exe" del /q "%REL%\smolnes-v3.5-clang-x64.exe"
if exist "%REL%\smolnes-v3.5-clang-x64-upx.exe" del /q "%REL%\smolnes-v3.5-clang-x64-upx.exe"

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=x86 -host_arch=x64 >nul
if errorlevel 1 exit /b 1
"%LIBTOOL%" /nologo /def:"%MALLOC_DEF%" /machine:x86 /out:"%MALLOC_LIB%"
if errorlevel 1 exit /b 1
set "FLAGS=--target=i686-pc-windows-msvc -Oz -fno-vectorize -fno-slp-vectorize -fms-extensions -fms-compatibility -fms-compatibility-version=19.44 -fno-stack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -ffunction-sections -fdata-sections -DNDEBUG -DSMOLNES_ENABLE_7Z_LZMA1"
"%CLANG%" %FLAGS% -c "%SRC%\deobfuscated_win32.c" -o "%OBJ%\v35-x86-main.obj"
if errorlevel 1 exit /b 1
"%CLANG%" %FLAGS% -c "%SRC%\apu.c" -o "%OBJ%\v35-x86-apu.obj"
if errorlevel 1 exit /b 1
"%CLANG%" %FLAGS% -c "%SRC%\audio_win32.c" -o "%OBJ%\v35-x86-audio.obj"
if errorlevel 1 exit /b 1
"%CLANG%" %FLAGS% -I"%LZMA_SRC%" -c "%LZMA_SRC%\sevenzip_single_fast.c" -o "%OBJ%\v35-x86-sevenzip.obj"
if errorlevel 1 exit /b 1
"%NASM%" -f win32 -O9 "%LZMA_SRC%\lzma_static_x86.asm" -o "%OBJ%\v35-x86-lzma.obj"
if errorlevel 1 exit /b 1
"%LLD%" /nologo /NODEFAULTLIB /SUBSYSTEM:WINDOWS /ENTRY:mainCRTStartup /OPT:REF /OPT:ICF /INCREMENTAL:NO /DYNAMICBASE:NO /FIXED /MACHINE:X86 /MERGE:.rdata=.text /MERGE:.data=.text /MERGE:.idata=.text /SECTION:.text,ERW /MAP:"%MAP%\v35-x86-lld.map" /OUT:"%REL%\smolnes-v3.5-clang-x86.exe" "%OBJ%\v35-x86-main.obj" "%OBJ%\v35-x86-apu.obj" "%OBJ%\v35-x86-audio.obj" "%OBJ%\v35-x86-sevenzip.obj" "%OBJ%\v35-x86-lzma.obj" "%MALLOC_LIB%" kernel32.lib user32.lib gdi32.lib comdlg32.lib winmm.lib libcmt.lib
if errorlevel 1 exit /b 1
"%CRINKLER%" /NODEFAULTLIB /ENTRY:mainCRTStartup /SUBSYSTEM:WINDOWS /COMPMODE:SLOW /HASHSIZE:32 /HASHTRIES:100 /TRANSFORM:CALLS /OUT:"%REL%\smolnes-v3.5-clang-x86-crinkler.exe" "%OBJ%\v35-x86-main.obj" "%OBJ%\v35-x86-apu.obj" "%OBJ%\v35-x86-audio.obj" "%OBJ%\v35-x86-sevenzip.obj" "%OBJ%\v35-x86-lzma.obj" "%MALLOC_LIB%" kernel32.lib user32.lib gdi32.lib comdlg32.lib winmm.lib libcmt.lib
if errorlevel 1 exit /b 1

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b 1
set "FLAGS=--target=x86_64-pc-windows-msvc -Oz -flto -fms-extensions -fms-compatibility -fms-compatibility-version=19.44 -fno-stack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -ffunction-sections -fdata-sections -DNDEBUG"
"%CLANG%" %FLAGS% -c "%SRC%\deobfuscated_win32.c" -o "%OBJ%\v35-x64-main.obj"
if errorlevel 1 exit /b 1
"%CLANG%" %FLAGS% -c "%SRC%\apu.c" -o "%OBJ%\v35-x64-apu.obj"
if errorlevel 1 exit /b 1
"%CLANG%" %FLAGS% -c "%SRC%\audio_win32.c" -o "%OBJ%\v35-x64-audio.obj"
if errorlevel 1 exit /b 1
"%LLD%" /nologo /NODEFAULTLIB /SUBSYSTEM:WINDOWS /ENTRY:mainCRTStartup /OPT:REF /OPT:ICF /INCREMENTAL:NO /DYNAMICBASE:NO /FIXED /MACHINE:X64 /MAP:"%MAP%\v35-x64-lld.map" /OUT:"%REL%\smolnes-v3.5-clang-x64.exe" "%OBJ%\v35-x64-main.obj" "%OBJ%\v35-x64-apu.obj" "%OBJ%\v35-x64-audio.obj" kernel32.lib user32.lib gdi32.lib comdlg32.lib winmm.lib libcmt.lib
if errorlevel 1 exit /b 1
"%UPXBIN%" --brute -o "%REL%\smolnes-v3.5-clang-x64-upx.exe" "%REL%\smolnes-v3.5-clang-x64.exe"
if errorlevel 1 exit /b 1
"%UPXBIN%" -t "%REL%\smolnes-v3.5-clang-x64-upx.exe"
if errorlevel 1 exit /b 1
endlocal
