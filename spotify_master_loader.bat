@echo off
:: Enable UTF-8 encoding
chcp 65001 > nul

set "BASE_DIR=%~dp0"
cd /d "%BASE_DIR%"

echo ==================================================
echo   SPOTIFY CSV TO MP3 MASTER LOADER v2.0
echo ==================================================
echo.

:: Verify if yt-dlp is installed
where yt-dlp >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] yt-dlp utility was not found in your system!
    echo Please download yt-dlp.exe and place it in this folder.
    echo Download link: https://github.com
    echo.
    pause
    exit /b
)

:: Request target folder name
set "TARGET_FOLDER="
set /p "TARGET_FOLDER=Enter target folder name (Or press Enter for 'Downloads'): "

if "%TARGET_FOLDER%"=="" (
    set "FINAL_DIR=%BASE_DIR%Downloads"
) else (
    set "FINAL_DIR=%BASE_DIR%%TARGET_FOLDER%"
)

if not exist "%FINAL_DIR%" (
    echo [INFO] Creating new directory: "%FINAL_DIR%"
    mkdir "%FINAL_DIR%"
)

echo.
echo [1/3] Searching for Spotify CSV table and extracting tracks...

:: PowerShell looks for .csv file and parses Artist + Track into UTF-8 list
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; $csv = Get-ChildItem -Filter *.csv | Select-Object -First 1; if ($csv) { Write-Host 'Found playlist table:' $csv.Name; Import-Csv $csv.FullName -Encoding utf8 | ForEach-Object { $_.'Artist Name(s)' + ' - ' + $_.'Track Name' } | Out-File -FilePath 'temp_list.txt' -Encoding utf8 } else { Write-Error 'Spotify CSV playlist file not found in this folder!' }"

if not exist "temp_list.txt" (
    echo [ERROR] Failed to parse CSV. Make sure your playlist file is in the script folder!
    pause
    exit /b
)

echo.
echo [2/3] Launching downloader via yt-dlp...
echo [INFO] Extracting audio, embedding covers and tags (Artist, Track, Album)...
echo ----------------------------------------------------------------------------------

:: convert to MP3, embed original thumbnail, force exact tags from CSV
yt-dlp --extract-audio --audio-format mp3 --embed-thumbnail --embed-metadata --parse-metadata "title:%%(artist)s - %%(title)s" --default-search "ytsearch" --batch-file "temp_list.txt" -o "%FINAL_DIR%\%%(title)s.%%(ext)s"

echo ----------------------------------------------------------------------------------
echo [3/3] Cleaning up temporary workshop files...
if exist "temp_list.txt" del /f /q "temp_list.txt"

echo.
echo [SUCCESS] Script finished work!
echo All MP3 tracks with covers and album tags are saved to:
echo "%FINAL_DIR%"
echo.
pause
