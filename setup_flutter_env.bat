@echo off
REM YouTube Clone - Flutter Development Environment Setup
REM This script sets up the Flutter environment for this project

echo Setting up Flutter environment for YouTube Clone project...

REM Set Flutter path to project-local installation
set FLUTTER_ROOT=C:\source\repos\youtube-clone\flutter
set PATH=%FLUTTER_ROOT%\bin;%PATH%

REM Verify Flutter installation
echo Verifying Flutter installation...
flutter --version

echo.
echo Flutter environment ready!
echo You can now run Flutter commands in this terminal.
echo.
echo Common commands:
echo   flutter pub get          - Install dependencies
echo   flutter run              - Run the app
echo   dart run build_runner build --delete-conflicting-outputs - Generate code
echo   flutter analyze          - Check for issues
echo.
pause
