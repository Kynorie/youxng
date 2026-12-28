<h1 align="center">YouXNG</h1>

<p align="center">A simple video downloader that runs on your own computer, powered by <a href="https://github.com/yt-dlp/yt-dlp">yt-dlp</a>.</p>

<p align="center">
  <img src="https://img.shields.io/badge/python-3.9%2B-3776AB?style=flat-square" alt="Python 3.9+">
  <img src="https://img.shields.io/badge/platform-Linux%20%7C%20Windows-555555?style=flat-square" alt="Linux and Windows">
  <img src="https://img.shields.io/badge/license-GPL--3.0-2ea44f?style=flat-square" alt="GPL-3.0 licence">
</p>

<p align="center">
  <a href="#installation">Installation</a> |
  <a href="#usage">Usage</a> |
  <a href="#supported-sites-and-formats">Supported sites</a> |
  <a href="#troubleshooting">Troubleshooting</a>
</p>

<p align="center">
  <img src="macOSyouXNG.png" alt="YouXNG open in Safari at 127.0.0.1:3003" width="100%">
</p>

## Features

- Picks the platform from the link you paste or drop
- Saves video or audio, with a choice of resolution
- Shows live progress, plus the thumbnail and length of each video
- Offers to check for ffmpeg again, or to retry a failed download
- Has dark mode, custom file names and custom background colours (beta)
- Checks for new versions of YouXNG and yt-dlp

YouXNG only listens on `127.0.0.1`, so other devices on your network cannot reach it. Nothing is sent to any server of ours.

## Installation

You need Python 3.9 or newer, [ffmpeg](https://ffmpeg.org/), Git and a web browser.

### Quick setup

Get the code (clone it or download the ZIP from GitHub), open a terminal in the folder and run one command. It installs whatever is missing, sets up Python and starts YouXNG. Run the same command each time you want to start it.

Linux (apt, pacman or dnf):

```bash
bash setup.sh
```

Windows (PowerShell):

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1
```

The steps below do the same thing by hand.

### 1. Install the requirements

<details>
<summary><b>Debian / Ubuntu</b></summary>

```bash
sudo apt install ffmpeg git python3-venv
```

</details>

<details>
<summary><b>Arch</b></summary>

```bash
sudo pacman -S ffmpeg git python
```

</details>

<details>
<summary><b>Fedora</b></summary>

```bash
sudo dnf install ffmpeg-free git python3
```

</details>

<details>
<summary><b>Windows</b></summary>

Get Python from [python.org](https://www.python.org/downloads/) and tick **Add Python to PATH** during setup. Then run:

```powershell
winget install Gyan.FFmpeg
winget install Git.Git
```

Open a new terminal afterwards so it can find them.

</details>

### 2. Get the code

```bash
git clone https://github.com/kynorie/youxng.git
cd youxng
```

### 3. Set up Python

Linux:

```bash
python3 -m venv venv
source venv/bin/activate
pip install flask yt-dlp
```

Windows (PowerShell):

```powershell
python -m venv venv
venv\Scripts\Activate.ps1
pip install flask yt-dlp
```

In Command Prompt, use `venv\Scripts\activate.bat` instead. If PowerShell blocks scripts, run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once.

### 4. Run it

```bash
python youxng.py
```

Your browser should open by itself. If it does not, go to `http://127.0.0.1:3003`. Press `Ctrl+C` in the terminal to stop.

Next time, activate the virtual environment again and run `python youxng.py`.

## Usage

1. Paste or drop a link on the **Home** tab.
2. Press Enter, or click the arrow button.
3. When you see **Download ready!**, choose a resolution if asked and click a download button.

| Tab | What it does |
| --- | --- |
| **Home** | Downloads videos and audio |
| **Updates** | Checks for new versions of YouXNG and yt-dlp |
| **Settings** | Dark mode, default platform, resolution, type, file name, sidebar gap and advanced options |
| **Donation** | Ways to support development |
| **About** | What YouXNG is and what it supports |

## Supported sites and formats

| Site | Links |
| --- | --- |
| YouTube | `youtube.com`, `youtu.be` |
| Twitter (X) | `x.com`, `twitter.com` |
| TikTok | `tiktok.com` |
| Reddit | `reddit.com`, `redd.it` |
| SoundCloud | `soundcloud.com` |
| Twitch | `twitch.tv` |
| Bluesky | `bsky.app` |
| Newgrounds | `newgrounds.com` |

| Type | Formats |
| --- | --- |
| Video | MP4, MKV |
| Audio | MP3, OGG, M4A, FLAC, WAV, OPUS |

MP4 and MP3 are the defaults. You can change them under **Settings**, then **Advanced Settings**.

Links need to point to a post with video or audio. Private and sign-in-only posts may not download.

## Troubleshooting

| Problem | What to do |
| --- | --- |
| **Is ffmpeg installed?** | Install ffmpeg, then click **Check ffmpeg again**. If it is still not found, restart YouXNG. |
| The site is rate limiting you | Wait a few minutes, then click **Try again**. |
| Downloads have stopped working | Run `pip install -U yt-dlp` with the virtual environment active. |
| Temp folder or disk is full | Free some space, then click **Try again**. |

## Project layout

```
youxng/
├── youxng.py
├── static/
│   └── index.html
├── macOSyouXNG.png
├── setup.sh
├── setup.ps1
├── LICENSE
└── README.md
```

## Good to know

- Settings are saved in your browser, not in a file.
- Finished files are kept for up to 30 minutes, and only the latest 8.
- Only download videos that you have the right to download, and do not share other people's videos without permission.

## Licence

YouXNG is released under the [GNU General Public License v3.0](LICENSE).
