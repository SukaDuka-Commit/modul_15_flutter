# TEMUAN-03 — Core library desugaring diperlukan (deviasi dari modul, diizinkan)

## Error asli (disimpan di bukti\12-GAGAL-desugaring\output-error.txt, salinan dari bukti\12-run-aplikasi\output.txt)

```
FAILURE: Build failed with an exception.

* What went was:
Execution failed for task ':app:checkDebugAarMetadata'.
> A failure occurred while executing com.android.build.gradle.internal.tasks.CheckAarMetadataWorkAction
   > An issue was found when checking AAR metadata:

       1.  Dependency ':flutter_local_notifications' requires core library desugaring to be enabled
           for :app.
```

## Penyebab
flutter_local_notifications versi 19.0.0 (dipin pada langkah 07b agar kompatibel dengan kode modul) menggunakan fitur Java 8 yang mengharuskan `core library desugaring` di modul Android app. Kode modul dan file build.gradle.kts bawaan `flutter create` tidak mengaktifkannya.

## Perbaikan yang DIIZINKAN (satu-satunya pengecualian "di luar modul", per instruksi langkah 09 point 4)
Hanya file `android/app/build.gradle.kts` diubah (tidak ada perubahan kode Dart/lib):
1. Di blok `android { compileOptions { ... } }`: tambahkan `isCoreLibraryDesugaringEnabled = true`.
2. Di level paling bawah file: tambahkan blok `dependencies { coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4") }`.

Git diff disimpan di bukti\12-GAGAL-desugaring\, commit terpisah, tag m-12a-desugaring. Setelah ini build diulangi. Jika masih gagal dengan error lain (bukan desugaring): BERHENTI dan laporkan, tanpa memperbaiki.

## Catatan untuk RINGKASAN.md
Masukkan ke bagian TEMUAN dengan label "Deviasi dari modul" dan alasan: flutter_local_notifications 19.x requires core library desugaring; diperlukan untuk bisa build APK setelah pin versi paket agar kompatibel dengan kode modul.
