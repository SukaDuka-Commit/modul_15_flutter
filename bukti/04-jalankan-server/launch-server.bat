@echo off
powershell -NoProfile -Command "Start-Process node -ArgumentList 'server.js' -WorkingDirectory 'D:\flutterprojects\real_time\flutter-realtime-server' -RedirectStandardOutput 'D:\flutterprojects\real_time\bukti\04-jalankan-server\server.log' -RedirectStandardError 'D:\flutterprojects\real_time\bukti\04-jalankan-server\server.err.log' -WindowStyle Hidden"
