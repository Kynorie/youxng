Set-Location $PSScriptRoot

function Test-Tool($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

function Install-Tool($id) {
    if (-not (Test-Tool winget)) { throw "winget is missing. Install $id yourself, then run this again." }
    winget install --exact --id $id --accept-source-agreements --accept-package-agreements
    $env:Path = @($env:Path, [Environment]::GetEnvironmentVariable("Path", "Machine"), [Environment]::GetEnvironmentVariable("Path", "User")) -join ";"
}

function Find-Python {
    foreach ($name in "python", "py") {
        if (Test-Tool $name) {
            & $name -c "import sys; sys.exit(sys.version_info < (3, 11))" *> $null
            if ($LASTEXITCODE -eq 0) { return $name }
        }
    }
}

$python = Find-Python
if (-not $python) {
    Install-Tool Python.Python.3.14
    $python = Find-Python
    if (-not $python) { throw "Python cannot be found yet. Open a new terminal and run this again." }
}

if (-not ((Test-Tool ffmpeg) -and (Test-Tool ffprobe))) { Install-Tool Gyan.FFmpeg }

if (-not (Test-Path youxng.py)) {
    if (-not (Test-Tool git)) { Install-Tool Git.Git }
    if (-not (Test-Path youxng)) { git clone https://github.com/kynorie/youxng.git }
    Set-Location youxng
}

$venv = "venv\Scripts\python.exe"
$ready = $false
if (Test-Path $venv) {
    & $venv -m pip --version *> $null
    $ready = $LASTEXITCODE -eq 0
}
if (-not $ready) { & $python -m venv --clear venv }

& $venv -m pip install -q -U flask yt-dlp
if ($LASTEXITCODE -ne 0) {
    & $venv -c "import flask, yt_dlp"
    if ($LASTEXITCODE -ne 0) { throw "Could not install Flask and yt-dlp." }
}

& $venv youxng.py
