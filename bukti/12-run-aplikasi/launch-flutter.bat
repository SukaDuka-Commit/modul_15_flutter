md "D:\flutterprojects\real_time\bukti\12-run-aplikasi" >nul 2>&1
start "FlutterEmulator" cmd /c "cd /d D:\flutterprojects\real_time\flutter_realtime_notification & flutter run -d emulator-5554 > D:\flutterprojects\real_time\bukti\12-run-aplikasi\log-emulator.log 2>&1"
start "FlutterHP" cmd /c "cd /d D:\flutterprojects\real_time\flutter_realtime_notification & flutter run -d 144042556J011948 > D:\flutterprojects\real_time\bukti\12-run-aplikasi\log-hp.log 2>&1"
