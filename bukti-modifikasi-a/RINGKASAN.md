# RINGKASAN Modifikasi-a — Refaktor UI Fitur/Pages/Widgets

Branch: `modifikasi-a-feature-pages-widgets` (dibuat dari tag `m-99-selesai-fase-a`)
Tujuan: Pemindahan dan pecahan kode UI (fitur → pages → widgets) TANPA mengubah perilaku, teks, atau tampilan.

## Tabel langkah modifikasi-a

| NN | Langkah | Status | Tag | Path bukti |
|----|---------|--------|-----|------------|
| a-00 | baseline | BERHASIL | a-00-baseline | bukti-modifikasi-a\00-baseline\ |
| a-01 | core-services | BERHASIL | a-01-core-services | bukti-modifikasi-a\01-core-services\ |
| a-02 | core-model | BERHASIL | a-02-core-model | bukti-modifikasi-a\02-core-model\ |
| a-03 | pages-ke-fitur | BERHASIL | a-03-pages-ke-fitur | bukti-modifikasi-a\03-pages-ke-fitur\ |
| a-04a | announcement-app-bar-title | BERHASIL | a-04a-announcement-app-bar-title | bukti-modifikasi-a\04a-announcement-app-bar-title\ |
| a-04b | connection-banner | BERHASIL | a-04b-connection-banner | bukti-modifikasi-a\04b-connection-banner\ |
| a-04c | announcement-form | BERHASIL | a-04c-announcement-form | bukti-modifikasi-a\04c-announcement-form\ |
| a-04d | receiver-info | BERHASIL | a-04d-receiver-info | bukti-modifikasi-a\04d-receiver-info\ |
| a-04e | history-header | BERHASIL | a-04e-history-header | bukti-modifikasi-a\04e-history-header\ |
| a-04f | announcement-tile | BERHASIL | a-04f-announcement-tile | bukti-modifikasi-a\04f-announcement-tile\ |
| a-04g | announcement-list | BERHASIL | a-04g-announcement-list | bukti-modifikasi-a\04g-announcement-list\ |
| a-05a | name-field | BERHASIL | a-05a-name-field | bukti-modifikasi-a\05a-name-field\ |
| a-05b | role-selector | BERHASIL | a-05b-role-selector | bukti-modifikasi-a\05b-role-selector\ |
| a-06 | verifikasi-statis | BERHASIL | a-06-verifikasi-statis | bukti-modifikasi-a\06-verifikasi-statis\ |
| a-07 | uji-perilaku | BERHASIL | a-07-uji-perilaku | bukti-modifikasi-a\07-uji-perilaku\ |
| a-99 | selesai-modifikasi-a | — | a-99-selesai-modifikasi-a | — |

## Daftar widget baru (bagian dari refaktor)

| Widget | Berkas | Lokasi |
|--------|--------|--------|
| AnnouncementAppBarTitle | announcement_app_bar_title.dart | lib\features\announcement\widgets\ |
| ConnectionBanner | connection_banner.dart | lib\features\announcement\widgets\ |
| AnnouncementForm | announcement_form.dart | lib\features\announcement\widgets\ |
| ReceiverInfo | receiver_info.dart | lib\features\announcement\widgets\ |
| HistoryHeader | history_header.dart | lib\features\announcement\widgets\ |
| AnnouncementTile | announcement_tile.dart | lib\features\announcement\widgets\ |
| AnnouncementList | announcement_list.dart | lib\features\announcement\widgets\ |
| NameField | name_field.dart | lib\features\auth\widgets\ |
| RoleSelector | role_selector.dart | lib\features\auth\widgets\ |

## File model baru

| Berkas | Isi | Lokasi |
|--------|-----|--------|
| user_role.dart | `enum UserRole { sender, receiver }` (dipindahkan dari login_page.dart) | lib\core\models\ |

## File yang dipindah (git mv, riwayat terjaga)

| Dari | Ke |
|------|-----|
| lib\services\notification_service.dart | lib\core\services\notification_service.dart |
| lib\services\socket_service.dart | lib\core\services\socket_service.dart |
| lib\pages\login_page.dart | lib\features\auth\pages\login_page.dart |
| lib\pages\announcement_page.dart | lib\features\announcement\pages\announcement_page.dart |

Folder `lib\pages\` dan `lib\services\` yang kosong dihapus. Semua import menggunakan bentuk `package:flutter_realtime_notification/...`.

## Hasil verifikasi statis (a-06)
- `flutter analyze lib` = "No issues found!" (seluruh rangkaian).
- `git diff -M m-99-selesai-fase-a HEAD -- flutter_realtime_notification/lib` hanya menyentuh `lib/`; tidak ada perubahan `server\`, `android\`, `pubspec.yaml`, atau `test\`.
- Perbandingan baris: `login_page.dart` 86 → 70; `announcement_page.dart` 193 → 113 (detail di bukti-modifikasi-a\06-verifikasi-statis\perbandingan.md).

## Hasil uji perilaku (a-07)
- Server berjalan, `curl http://localhost:3000` = "Realtime Announcement Server is running."
- `flutter build apk --debug` berhasil; install -r ke emulator-5554 (Andi/Pengirim) dan 144042556J011948 (Budi/Penerima) berhasil.
- Login kedua device berhasil; server.log mencatat "Client connected".
- Kirim "Tes refactor A" dari emulator → server.log mencatat "New announcement from Andi : Tes refactor A."
- Dumpsys: emulator (pengirim) = 0 baris `NotificationRecord(`; HP (penerima) = 5 baris `NotificationRecord(` (≥1, sesuai harapan).
- Server dimatikan setelah uji selesai.

## Temuan / kendala
- Tidak ada perubahan perilaku, teks, atau tampilan (pengoperasian UI dilakukan oleh pengguna; agen tidak menilai isi gambar).
- Semua langkah analyze lib bersih (No issues found!).
- Tidak ada file yang diubah di luar `lib\`.

## Git tags (branch modifikasi-a-feature-pages-widgets)

`a-00-baseline` … `a-07-uji-perilaku`, ditutup dengan `a-99-selesai-modifikasi-a`.
