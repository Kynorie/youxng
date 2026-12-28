#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

missing() {
    ! command -v ffmpeg >/dev/null ||
    ! command -v ffprobe >/dev/null ||
    ! python3 -c 'import ensurepip' 2>/dev/null ||
    { [ ! -f youxng.py ] && ! command -v git >/dev/null; }
}

if missing; then
    sudo=""
    [ "$(id -u)" -eq 0 ] || sudo="sudo"
    if command -v apt-get >/dev/null; then
        $sudo apt-get update || true
        $sudo apt-get install -y ffmpeg git python3-venv
    elif command -v pacman >/dev/null; then
        $sudo pacman -S --needed --noconfirm ffmpeg git python
    elif command -v dnf >/dev/null; then
        packages=(git python3)
        command -v ffmpeg >/dev/null || packages+=(ffmpeg-free)
        $sudo dnf install -y "${packages[@]}"
    else
        echo "Unsupported system. Install ffmpeg, git and Python 3.9+, then run this again."
        exit 1
    fi
fi

python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))' || { echo "Python 3.9 or newer is required."; exit 1; }

if [ ! -f youxng.py ]; then
    [ -d youxng ] || git clone https://github.com/kynorie/youxng.git
    cd youxng
fi

venv/bin/python -m pip --version >/dev/null 2>&1 || python3 -m venv --clear venv
venv/bin/python -m pip install -q -U flask yt-dlp || venv/bin/python -c 'import flask, yt_dlp'
exec venv/bin/python youxng.py
