param(
    [Parameter(Mandatory=$true)][string]$Folder,
    [Parameter(Mandatory=$true)][string]$Cmd
)
$ErrorActionPreference = 'Continue'
$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
if (-not (Test-Path $Folder)) { New-Item -ItemType Directory -Path $Folder -Force | Out-Null }
# Simpan perintah persis (tanpa diedit)
$pf = Join-Path $Folder 'perintah.txt'
Set-Content -Path $pf -Value $Cmd -Encoding UTF8
# Jalankan lewak cmd, tangkap stdout+stderr ke temp file, lalu baca sebagai UTF-8
$tmp = [System.IO.Path]::GetTempFileName()
cmd /c ("""$Cmd"" > ""$tmp"" 2>&1")
$raw = Get-Content -Path $tmp -Raw -Encoding UTF8
Remove-Item $tmp -ErrorAction SilentlyContinue
# Baris pertama output.txt = timestamp, diikuti output asli terminal
$of = Join-Path $Folder 'output.txt'
Set-Content -Path $of -Value ("[$ts]`r`n$raw") -Encoding UTF8
# Tampilkan output ke caller
Get-Content -Path $of
