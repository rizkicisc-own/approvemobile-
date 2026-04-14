# Migration Execution Checklist

Dokumen ini dipakai sebagai panduan kerja operasional agar migrasi backend Node.js ke Laravel berjalan rapi, bertahap, dan aman.

Fokus dokumen ini:
- apa yang sudah selesai
- apa yang masih harus dikerjakan
- urutan kerja yang disarankan
- checklist test sebelum cutover
- rollback plan jika ada kendala

Dokumen pendamping untuk parity test:
- `PARITY_VALIDATION_MATRIX.md`
- `PRIORITY1_UAT_RUNBOOK.md`

## 1. Target Migrasi

Target akhir migrasi:
- Flutter app menggunakan Laravel sebagai backend utama
- backend Node lama hanya dipakai sementara selama masa transisi
- semua endpoint penting sudah parity secara response, validasi, dan behavior
- koneksi Oracle stabil untuk semua PT yang dipakai

## 2. Prinsip Migrasi

Prinsip yang harus dijaga:
- migrasi per modul, jangan big-bang
- satu modul dianggap selesai jika route, logic, dan smoke test dasar sudah lolos
- Flutter diarahkan ke Laravel per area menggunakan `dart-define`
- endpoint yang menyentuh data produksi wajib diuji hati-hati
- semua response JSON Laravel harus tetap kompatibel dengan Flutter yang sekarang

## 3. Status Saat Ini

### Sudah selesai

- Laravel 8 sudah dibuat di folder `backend-laravel`
- Oracle extension PHP sudah aktif
- package `yajra/laravel-oci8` sudah terpasang
- PT config dan middleware `X-PT` sudah berjalan
- `auth/login` sudah ada di Laravel
- `setup/backdate` sudah ada di Laravel
- `setup/users` sudah ada di Laravel
- `setup/suppliers` sudah ada di Laravel
- `approvals` read utama sudah ada di Laravel
- `approvals` write utama sudah ada di Laravel
- `trxdtl-codes` sudah ada di Laravel
- `upload-jurnals` read/create sudah ada di Laravel
- `trn-jurnal` read/import sudah ada di Laravel
- `jurnals` read/details sudah ada di Laravel
- `jurnals` posting/reverse/posting-all sudah ada di Laravel
- `coyareas` sudah ada di Laravel
- `menus` sudah ada di Laravel
- `tables` sudah ada di Laravel
- `job-requests` sudah ada di Laravel
- `job-requests/{jobName}/output` sudah ada di Laravel
- `job-requests/{jobName}/log` sudah ada di Laravel
- `report-deposit` sudah ada di Laravel
- `report-pelunasan` sudah ada di Laravel
- `report-success-fee` sudah ada di Laravel
- `before-invoice` sudah ada di Laravel
- smoke test script untuk support/report sudah dibuat
- Flutter sudah mendukung base URL terpisah per area

### Masih tersisa

- validasi parity response terhadap backend Node untuk seluruh modul
- UAT menyeluruh lintas PT
- cutover final semua `API_*_BASE_URL` ke Laravel
- live smoke test support/report di environment yang punya izin Oracle penuh

## 4. Checklist Kerja Yang Harus Dikerjakan

### A. Infrastruktur

- Pastikan `php`, `composer`, `oci8`, dan `pdo_oci` aktif di environment target
- Pastikan Laravel bisa start normal dengan `php artisan serve`
- Pastikan semua PT di `config/approval.php` valid
- Pastikan credential Oracle tiap PT benar dan masih aktif
- Pastikan koneksi Oracle dari Laravel bisa dipakai untuk PT yang benar-benar digunakan user

### B. Konfigurasi Flutter

- Pastikan semua area yang sudah dimigrasikan punya `dart-define` sendiri
- Pastikan default `API_BASE_URL` masih bisa fallback ke Node
- Pastikan `API_AUTH_BASE_URL` diarahkan ke Laravel saat test login
- Pastikan `API_BACKDATE_BASE_URL` diarahkan ke Laravel saat test setup backdate
- Pastikan `API_SETUP_USERS_BASE_URL` diarahkan ke Laravel saat test setup user
- Pastikan `API_SETUP_SUPPLIERS_BASE_URL` diarahkan ke Laravel saat test setup supplier
- Pastikan `API_APPROVALS_BASE_URL` diarahkan ke Laravel saat test approval
- Pastikan `API_JURNALS_BASE_URL` diarahkan ke Laravel saat test jurnal

### C. Modul Support Dan Report

- Verifikasi parity `GET /api/coyareas`
- Verifikasi parity `GET /api/menus`
- Verifikasi parity `GET /api/tables`
- Verifikasi parity `GET /api/job-requests`
- Verifikasi parity `GET /api/job-requests/{jobName}/output`
- Verifikasi parity `GET /api/job-requests/{jobName}/log`
- Verifikasi parity `GET /api/report-deposit`
- Verifikasi parity `GET /api/report-pelunasan`
- Verifikasi parity `GET /api/report-success-fee`
- Verifikasi parity `GET /api/before-invoice`
- Jalankan smoke test support/report di host yang tidak terkena `ORA-12546: TNS:permission denied`

### D. Quality Check Per Modul

- Bandingkan status code Laravel vs Node
- Bandingkan shape JSON Laravel vs Node
- Bandingkan field null/empty string/number/date
- Pastikan filtering dan sorting hasil query sama
- Pastikan validasi input sama atau lebih aman
- Pastikan pesan error minimal cukup informatif untuk Flutter

