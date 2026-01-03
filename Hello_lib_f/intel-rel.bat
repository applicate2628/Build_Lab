@echo off
setlocal
:: ===================================================================
:: Build the project with Intel oneAPI 2025 + CMake + Ninja
:: Can be run by double-clicking in Explorer or from cmd/PowerShell
:: ===================================================================

set "PRESET=intel-release"
set "CONFIGURATION=intel_release"
set "BUILD_DIR=build_%CONFIGURATION%"
set "BUILD_PATH=.\build\%BUILD_DIR%"

echo Home = %cd%
echo Configuration = %CONFIGURATION%
echo Build dir = %BUILD_DIR%
echo Build path = %BUILD_PATH%

:: 1. Initialize Visual Studio environment
echo Initializing Visual Studio environment...


call "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\Tools\VsDevCmd.bat" -startdir=none -arch=x64 -host_arch=x64

if %errorlevel% neq 0 (
    echo ERROR: vcvarsall.bat not found. Make sure Visual Studio2026 is installed
    pause
    exit /b 1
)

:: 2. Initialize Intel oneAPI environment
echo Initializing Intel oneAPI environment...
::call "C:\Program Files (x86)\Intel\oneAPI\setvars.bat" >nul
call "C:\Program Files (x86)\Intel\oneAPI\setvars.bat" intel64 vs2022 & set VCPKG_KEEP_ENV_VARS=PATH;LIB;INCLUDE;CPATH;LIBRARY_PATH;LD_LIBRARY_PATH

if %errorlevel% neq 0 (
    echo ERROR: Intel oneAPI setvars.bat not found or failed.
    pause
    exit /b 1
)

:: 3. Change to the project directory (where this .bat file is located)
cd /d "%~dp0"

:: 4. Remove old build folder and create a new one
if exist %BUILD_DIR% rmdir /S /Q %BUILD_DIR%
mkdir %BUILD_PATH%

:: 5. Configure CMake (Ninja + Intel icx/icpx)
echo Configuring CMake...
:: cmake -G "Ninja" ^
:: -DCMAKE_BUILD_TYPE=debug ^
:: --preset intel-debug --fresh ^
:: ..

cmake -S . -B "%BUILD_PATH%" --preset "%PRESET%" --fresh -DBUILD_SHARED=ON

if %errorlevel% neq 0 (
	echo ERROR: CMake configuration failed.
    pause
    exit /b 1
)

:: 6. Build the project
echo Building project...

cmake --build "%BUILD_PATH%" --verbose


if %errorlevel% neq 0 (
    echo ERROR: Build failed.
    pause
    exit /b 1
)

:: 7. Success
echo.
echo =================================================
echo Build completed successfully!
echo Executable: %BUILD_PATH%\
echo =================================================

cd %BUILD_PATH%
dir
app.exe
cmd