# TEMUAN-04 — Izin notifikasi (12d): klik Allow diganti pm grant karena tidak ada kontrol UI

## Kondisi
Pada Langkah 12d (klik Allow di kedua device agar log menunjukkan "Notification permission granted: true"), agen tidak memiliki kemampuan mengoperasikan UI perangkat melalui computer-use (tidak ada jendela emulator/scrcpy yang dapat diverifikasi visual), dan Aturan melarang menebak koordinat tap atau memaksa adb input untuk mengoperasikan UI.

## Tindakan yang diambil (deviasi dari modul)
Karena tidak bisa menekan tombol "Allow" pada dialog izin notifikasi lewat UI, izin POST_NOTIFICATIONS diberikan secara paksa melalui ADB:
- `adb -s <serial> shell pm grant com.example.flutter_realtime_notification android.permission.POST_NOTIFICATIONS`
Hasil: sukses (True) pada kedua device (emulator-5554 dan 144042556J011948).

## Verifikasi
Setelah `pm grant`, logcat Flutter mencatat pada keduanya:
- `I flutter : Notification permission granted: true` (emulator 15:28:11, HP 15:28:10).

## Label
**Deviasi dari modul** — Alasan: modul mengasumsikan pengguna menekan "Allow" pada dialog runtime permission; karena tidak ada kontrol UI yang tersedia pada agen, izin diberikan via `pm grant` agar aplikasi dapat menerima notifikasi. Ini bukan perubahan kode sumber modul.

## File terkait
- bukti\12-run-aplikasi\logcat-emulator-granted2.txt, logcat-hp-granted2.txt (berisi "Notification permission granted: true")
- bukti\TEMUAN-05.md (dialog izin emulator tidak terambil)
