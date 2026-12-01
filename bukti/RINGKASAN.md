# RINGKASAN Praktikum Modul 15 — Realtime Websocket Flutter Notification

## Tabel langkah praktikum

| NN | Langkah | Status | Tag git | Path bukti |
|----|---------|--------|---------|------------|
| 00 | persiapan-repo | BERHASIL | m-00-persiapan-repo | bukti/run.ps1, .gitignore |
| 01 | cek-versi | BERHASIL | m-01-cek-versi | bukti\01-cek-versi\ |
| 02 | init-server | BERHASIL | m-02-init-server | bukti\02-init-server\ |
| 03 | server-js | BERHASIL | m-03-server-js | bukti\03-server-js\ |
| 04 | jalankan-server | BERHASIL | m-04-jalankan-server | bukti\04-jalankan-server\ |
| 05 | ip-server | BERHASIL | m-05-ip-server | bukti\05-ip-server\ |
| 06 | flutter-create | BERHASIL | m-06-flutter-create | bukti\06-flutter-create\ |
| 07 | dependency | BERHASIL | m-07-dependency | bukti\07-dependency\ |
| 07b | pin-versi (flutter_local_notifications 19.0.0) | BERHASIL *(deviasi)* | m-07b-pin-versi | bukti\07b-pin-versi\ |
| 08 | manifest (POST_NOTIFICATIONS) | BERHASIL | m-08-manifest | bukti\08-manifest\ |
| 09 | kode-flutter (6 file lib) | GAGAL versi 23.0.4 → BERHASIL setelah pin 19.0.0 | m-09a..m-09f, m-09-analyze-ok | bukti\09-kode-flutter\, bukti\09-GAGAL-versi-terbaru\ |
| 10 | ganti-ip (192.168.100.7:3000) | BERHASIL | m-10-ganti-ip | bukti\10-ganti-ip\ |
| 11 | devices | BERHASIL | m-11-devices | bukti\11-devices\ |
| 11b | tes-konek-hp (browser) | BERHASIL *(isi visual tidak diverifikasi agen)* | m-11b-tes-konek-hp | bukti\11b-tes-konek-hp\ |
| 12 | run-aplikasi | PERLU MANUAL *(12e belum lengkap)* | — *(belum di-commit)* | bukti\12-run-aplikasi\ |
| 12a | desugaring (build.gradle.kts) | BERHASIL *(deviasi)* | m-12a-desugaring | bukti\12-GAGAL-desugaring\ |
| 13 | test-1 | PERLU MANUAL *(file sumber manual belum tersedia)* | — *(belum di-commit)* | bukti\13-test-1\ |
| 14 | test-1-kebalikan | DILEWATI | — | bukti\14-test-1-kebalikan\ |
| 15 | test-2 | DILEWATI | — | bukti\15-test-2\ |
| 99 | selesai-fase-a | — | m-99-selesai-fase-a | — |

## Keterangan status
- **BERHASIL**: langkah sesuai hasil diharapkan dan telah di-commit + di-tag.
- **PERLU MANUAL**: langkah belum dapat diselesaikan sepenuhnya karena berkas bukti manual (screenshot/pengoperasian UI dari pengguna) belum tersedia di sistem; tidak difalsifikasi.
- **DILEWATI**: langkah sengaja tidak dilaksanakan sesuai instruksi.

## TEMUAN

### TEMUAN-01 — flutter_local_notifikasi versi 23.0.4 gagal dianalisis (bukti\TEMUAN-01.md)
Versi terpasang saat itu: **23.0.4**. 5 error asli dari `flutter analyze` (lihat bukti\09-GAGAL-versi-terbaru\output.txt), semuanya pada `lib\services\notification_service.dart` kecuali satu pada `test\widget_test.dart`:
1. named parameter 'settings' diperlukan (InitializationSettings baris 20)
2. terlalu banyak argumen posisi (baris 20)
3. named parameter 'id' diperlukan (show() baris 52)
4. terlalu banyak argumen posisi (baris 53)
5. 'MyApp' isn't a class (test\widget_test.dart:16:35, file bawaan flutter create)
Penyebab: kode modul ditulis untuk API lama (posisi argumen), sedangkan rilis 23.0.4 menggunakan named parameter. Kode lib\ tidak diubah; solusi pin versi ke 19.0.0.
**Label: Deviasi dari modul** — Alasan: paket tidak mem-pin versi; API berubah menjadi named parameter pada rilis baru, sehingga dipin ke ^19.0.0 agar kompatibel dengan kode modul tanpa mengubah lib\.

