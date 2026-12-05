# RINGKASAN Modifikasi-b — Global State Management (Provider)

Branch: `modifikasi-b-provider` (dari tag `a-99-selesai-modifikasi-a`)
Tujuan: Menerapkan Provider di atas Modifikasi A, membuktikan 3 masalah kode modul ada sebelum dan teratasi sesudah.

## 1) Tabel langkah

| NN | Langkah | Status | Tag | Path bukti |
|----|---------|--------|-----|------------|
| b-00a | alat-uji | BERHASIL | b-00a-alat-uji | bukti-modifikasi-b\00a-alat-uji\ |
| b-00b | reproduksi-bug | BERHASIL | b-00b-reproduksi-bug | bukti-modifikasi-b\00b-reproduksi-bug\ |
| b-01 | dependency | BERHASIL (dengan deviasi analyzer) | b-01-dependency | bukti-modifikasi-b\01-dependency\ |
| b-02 | config | BERHASIL | b-02-config | bukti-modifikasi-b\02-config\ |
| b-03a | socket-history | BERHASIL | b-03a-socket-history | bukti-modifikasi-b\03a-socket-history\ |
| b-03b | notif-id | BERHASIL | b-03b-notif-id | bukti-modifikasi-b\03b-notif-id\ |
| b-04 | session-provider | BERHASIL | b-04-session-provider | bukti-modifikasi-b\04-session-provider\ |
| b-05 | announcement-provider | BERHASIL | b-05-announcement-provider | bukti-modifikasi-b\05-announcement-provider\ |
| b-06 | wiring | BERHASIL | b-06-wiring | bukti-modifikasi-b\06-wiring\ |
| b-07 | login-session | BERHASIL | b-07-login-session | bukti-modifikasi-b\07-login-session\ |
| b-08 | announcement-page-provider | BERHASIL | b-08-announcement-page-provider | bukti-modifikasi-b\08-announcement-page-provider\ |
| b-09 | verifikasi-statis | BERHASIL | b-09-verifikasi-statis | bukti-modifikasi-b\09-verifikasi-statis\ |
| b-10 | uji-perilaku | BERHASIL | b-10-uji-perilaku | bukti-modifikasi-b\10-uji-perilaku\ |
| b-99 | selesai-modifikasi-b | — | b-99-selesai-modifikasi-b | — |

## 2) SEBELUM vs SESUDAH — tiga masalah (Bab 4.3)

| Masalah | SEBELUM (kode modul, b-00b) | SESUDAH (Provider, b-10) | Sumber angka |
|---------|----------------------------|--------------------------|--------------|
| Galat `setState() called after dispose()` | 3 entri / 3 baris `setState()` / 3 baris `Unhandled Exception` (9 baris cuplikan) saat 3 pesan sedetik dikirim setelah halaman ditinggalkan | 0 baris `setState()` / 0 `Unhandled Exception` / 0 `FlutterError` | `bukti-modifikasi-b\00b-reproduksi-bug\cuplikan-galat.txt` vs `bukti-modifikasi-b\10-uji-perilaku\cuplikan-galat.txt`; `09-verifikasi-statis\tabel-setstate.md` (5 → 0 kemunculan `setState` di page) |
| Riwayat server vs daftar UI | Server menyimpan 3 pesan `baseline-1..3` (`server.log`), tetapi daftar UI setelah Masuk lagi kosong (verifikasi visual oleh pengguna; agen tidak menilai gambar) | Server menyimpan 6 pesan (`baseline-1..3` + `provider-1..3`); daftar UI langsung berisi 6 item saat login (verifikasi visual oleh pengguna; agen tidak menilai gambar) | `bukti-modifikasi-b\00b-reproduksi-bug\02-hp-riwayat-baseline.png` + `server.log`; `bukti-modifikasi-b\10-uji-perilaku\03-hp-riwayat.png`, `03-emulator-riwayat.png` + `server.log` |
| Notifikasi untuk 3 pesan sedetik | `total=0 pengumuman=0` sebelum dan sesudah kirim `baseline-1..3` (3 pesan dalam detik sama, ID sama → tidak ada pengumuman tersisa) | `total=0 pengumuman=0` → `total=4 pengumuman=3` saat kirim `provider-1..3` (3 pengumuman dengan ID berbeda + 1 ringkasan grup); setelah kirim "Tes Provider": emulator `0/0` (pengirim), HP `total=5 pengumuman=4` (3+1) | `00b-reproduksi-bug\notif-sebelum.txt` / `notif-sesudah.txt`; `10-uji-perilaku\notif-sebelum.txt` / `notif-sesudah.txt` / `hitung-notif.ps1` |

