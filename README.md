# Spotify CSV to MP3 Downloader

A Windows Batch script utilizing PowerShell and yt-dlp to convert exported Spotify playlist CSV files into MP3 tracks with embedded metadata.

## Purpose
The project is designed to automate the process of archiving streaming playlists onto physical storage media (such as CD-RW discs) for compatibility with hardware legacy media players.

## Technical Features
- Automatic validation of the `yt-dlp.exe` dependency.
- Direct extraction and hardcoding of Artist and Title fields into ID3 tags using the `--parse-metadata` flag.
- High-quality audio extraction with embedded original thumbnails.
- Multi-language character support (UTF-8, Japanese kanji, and Cyrillic).
- Automated post-execution cleanup of temporary files (`temp_list.txt`).

## Usage Prerequisites
1. Place an exported Spotify playlist in `.csv` format into the script directory.
2. Ensure `yt-dlp.exe` is present in the same folder.
3. Execute `spotify_master_loader.bat`.
