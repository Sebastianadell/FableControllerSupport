@echo off
setlocal
rem One-click build for FableControllerSupport.
rem Needs Visual Studio 2022 (or Build Tools) with "Desktop development with C++".

cd /d "%~dp0"

set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" (
    echo Visual Studio was not found.
    echo Install Visual Studio 2022 Community with the "Desktop development with C++" workload.
    goto :fail
)

set "MSBUILD="
for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.Component.MSBuild Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find MSBuild\**\Bin\MSBuild.exe`) do set "MSBUILD=%%i"
if not defined MSBUILD (
    echo Visual Studio is installed, but the C++ tools are missing.
    echo Open the Visual Studio Installer, click Modify, and tick "Desktop development with C++".
    goto :fail
)

echo Building FableControllerSupport (Release, 32-bit)...
"%MSBUILD%" FableControllerSupport.sln /p:Configuration=Release /p:Platform=x86 /m /v:minimal /nologo
if errorlevel 1 goto :fail

if not exist "Release\FableControllerSupport.dll" (
    echo Build finished but the DLL was not found.
    goto :fail
)

echo.
echo Done! Your mod is here:
echo   %~dp0Release\FableControllerSupport.dll
echo.
echo To install: copy it to  ^<Fable folder^>\Mods\FableControllerSupport\
echo then enable it in EgoCore's mod manager.
explorer "%~dp0Release"
pause
exit /b 0

:fail
echo.
echo Build failed. See the messages above.
pause
exit /b 1
