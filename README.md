# Spotify CSV to MP3 Downloader

A Windows Batch script that uses PowerShell and yt-dlp to convert exported Spotify playlist CSV files into MP3 tracks with embedded metadata.

## Purpose
This project is designed to automate the process of archiving streaming playlists to physical storage media (e.g., CD-RW discs) for compatibility with legacy hardware media players, or simply for convenient personal use with MP3 players.

## Technical Features
- Automatic `yt-dlp.exe` dependency check.
- Direct extraction and hardcoding of the Artist and Title fields into ID3 tags using the `--parse-metadata` flag.
- High-quality audio extraction with embedded original thumbnails.
- Multilingual character support (UTF-8, Japanese, and Cyrillic).
- Automated post-execution cleanup of temporary files (`temp_list.txt`).

## Usage Requirements
1. Place the exported Spotify playlist in `.csv` format in the script directory.
2. Make sure the `yt-dlp.exe` file is located in the same folder.
3. Run `spotify_master_loader.bat`.
