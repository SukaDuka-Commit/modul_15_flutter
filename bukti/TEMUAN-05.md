# TEMUAN-05 — Screenshot dialog izin emulator tidak terambil (System UI not responding)

## Kondisi
Pada Langkah 12c, screenshot dialog izin notifikasi pada emulator (Device A) tidak sempat diambil oleh pengguna karena System UI mengalami "not responding". Tidak ada file screenshot dialog izin emulator yang tersedia.

## Bukti pengganti (tidak difalsifikasi)
- Logcat sistem mencatat bahwa `GrantPermissionsActivity` (dialog izin notifikasi sistem) memang ditampilkan saat launch aplikasi pada kedua device (lihat bukti\12-run-aplikasi\logcat-*.txt, entri `com.android.permissioncontroller.permission.ui.GrantPermissionsActivity`).
- Logcat Flutter mencatat `I flutter : Notification permission granted: true` pada kedua device setelah izin diberikan via `pm grant` (lihat TEMUAN-04).

## Label
**Keterbalaikan bukti / Deviasi dari modul** — Alasan: bukti asli (screenshot dialog izin emulator) tidak dapat diambil karena System UI not responding; diganti dengan bukti logcat sistem dan log Flutter. Tidak ada file gambar yang dibuat ulang atau diedit.

## Catatan
Jika pengguna nanti mengirim screenshot dialog izin, file itu akan ditambahkan sendiri ke bukti\12-run-aplikasi\ oleh pengguna; agen tidak akan menambahkannya.
