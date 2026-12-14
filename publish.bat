@echo off
setlocal
cd /d "%~dp0" || exit /b 1

set "nsisVersion=3.13.0"
set "compilerDir=publish\nsis-%nsisVersion%"
set "compiler=%CD%\%compilerDir%\tools\Bin\makensis.exe"
set "installer=publish\win-x64\AsvDronesInstaller.exe"
set "app=publish\app"

if not exist "%compiler%" call :getNsis || exit /b 1
if not exist "%compiler%" exit /b 1

if not exist "publish\win-x64" mkdir "publish\win-x64" || exit /b 1
if exist "%app%" rmdir /s /q "%app%"
if exist "%app%" exit /b 1

for %%P in (Desktop Launcher) do (
    dotnet publish "src\Asv.Drones.%%P\Asv.Drones.%%P.csproj" -c Release -r win-x64 --self-contained true -p:DebugType=None -p:GeneratePackageOnBuild=false -o "%app%" || exit /b 1
    if not exist "%app%\Asv.Drones.%%P.exe" exit /b 1
)

"%compiler%" /V2 "/DINSTALLER_PATH=%installer%" win-64-install.nsi || exit /b 1
echo Installer: "%CD%\%installer%"
exit /b 0

:getNsis
if not exist "publish" mkdir "publish" || exit /b 1
set "archive=publish\nsis-tool.%nsisVersion%.nupkg"
set "sha256=11B9880836E6D25389A63D2D3F547FD8638C094E5BED4B7AE436E252F8511E3C"
if not exist "%archive%" curl.exe -fL "https://api.nuget.org/v3-flatcontainer/nsis-tool/%nsisVersion%/nsis-tool.%nsisVersion%.nupkg" -o "%archive%" || exit /b 1
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; $hash = [Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes($env:archive)); if ([BitConverter]::ToString($hash).Replace('-','') -ne $env:sha256) { throw 'NSIS checksum mismatch' }" || exit /b 1
if not exist "%compilerDir%" mkdir "%compilerDir%" || exit /b 1
tar.exe -xf "%archive%" -C "%compilerDir%" tools
exit /b %errorlevel%
