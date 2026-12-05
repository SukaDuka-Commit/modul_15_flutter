# Perbandingan jumlah baris halaman (sebelum vs sesudah modifikasi-b)

| Berkas | Sebelum (`a-99-selesai-modifikasi-a`) | Sesudah (HEAD) |
|--------|---------------------------------------|----------------|
| lib\features\announcement\pages\announcement_page.dart | 113 | 72 |
| lib\features\auth\pages\login_page.dart | 70 | 73 |

Perintah:
- `(git show a-99-selesai-modifikasi-a:<path>) | Measure-Object -Line`
- `(Get-Content <path> | Measure-Object -Line).Lines`

Catatan: `announcement_page.dart` menyusut karena state/daftar/notifikasi/koneksi dipindah ke `AnnouncementProvider`; `login_page.dart` bertambah 3 baris karena pemanggilan `SessionProvider.login()` dan import tambahan.
