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
# Tulis perintah ke file bat sementara, jalankan, tangkap stdout+stderr
$bat = [System.IO.Path]::GetTempFileName() + '.bat'
$tmp = [System.IO.Path]::GetTempFileName()
[System.IO.File]::WriteAllText($bat, $Cmd)
cmd /c ("""$bat"" > ""$tmp"" 2>&1")
$raw = Get-Content -Path $tmp -Raw -Encoding UTF8
Remove-Item $bat -ErrorAction SilentlyContinue
Remove-Item $tmp -ErrorAction SilentlyContinue
# Baris pertama output.txt = timestamp, diikuti output asli terminal
$of = Join-Path $Folder 'output.txt'
Set-Content -Path $of -Value ("[$ts]`r`n$raw") -Encoding UTF8
# Tampilkan output ke caller
Get-Content -Path $of
