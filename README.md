# Irvine32
A library for assembly language.
This repo gives you a convenient and powerful library that you can use to simplify
tasks related to input-output and string handling in assembly language programming.

Credits:

Assembly Language for x86 Processors, Sixth Edition.

by

KIP R. IRVINE
Florida International University
School of Computing and Information Sciences

## Installing

1. Click **Code > Download ZIP** and extract it to a short path, for example `C:\Irvine32`.
2. Open the inner `Irvine32-master` folder and copy its path.
3. In Visual Studio, open your MASM project's **Properties**, with the platform set to **x86 (Win32)**:
   - **Linker > General > Additional Library Directories**: paste the path.
   - **Linker > Input > Additional Dependencies**: add `Irvine32.lib;` at the start.
   - **Microsoft Macro Assembler > General > Include Paths**: paste the path.
4. Put `INCLUDE Irvine32.inc` at the top of your program, then build and run it.

## Rebuilding Irvine32.lib

`Irvine32.lib` is built from the source code in `Lib32` (`Irvine32.asm` and `floatio.asm`).
To build it yourself, install Visual Studio with the **Desktop development with C++**
workload and run `buildIrvine32.bat`.
