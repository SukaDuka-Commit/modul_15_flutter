# Perbandingan Jumlah Baris (Sebelum vs Sesudah Refaktor)

| Berkas | Sebelum (baris) | Sesudah (baris) | Selisih |
|--------|-----------------|-----------------|---------|
| lib\pages\login_page.dart (sebelum) / lib\features\auth\pages\login_page.dart (sesudah) | 86 | 70 | -16 |
| lib\pages\announcement_page.dart (sebelum) / lib\features\announcement\pages\announcement_page.dart (sesudah) | 193 | 113 | -80 |

Catatan:
- Pengurangan baris pada halaman disebabkan oleh pemindahan subtree UI ke dalam widget terpisah di folder widgets\ (potong-tempel, tanpa mengubah logika/perilaku).
- Jumlah baris keseluruhan lib\ bertambah karena ada berkas widget baru yang memuat ulang struktur subtree yang dipindahkan (tidak ada koding ulang logika).
- Detail baris semua berkas: bukti-modifikasi-a\00-baseline\baris-sebelum.txt (sebelum) dan bukti-modifikasi-a\06-verifikasi-statis\baris-sesudah.txt (sesudah).
