@echo off
setlocal
for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "CLANG=clang.exe"
set "LLD=lld-link.exe"
set "CRINKLER=%ROOT%\tools\crinkler\Win32\Crinkler.exe"
set "SRC=%ROOT%\src\deobfuscated_win32.c"
set "OUT=%ROOT%\build\regression-x86"
if not exist "%OUT%" md "%OUT%"

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=x86 -host_arch=x64 >nul
if errorlevel 1 exit /b 1
"%CLANG%" --target=i686-pc-windows-msvc -Oz -fno-jump-tables -fno-vectorize -fno-slp-vectorize -fms-extensions -fms-compatibility -fms-compatibility-version=19.44 -fno-stack-protector -fno-unwind-tables -fno-asynchronous-unwind-tables -ffunction-sections -fdata-sections -DNDEBUG -DSMOLNES_AUTOREGRESSION -c "%SRC%" -o "%OUT%\smolnes-v1.7-regression-x86.obj"
if errorlevel 1 exit /b 1
"%LLD%" /nologo /NODEFAULTLIB /SUBSYSTEM:WINDOWS /ENTRY:mainCRTStartup /OPT:REF /OPT:ICF /INCREMENTAL:NO /DYNAMICBASE:NO /FIXED /MACHINE:X86 /MERGE:.rdata=.text /MERGE:.data=.text /MERGE:.idata=.text /SECTION:.text,ERW /MAP:"%OUT%\smolnes-v1.7-regression-x86.map" /OUT:"%OUT%\smolnes-v1.7-regression-x86.exe" "%OUT%\smolnes-v1.7-regression-x86.obj" kernel32.lib user32.lib gdi32.lib comdlg32.lib
if errorlevel 1 exit /b 1
"%CRINKLER%" /NODEFAULTLIB /ENTRY:mainCRTStartup /SUBSYSTEM:WINDOWS /COMPMODE:FAST /HASHSIZE:32 /HASHTRIES:100 /TRANSFORM:CALLS /TINYIMPORT /OUT:"%OUT%\smolnes-v1.7-regression-x86-crinkler.exe" "%OUT%\smolnes-v1.7-regression-x86.obj" kernel32.lib user32.lib gdi32.lib comdlg32.lib
if errorlevel 1 exit /b 1
