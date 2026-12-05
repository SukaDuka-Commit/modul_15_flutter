adb -s 144042556J011948 logcat -c
adb -s 144042556J011948 shell "dumpsys notification --noredact" > bukti-modifikasi-b\10-uji-perilaku\dumpsys-hp-sebelum.txt
powershell -NoProfile -ExecutionPolicy Bypass -File bukti-modifikasi-b\hitung-notif.ps1 -Serial 144042556J011948 > bukti-modifikasi-b\10-uji-perilaku\notif-sebelum.txt
node tools\kirim-beruntun.js http://192.168.100.7:3000 provider 3
powershell -NoProfile -Command "Start-Sleep -Seconds 3"
adb -s 144042556J011948 shell "dumpsys notification --noredact" > bukti-modifikasi-b\10-uji-perilaku\dumpsys-hp-sesudah.txt
powershell -NoProfile -ExecutionPolicy Bypass -File bukti-modifikasi-b\hitung-notif.ps1 -Serial 144042556J011948 > bukti-modifikasi-b\10-uji-perilaku\notif-sesudah.txt
adb -s 144042556J011948 logcat -d > bukti-modifikasi-b\10-uji-perilaku\logcat-provider.txt
powershell -NoProfile -Command "Select-String -Path 'bukti-modifikasi-b\10-uji-perilaku\logcat-provider.txt' -Pattern 'setState\(\) called after dispose|Unhandled Exception|FlutterError' | Out-File -FilePath 'bukti-modifikasi-b\10-uji-perilaku\cuplikan-galat.txt' -Encoding UTF8"