### TEMUAN-02 — flutter analyze penuh: error di test\widget_test.dart (bukti\TEMUAN-02.md)
`flutter analyze lib` = No issues found. `flutter analyze` penuh = 1 issue pada `test\widget_test.dart:16:35` ('MyApp' isn't a class). File ini bawaan `flutter create`, modul tidak menyentuhnya, tidak diperbaiki, tidak dihapus.
**Label: bukan deviasi (catatan saja)** — file bawaan flutter create, di luar cakupan modul.

### TEMUAN-03 — Core library desugaring diperlukan (bukti\12-GAGAL-desugaring\TEMUAN-03.md)
`flutter build apk --debug` gagal: `Dependency ':flutter_local_notifications' requires core library desugaring to be enabled for :app.`
Perbaikan (diizinkan, satu-satunya pengecualian): `android/app/build.gradle.kts` ditambahkan `isCoreLibraryDesugaringEnabled = true` di compileOptions dan `coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")` di dependencies.
**Label: Deviasi dari modul** — Alasan: flutter_local_notifications 19.x requires core library desugaring; diperlukan untuk bisa build APK setelah pin versi paket agar kompatibel dengan kode modul. Hanya file build.gradle.kts diubah, tidak ada kode Dart/lib.

### TEMUAN-04 — Izin notifikasi: klik Allow (12d) diganti pm grant (bukti\TEMUAN-04.md)
Tidak ada kontrol UI yang tersedia pada agen untuk menekan tombol "Allow" pada dialog runtime permission; Aturan melarang menebak koordinat tap atau memaksa adb input untuk mengoperasikan UI. Izin diberikan via `adb shell pm grant ... android.permission.POST_NOTIFICATIONS` (berhasil keduanya), log Flutter mencatat "Notification permission granted: true".
**Label: Deviasi dari modul** — Alasan: modul mengasumsikan pengguna menekan "Allow"; karena tidak ada kontrol UI, izin diberikan via pm grant agar aplikasi dapat menerima notifikasi. Bukan perubahan kode sumber.

### TEMUAN-05 — Screenshot dialog izin emulator tidak terambil (System UI not responding) (bukti\TEMUAN-05.md)
Dialog izin notifikasi pada emulator tidak sempat diambil (System UI not responding). Bukti pengganti: logcat sistem mencatat GrantPermissionsActivity ditampilkan; log Flutter mencatat "Notification permission granted: true". Tidak ada file gambar yang dibuat ulang atau diedit.
**Label: Keterbalaikan bukti / Deviasi dari modul** — Alasan: bukti asli tidak dapat diambil; diganti bukti logcat.

### Fallback build-install karena file lock pada flutter run bersamaan (Langkah 12b)
`flutter run -d` untuk kedua device secara concurrent menyebabkan build emulator gagal (`Cannot create a file when that file already exists, errno = 183`) dan HP menunggu startup lock. Fallback yang diizinkan modul: `flutter build apk --debug` lalu `adb install -r` pada kedua device dan launch via `am start`. Catat sebagai fallback, bukan modifikasi kode modul.

## Catatan bukti manual (belum tersedia di sistem)
Berkas yang berada di `bukti_dari-pengguna\` (13-emulator-login.png, 13-emulator-halaman.png, 13-emulator-terkirim.png, 13-hp-notifikasi.png, dumpsys-emulator.txt, dumpsys-hp.txt, serta screenshot shade emulator dan HP) **belum tersedia di sistem saat ini**. Langkah 12e dan 13 tidak dapat di-commit dengan lengkap (tag m-12-run-aplikasi dan m-13-test-1 belum dibuat) sampai berkas tersebut ditempatkan. Tidak difalsifikasi.
