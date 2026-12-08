@echo off
REM ===========================================================================
REM  OrcaSlicer Nonplanar - Windows build helper
REM
REM  Applies the nonplanar patches to an OrcaSlicer 2.5.3 checkout and builds it.
REM  Run this from the folder that contains your OrcaSlicer checkout, with the
REM  patch repository next to it, or set the two paths below.
REM
REM  Usage:  build-windows.cmd deps     build the dependencies (first time only)
REM          build-windows.cmd slicer   build OrcaSlicer
REM          build-windows.cmd installer  build the NSIS installer (cpack)
REM ===========================================================================
setlocal

REM ---- paths (edit if needed) -----------------------------------------------
if "%ORCA_SRC%"=="" set "ORCA_SRC=%~dp0..\..\orca-np"
if "%PATCH_DIR%"=="" set "PATCH_DIR=%~dp0.."

REM ---- environment ----------------------------------------------------------
set "git_commit_hash=40c05129f566f3aef354ef4f9a6b3761fc678365"

if not exist "%ORCA_SRC%\version.inc" (
    echo OrcaSlicer source not found at "%ORCA_SRC%".
    echo Set ORCA_SRC to your OrcaSlicer 2.5.3 checkout.
    exit /b 1
)

cd /d "%ORCA_SRC%" || exit /b 1

REM ---- apply the patches if they are not applied yet -------------------------
findstr /C:"ORCA_NONPLANAR_VERSION" version.inc >nul 2>nul
if errorlevel 1 (
    echo Applying orca-nonplanar.patch ...
    git apply "%PATCH_DIR%\orca-nonplanar.patch" || exit /b 1
)
findstr /C:"OrcaSlicerNonplanar" CMakeLists.txt >nul 2>nul
if errorlevel 1 (
    echo Applying windows\orca-nonplanar-windows.patch ...
    git apply "%PATCH_DIR%\windows\orca-nonplanar-windows.patch" || exit /b 1
)

REM ---- build ----------------------------------------------------------------
if /I "%1"=="installer" (
    if not exist build (
        echo Build the slicer first: build-windows.cmd slicer
        exit /b 1
    )
    cd build
    cpack -G NSIS -C Release
    exit /b %errorlevel%
)

if /I "%1"=="deps" (
    call build_win.bat -d --arch x64 --deps-dir "%CD%/deps/build" --msvc --msbuild
    exit /b %errorlevel%
)
call build_win.bat -s -i --arch x64 --build-dir build --deps-dir "%CD%/deps/build" --msvc --msbuild
exit /b %errorlevel%
