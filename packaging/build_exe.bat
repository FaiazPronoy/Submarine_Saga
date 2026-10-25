@echo off
cd /d "%~dp0.."

python -m PyInstaller --version >nul 2>nul
if errorlevel 1 (
    echo PyInstaller is not installed. Run:  python -m pip install pyinstaller
    pause
    exit /b 1
)

python -m PyInstaller --noconfirm --clean --windowed --onedir ^
    --name SubmarineSaga ^
    --icon "%~dp0icon.ico" ^
    --version-file "%~dp0version_info.txt" ^
    --collect-all OpenGL ^
    --distpath "%~dp0dist" --workpath "%~dp0build" --specpath "%~dp0build" ^
    submarine_saga.py
if errorlevel 1 (
    echo Build failed.
    pause
    exit /b 1
)

copy /y README.md "%~dp0dist\SubmarineSaga\README.md" >nul
copy /y LICENSE "%~dp0dist\SubmarineSaga\LICENSE.txt" >nul
powershell -NoProfile -Command "Compress-Archive -Force -Path '%~dp0dist\SubmarineSaga' -DestinationPath '%~dp0dist\SubmarineSaga-Windows.zip'"
echo.
echo Done: packaging\dist\SubmarineSaga\SubmarineSaga.exe
echo       packaging\dist\SubmarineSaga-Windows.zip
