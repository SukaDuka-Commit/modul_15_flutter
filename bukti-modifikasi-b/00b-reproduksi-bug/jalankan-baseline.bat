adb -s 144042556J011948 logcat -c
adb -s 144042556J011948 shell "dumpsys notification --noredact" > bukti-modifikasi-b\00b-reproduksi-bug\dumpsys-hp-sebelum.txt
powershell -NoProfile -ExecutionPolicy Bypass -File bukti-modifikasi-b\hitung-notif.ps1 -Serial 144042556J011948 > bukti-modifikasi-b\00b-reproduksi-bug\notif-sebelum.txt
node tools\kirim-beruntun.js http://192.168.100.7:3000 baseline 3
powershell -NoProfile -Command "Start-Sleep -Seconds 3"
adb -s 144042556J011948 shell "dumpsys notification --noredact" > bukti-modifikasi-b\00b-reproduksi-bug\dumpsys-hp-sesudah.txt
powershell -NoProfile -ExecutionPolicy Bypass -File bukti-modifikasi-b\hitung-notif.ps1 -Serial 144042556J011948 > bukti-modifikasi-b\00b-reproduksi-bug\notif-sesudah.txt
adb -s 144042556J011948 logcat -d > bukti-modifikasi-b\00b-reproduksi-bug\logcat-baseline.txt
powershell -NoProfile -Command "Select-String -Path 'bukti-modifikasi-b\00b-reproduksi-bug\logcat-baseline.txt' -Pattern 'setState\(\) called after dispose|Unhandled Exception|FlutterError' | Out-File -FilePath 'bukti-modifikasi-b\00b-reproduksi-bug\cuplikan-galat.txt' -Encoding UTF8"
