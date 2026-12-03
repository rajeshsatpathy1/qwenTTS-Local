param(
    [Parameter(Mandatory = $true)][string]$Script,
    [Parameter(Mandatory = $true)][string]$Name,
    [string]$ModelSize = "1.7B"
)

# Render one episode: script -> chunks -> merged WAV -> MP3 -> phone_sync copy.
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$py = ".\.venv\Scripts\python.exe"
$out = "wealth_podcast\output\$Name"
$cache = "wealth_podcast\voice_cache\_character_references"

# Reuse the cached host voice so every episode sounds the same.
New-Item -ItemType Directory -Force $out | Out-Null
if (Test-Path $cache) {
    Copy-Item $cache $out -Recurse -Force
}

& $py narrate_dialogue.py $Script --characters wealth_podcast\voices.json --model-size $ModelSize `
    --output-dir $out --merge-output --merge-filename "$Name`_merged.wav" `
    --merge-pause-ms 120 --speaker-change-pause-ms 220
if ($LASTEXITCODE -ne 0) { throw "Render failed" }

# First run: save the generated voice for later episodes.
if (-not (Test-Path $cache)) {
    New-Item -ItemType Directory -Force "wealth_podcast\voice_cache" | Out-Null
    Copy-Item "$out\_character_references" "wealth_podcast\voice_cache" -Recurse
}

$mp3 = "$out\$Name.mp3"
& $py convert_audio.py "$out\$Name`_merged.wav" --output $mp3 --bitrate 192k
if ($LASTEXITCODE -ne 0) { throw "MP3 conversion failed" }

New-Item -ItemType Directory -Force wealth_podcast\phone_sync | Out-Null
Copy-Item $mp3 wealth_podcast\phone_sync\ -Force

$rows = (Import-Csv "$out\manifest.csv").Count
Write-Host "Done: $mp3 ($rows chunks). Check manifest.csv for gaps."
