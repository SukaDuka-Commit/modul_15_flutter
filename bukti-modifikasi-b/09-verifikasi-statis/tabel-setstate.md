# Perbandingan kemunculan `setState` — announcement_page.dart

| Kondisi | Jumlah baris mengandung `setState` |
|---------|------------------------------------|
| Sebelum (tag `a-99-selesai-modifikasi-a`) | 5 |
| Sesudah (HEAD, modifikasi-b) | 0 |

Perintah:
- `git show a-99-selesai-modifikasi-a:flutter_realtime_notification/lib/features/announcement/pages/announcement_page.dart | Select-String -Pattern "setState"`
- `Get-Content flutter_realtime_notification/lib/features/announcement/pages/announcement_page.dart | Select-String -Pattern "setState"`

Lima baris sebelum (dari output asli):
```
    setState(() => _isConnected = _socketService.isConnected);
        setState(() {
        setState(() => _isConnected = true);
        setState(() => _isConnected = false);
    setState(() {
```
Sesudah: tidak ada baris (0). Seluruh state kini di `AnnouncementProvider` via `notifyListeners()`.
