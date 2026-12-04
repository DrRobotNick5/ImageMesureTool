@echo off
REM Builds ImageMeasureTool.exe with PyInstaller.
REM Run this from the repo folder (double-click it, or run it from a
REM terminal already cd'd into the ImageMesureTool folder).

cd /d "%~dp0"

python -m PyInstaller --onefile --windowed --icon=icon.ico --add-data "icon.ico;." --collect-data tkinterdnd2 --collect-all pymupdf --name ImageMeasureTool image_measure_tool.py

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Build failed -- see the error above.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Build succeeded: dist\ImageMeasureTool.exe
pause