### E. Testing Teknis

- Jalankan `php artisan route:list`
- Jalankan `php -l` untuk file service/controller yang diubah
- Jalankan smoke test read untuk modul yang aman
- Jalankan smoke test write hanya untuk data yang sudah disepakati aman diuji
- Jalankan `flutter analyze` untuk file yang terkena perubahan
- Cek log Laravel saat hit endpoint dari Flutter

### F. UAT Fungsional

- Test login per PT utama
- Test setup backdate read/update
- Test setup user list/create/update
- Test setup supplier list/create/update/bank CRUD
- Test approval list/detail
- Test approval update detail
- Test approval update invoice date
- Test approval approve/release/cancel
- Test upload jurnal list/create metadata
- Test trn jurnal list/import
- Test jurnal list/detail
- Test jurnal posting/reverse/posting-all

### G. UAT Lintas PT

- Pilih daftar PT yang benar-benar dipakai operasional
- Test minimal 1 akun valid per PT
- Cek apakah schema owner/package owner sesuai PT
- Cek apakah ada query yang hanya berjalan di PT tertentu
- Catat mismatch object Oracle jika ada perbedaan schema

### H. Monitoring Dan Log

- Tambahkan logging error Laravel yang cukup untuk endpoint kritikal
- Pastikan error Oracle mudah dilacak dari log
- Catat endpoint mana yang paling sering gagal saat UAT
- Catat request payload yang rawan mismatch

## 5. Urutan Kerja Yang Disarankan Dari Sekarang

1. Jalankan smoke test support/report di environment Oracle yang izinnya lengkap.
2. Buat smoke test tambahan untuk endpoint yang sekarang sudah pindah.
3. Jalankan UAT bertahap per modul di Flutter.
4. Jalankan UAT lintas PT.
5. Rapikan dokumentasi run command dan `dart-define`.
6. Setelah stabil, alihkan semua area Flutter ke Laravel.
7. Setelah cutover stabil, nonaktifkan endpoint Node yang sudah tidak dipakai.

## 6. Checklist Sebelum Cutover

- Semua route Laravel yang dibutuhkan sudah aktif
- Semua `dart-define` area sudah diarahkan ke Laravel
- Login berhasil di PT utama
- Modul setup utama lolos UAT
- Modul approval utama lolos UAT
- Modul jurnal utama lolos UAT
- Report/support yang dipakai user sudah lolos UAT
- Tidak ada blocker Oracle per PT utama
- Tim punya rollback plan yang jelas

## 7. Rollback Plan

Jika ada masalah saat cutover:
- arahkan kembali `API_*_BASE_URL` terkait ke backend Node
- restart Flutter / rebuild sesuai environment yang dipakai
- biarkan Laravel tetap hidup untuk investigasi log
- catat endpoint, payload, PT, dan waktu error

Rollback paling aman dilakukan per area:
- auth
- setup
- approvals
- jurnals
- reports/support

## 8. Command Yang Disarankan Saat Testing

### Start Laravel

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php artisan serve --host=127.0.0.1 --port=8000
```

### Flutter dengan area Laravel yang sudah dimigrasikan

```powershell
flutter run ^
  --dart-define=API_BASE_URL=http://localhost:8080/api ^
  --dart-define=API_AUTH_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_BACKDATE_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_SETUP_USERS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_SETUP_SUPPLIERS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_APPROVALS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_JURNALS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_SUPPORT_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_REPORTS_BASE_URL=http://127.0.0.1:8000/api
```

### Verifikasi route

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php artisan route:list
```

### Smoke test support

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php scripts\smoke_support.php menus NLS
php scripts\smoke_support.php tables NLS
php scripts\smoke_support.php job-requests NLS 10
php scripts\smoke_support.php coyareas NLS <USER_ID>
```

### Smoke test report

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php scripts\smoke_reports.php report-deposit NLS 5
php scripts\smoke_reports.php report-pelunasan NLS 5
php scripts\smoke_reports.php report-success-fee NLS 5
php scripts\smoke_reports.php before-invoice NLS 5
```

### Catatan environment

- Di environment kerja saat ini, live smoke test `support/report` gagal pada koneksi Oracle dengan `ORA-12546: TNS:permission denied`
- Lint script dan `php artisan route:list` tetap lolos, jadi blocker saat ini ada di izin koneksi Oracle runtime, bukan di syntax script

## 9. Catatan Risiko

Risiko utama migrasi ini:
- perbedaan object Oracle antar PT
- function/procedure package Oracle berbeda behavior per schema
- response JSON Laravel tidak 100% sama dengan Node
- query read lolos, tapi query write punya side effect yang berbeda
- test write langsung menyentuh data produksi

Mitigasi:
- uji read lebih dulu
- uji write pada data yang disepakati aman
- migrasi per area memakai `dart-define`
- simpan Node sebagai fallback sampai UAT selesai

## 10. Definition Of Done

Migrasi dianggap selesai jika:
- semua endpoint yang dipakai Flutter sudah ada di Laravel
- Flutter tidak lagi tergantung ke Node untuk flow utama
- UAT modul utama dan lintas PT sudah lolos
- cutover ke Laravel berjalan stabil
- rollback plan terdokumentasi
- tim setuju backend Node lama siap dipensiunkan
