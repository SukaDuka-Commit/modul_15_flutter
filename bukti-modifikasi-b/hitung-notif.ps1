param([string]$Serial)
$raw = (adb -s $Serial shell "dumpsys notification --noredact") -join "`n"
$ids = [regex]::Matches($raw, 'NotificationRecord\(\S+ pkg=com\.example\.flutter_realtime_notification user=\S+ id=(\d+)') | ForEach-Object { $_.Groups[1].Value }
$total = @($ids).Count
$pengumuman = @($ids | Where-Object { $_ -ne '0' }).Count
"total=$total pengumuman=$pengumuman"
