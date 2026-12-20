@echo off
rem Rebuilds Irvine32.lib from the source code in the Lib32 folder.
rem Requires Visual Studio with the "Desktop development with C++" workload.
setlocal
cd /d "%~dp0Lib32"

set "PATH=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer;%PATH%"
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" goto noVS
set "VSDIR="
for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VSDIR=%%i"
if not defined VSDIR goto noVS
call "%VSDIR%\Common7\Tools\VsDevCmd.bat" -arch=x86 -no_logo
if errorlevel 1 goto failed

set "OUT=%TEMP%\Irvine32_build_%RANDOM%"
mkdir "%OUT%" || goto failed
copy /y *.asm "%OUT%" >nul || goto failed
copy /y *.inc "%OUT%" >nul || goto failed
pushd "%OUT%"
ml /nologo /c /coff Irvine32.asm || goto failed
ml /nologo /c /coff floatio.asm || goto failed
lib /nologo /out:Irvine32.lib Irvine32.obj floatio.obj || goto failed
popd
copy /y "%OUT%\Irvine32.lib" "%~dp0Irvine32.lib" >nul || goto failed
copy /y "%OUT%\Irvine32.lib" "%~dp0Lib32\Irvine32.lib" >nul || goto failed
rmdir /s /q "%OUT%"
echo Irvine32.lib was rebuilt successfully.
exit /b 0

:noVS
echo Visual Studio with the C++ build tools was not found.
exit /b 1

:failed
echo The build failed.
exit /b 1
