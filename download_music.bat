@echo off
chcp 65001 > nul
set "BASE_DIR=C:\Users\Fuso\Documents\123123"
cd /d "%BASE_DIR%"
echo ==================================================
echo   INTERACTIVE MUSIC DOWNLOADER (WITH COVERS)
echo ==================================================
echo.
set "TARGET_FOLDER="
set /p "TARGET_FOLDER=Enter target folder name (Or press Enter for root directory): "
if "%TARGET_FOLDER%"=="" (
    set "FINAL_DIR=%BASE_DIR%"
) else (
    set "FINAL_DIR=%BASE_DIR%\%TARGET_FOLDER%"
)
if not exist "%FINAL_DIR%" (
    echo [INFO] Creating new directory: "%FINAL_DIR%"
    mkdir "%FINAL_DIR%"
)
echo.
echo [1/2] Searching for CSV file and extracting tracks...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; $csv = Get-ChildItem -Filter *.csv | Select-Object -First 1; if ($csv) { Write-Host 'Found playlist table:' $csv.Name; Import-Csv $csv.FullName -Encoding utf8 | ForEach-Object { $_.'Artist Name(s)' + ' - ' + $_.'Track Name' } | Out-File -FilePath 'list.txt' -Encoding utf8 } else { Write-Error 'CSV file not found!' }"
if not exist "list.txt" (
    echo [ERROR] Failed to create list.txt. Check if CSV file exists in folder!
    pause
    exit /b
)
echo.
echo [2/2] Launching downloader via yt-dlp...
echo Save path: "%FINAL_DIR%"
echo --------------------------------------------------
yt-dlp --extract-audio --audio-format mp3 --embed-thumbnail --embed-metadata --default-search "ytsearch" --batch-file "list.txt" -o "%FINAL_DIR%\%%(title)s.%%(ext)s"
echo --------------------------------------------------
echo [DONE] Downloading finished! All files saved to:
echo "%FINAL_DIR%"
pause
