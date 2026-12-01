# TEMUAN-01 — Gagal flutter analyze dengan flutter_local_notifications versi terbaru (23.0.4)

## Kondisi saat kegagalan
- Langkah: 09-kode-flutter (diulang sebagai 07b-pin-versi kemudian 09-kode-flutter baru).
- Perintah yang dijalankan: `cd flutter_realtime_notification & flutter pub get & flutter analyze`
- Paket `flutter_local_notifications` yang ter-resolve: **23.0.4** (terpasang via `flutter pub add flutter_local_notifications` tanpa pin versi, pada langkah 07).
- Enam file `lib\` disalin PERSIS dari `MODUL_KODE.md`, tanpa modifikasi apa pun.

## 5 error asli dari `flutter analyze` (output asli disimpan di bukti\09-GAGAL-versi-terbaru\output.txt)

1. `lib\services\notification_service.dart:20:43` — error: The named parameter 'settings' is required, but there's no corresponding argument.
2. `lib\services\notification_service.dart:20:54` — error: Too many positional arguments: 0 expected, but 1 found.
3. `lib\services\notification_service.dart:52:43` — error: The named parameter 'id' is required, but there's no corresponding argument.
4. `lib\services\notification_service.dart:53:7` — error: Too many positional arguments: 0 expected, but 4 found.
5. `test\widget_test.dart:16:35` — error: The name 'MyApp' isn't a class. (file bawaan `flutter create`, tidak disentuh modul — catat di TEMUAN-02).

Total: 5 issues found.

## Penjelasan penyebab
Kode modul ditulis untuk API `flutter_local_notifications` lama (posisi argumen pada `InitializationSettings(...)` dan `show(...)`). Rilis terbaru (23.0.4) mengubah API menjadi **named parameter** (`InitializationSettings(settings: ...)`, `show(id: ..., title: ..., body: ..., ...)`), sehingga kode modul yang tidak mem-pin versi gagal dianalisis. Karena kode lib\ tidak boleh diubah, solusinya adalah menurunkan (pin) `flutter_local_notifications` ke versi yang kompatibel dengan API lama (^19.0.0) pada langkah 07b-pin-versi, lalu mengulangi langkah 09.

## Status
- Bukti kegagalan diarsipkan di `bukti\09-GAGAL-versi-terbaru\` (perintah.txt, output.txt, status.txt tetap apa adanya, status = GAGAL).
- Langkah berikutnya: 07b-pin-versi (pin flutter_local_notifications:^19.0.0).