Catatan: `id=0` adalah ringkasan grup Android, bukan pengumuman (disesuai fungsi `hitung-notif.ps1`). Agen tidak menilai isi gambar; verifikasi visual oleh pengguna.

## 3) Berkas baru / berubah

Baru:
- `tools/kirim-beruntun.js`, `tools/package.json`, `tools/package-lock.json`
- `lib/core/config/app_config.dart`
- `lib/features/auth/state/session_provider.dart`
- `lib/features/announcement/state/announcement_provider.dart`
- `bukti-modifikasi-b/run.ps1`, `hitung-notif.ps1`, `launch-server-b.bat`

Berubah:
- `lib/core/services/socket_service.dart` (dukungan `announcement:history`)
- `lib/core/services/notification_service.dart` (ID notifikasi `& 0x7FFFFFFF`)
- `lib/my_app.dart` (MultiProvider)
- `lib/features/auth/pages/login_page.dart` (SessionProvider.login)
- `lib/features/announcement/pages/announcement_page.dart` (tanpa argumen, state ke provider; `setState` 5 → 0)
- `lib/features/announcement/widgets/{connection_banner,announcement_list,announcement_form}.dart` (context.select/watch)
- `pubspec.yaml`, `pubspec.lock` (provider 6.1.5+1)
- `analysis_options.yaml` (exception analyzer)
- `android/gradle/wrapper/gradle-wrapper.properties`, `android/settings.gradle.kts` (deviasi SDK)

## 4) Versi paket
- provider: **6.1.5+1** (`pubspec.yaml`: `provider: ^6.1.5+1`)
- flutter_local_notifications: tetap **19.0.0**
- Flutter SDK: berubah dari 3.47.2 → **3.50.2** (`D:\flutter\bin\flutter.bat`)

## 5) Temuan & kendala (apa adanya)
1. **Server mati saat jeda 2 hari**, dijalankan ulang di awal b-00b atas izin pengguna; riwayat memori kosong saat start, sebelum pengiriman baseline belum ada pesan yang hilang. Server tidak di-restart lagi sampai b-10 selesai.
2. **SDK Flutter berubah 3.47.2 → 3.50.2** (`C:\fluttersdk` tidak ada; `D:\flutter`). `flutter analyze lib` awalnya menghasilkan 14 info `deprecated_member_use` (`material.dart` deprecated). Atas izin pengguna, ditambahkan `errors: deprecated_member_use: ignore` di `analysis_options.yaml` (di luar `lib\`), bukan mengganti import kode.
3. **Build APK gagal** di b-10 karena AGP 9.1.0 < minimum Flutter 9.1.1. Atas izin pengguna, `gradle-wrapper.properties` (9.3.1→9.5.0) dan `settings.gradle.kts` (AGP 9.1.0→9.1.1) diubah; build ulang berhasil (warning support Kotlin/AGP). Deviasi `android\` ini tercatat di `bukti-modifikasi-b\10-uji-perilaku\perubahan-android.txt`.
4. `npm install socket.io-client` di `tools\` menghasilkan 3 high severity vulnerabilities (tidak diperbaiki, dicatat).
5. Pengguna melakukan seluruh operasi UI/login; agen tidak menilai isi gambar (verifikasi visual oleh pengguna).
6. Semua langkah `flutter analyze lib` setelah b-01 = "No issues found!".
7. Tidak ada push ke GitHub.
