timeout /t 8 >nul
adb -s emulator-5554 shell am start -n com.example.flutter_realtime_notification/com.example.flutter_realtime_notification.MainActivity
adb -s 144042556J011948 shell am start -n com.example.flutter_realtime_notification/com.example.flutter_realtime_notification.MainActivity
timeout /t 8 >nul
adb -s emulator-5554 logcat -d > bukti\12-run-aplikasi\logcat-emulator-granted.txt 2>&1
adb -s 144042556J011948 logcat -d > bukti\12-run-aplikasi\logcat-hp-granted.txt 2>&1
