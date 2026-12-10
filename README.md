# Aplikasi Resep TheMealDB (Flutter)

Aplikasi Flutter yang mengonsumsi API publik **TheMealDB** untuk mencari dan menampilkan resep makanan. Kode dipisah menjadi **Model**, **Service**, dan **UI**.

## Anggota Kelompok

| Nama | NIM |
|---|---|
| Hanif Maulana Akrama | 241080200049 |
| Al-Zastrouw Mulla Sadra | 241080200052 |
| Noval Bagas Irianto | 241080200024 |
| Ryan Danauarta | 231080200110 |

## Informasi API

| Item | Keterangan |
|---|---|
| Nama API | TheMealDB |
| Situs | https://www.themealdb.com/api.php |
| Base URL | `https://www.themealdb.com/api/json/v1/1` |
| Autentikasi | Tidak perlu daftar. Angka `1` pada URL adalah API key uji coba gratis |
| Metode | HTTP GET |
| Format respons | JSON |


## Fitur

- Pencarian makanan berdasarkan nama
- Daftar hasil dengan `FutureBuilder` + `ListView.builder`
- Penanganan **loading** (indikator), **error** (pesan + tombol "Coba lagi"), dan **data kosong**
- Halaman detail: bahan dan cara membuat


### Catatan Android Release

Untuk build APK release, tambahkan izin internet di `android/app/src/main/AndroidManifest.xml`, di atas tag `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Mode debug tidak memerlukannya.

## Pemecahan Masalah

| Masalah | Solusi |
|---|---|
| `Target of URI doesn't exist: 'package:http/http.dart'` | Jalankan `flutter pub add http` lalu `flutter pub get` |
| Muncul pesan "Tidak dapat terhubung" | Periksa koneksi internet perangkat/emulator |
| Gambar tidak tampil | Biasanya karena koneksi lambat, ikon pengganti akan muncul |
| Hasil pencarian kosong | Gunakan kata kunci bahasa Inggris, misalnya `chicken` atau `cake` |