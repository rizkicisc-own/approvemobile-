# Migration Plan: Node.js Backend to Laravel

## Status Ringkas

Migrasi backend dari Node.js ke Laravel sudah masuk tahap lanjut.

Kondisi saat ini:
- Laravel 8 sudah berjalan di folder `backend-laravel`
- koneksi Oracle sudah aktif
- middleware PT berbasis header `X-PT` sudah aktif
- Flutter sudah mendukung base URL terpisah per area dengan `dart-define`
- mayoritas modul utama sudah punya route dan logic di Laravel
- backend Node masih dipertahankan sebagai fallback selama fase UAT dan cutover

## Kenapa Laravel 8

Environment lokal saat ini memakai PHP `7.4.x`, sehingga Laravel 8 adalah versi yang aman dan kompatibel.

## Fondasi Yang Sudah Siap

- `config/approval.php`
  - daftar PT
  - alias PT
  - konfigurasi Oracle per PT
  - mapping backdate param
- middleware `ResolvePtDatabase`
  - membaca `X-PT`
  - normalisasi alias PT
  - memilih credential Oracle sesuai PT
- service Oracle berbasis OCI8
- route API Laravel aktif dan sudah mencakup modul utama

## Modul Yang Sudah Dimigrasikan

### System

- `GET /api/health`
- `GET /api/pt-configured`
- `GET /api/context`

### Auth

- `POST /api/auth/login`

### Setup

- semua endpoint `setup/backdate`
- `GET /api/setup/users`
- `POST /api/setup/users`
- `PUT /api/setup/users/{userId}`
- `GET /api/setup/suppliers`
- `POST /api/setup/suppliers`
- `PUT /api/setup/suppliers/{suplCustId}`
- `GET /api/setup/suppliers/{custId}/banks`
- `POST /api/setup/suppliers/{custId}/banks`
- `PUT /api/setup/suppliers/{custId}/banks/{bankAcctNo}`
- `DELETE /api/setup/suppliers/{custId}/banks/{bankAcctNo}`
- `GET /api/setup/banks`

### Approval

- `GET /api/approvals`
- `GET /api/approvals/action-permissions`
- `GET /api/approvals/{id}`
- `GET /api/approvals/{invoiceNo}/details`
- `PUT /api/approvals/{invNumber}/details/{invDtlNo}`
- `PUT /api/approvals/{invNo}/invoice-date`
- `POST /api/approvals/{id}/approve`
- `POST /api/approvals/{id}/reject`
- `POST /api/approvals/{invNumber}/invoice-approve`
- `POST /api/approvals/{invNumber}/invoice-release`
- `POST /api/approvals/{invNumber}/invoice-cancel`
- `GET /api/trxdtl-codes`

### Jurnal

- `GET /api/upload-jurnals`
- `POST /api/upload-jurnals`
- `GET /api/trn-jurnal`
- `POST /api/trn-jurnal/process-import`
- `GET /api/jurnals`
- `GET /api/jurnals/{jhdrNo}/details`
- `POST /api/jurnals/{jhdrNo}/posting`
- `POST /api/jurnals/{jhdrNo}/reverse`
- `POST /api/jurnals/posting-all`

### Support

- `GET /api/coyareas`
- `GET /api/menus`
- `GET /api/tables`
- `GET /api/job-requests`
- `GET /api/job-requests/{jobName}/output`
- `GET /api/job-requests/{jobName}/log`

### Report

- `GET /api/report-deposit`
- `GET /api/report-pelunasan`
- `GET /api/report-success-fee`
- `GET /api/before-invoice`

## Integrasi Flutter Yang Sudah Disiapkan

Flutter saat ini sudah bisa mengarahkan area tertentu ke Laravel tanpa memutus area lain yang masih di Node.

`dart-define` yang sudah didukung:
- `API_BASE_URL`
- `API_AUTH_BASE_URL`
- `API_BACKDATE_BASE_URL`
- `API_SETUP_USERS_BASE_URL`
- `API_SETUP_SUPPLIERS_BASE_URL`
- `API_APPROVALS_BASE_URL`
- `API_JURNALS_BASE_URL`
- `API_SUPPORT_BASE_URL`
- `API_REPORTS_BASE_URL`

## Yang Masih Harus Dikerjakan

Fokus berikutnya bukan lagi migrasi endpoint besar, tetapi stabilisasi dan validasi:

- smoke test read/write untuk modul yang sudah pindah
- parity check JSON response Laravel vs Node
- parity check behavior Oracle per PT
- UAT lintas PT untuk flow utama
- dokumentasi run/cutover yang final
- cutover bertahap Flutter ke Laravel penuh
- rencana penonaktifan backend Node lama
- validasi live support/report di host yang tidak terkena `ORA-12546`

## Urutan Kerja Berikutnya

### Phase 1: Stabilization

- jalankan smoke test script support dan report di environment Oracle yang izinnya lengkap
- tambah smoke test untuk approval write dan jurnal write bila ada data uji yang aman
- review response JSON untuk field null/date/number

### Phase 2: UAT

- UAT login
- UAT setup backdate
- UAT setup user
- UAT setup supplier dan bank supplier
- UAT approval read/write
- UAT jurnal read/write
- UAT support/report

### Phase 3: Cross-PT Validation

- uji PT utama satu per satu
- cek object Oracle yang berbeda antar schema
- cek package/procedure yang sensitif terhadap owner

### Phase 4: Cutover

- arahkan seluruh `API_*_BASE_URL` ke Laravel
- monitor error log Laravel
- simpan backend Node sebagai fallback sementara

### Phase 5: Decommission

- identifikasi endpoint Node yang sudah tidak dipakai
- matikan dependency Flutter ke Node
- siapkan cleanup backend lama

## Risiko Utama

- ada perbedaan object Oracle antar PT
- package Oracle berbeda behavior per schema
- beberapa endpoint read sudah jalan, tapi write perlu data uji yang aman
- response Laravel mungkin masih punya perbedaan kecil terhadap Node
- cutover terlalu cepat bisa menyulitkan rollback

## Mitigasi

- gunakan `dart-define` per area
- lakukan UAT bertahap
- uji read lebih dulu, write belakangan
- simpan Node sebagai fallback sampai stabil
- dokumentasikan rollback per area

## Verifikasi Minimal Yang Sudah Dilakukan

- `php -l` untuk file service/controller Laravel yang diubah
- `php artisan route:list`
- smoke test Oracle untuk sebagian modul setup
- `php -l` untuk `scripts/smoke_support.php` dan `scripts/smoke_reports.php`
- integrasi route Flutter per area melalui `DatabaseService`
- live smoke test `support/report` sudah dicoba, tetapi terblokir `ORA-12546: TNS:permission denied` di environment ini

## Command Penting

### Start Laravel

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php artisan serve --host=127.0.0.1 --port=8000
```

### Flutter Dengan Laravel Per Area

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

### Smoke Test Support

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php scripts\smoke_support.php menus NLS
php scripts\smoke_support.php tables NLS
php scripts\smoke_support.php job-requests NLS 10
php scripts\smoke_support.php coyareas NLS <USER_ID>
```

### Smoke Test Report

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php scripts\smoke_reports.php report-deposit NLS 5
php scripts\smoke_reports.php report-pelunasan NLS 5
php scripts\smoke_reports.php report-success-fee NLS 5
php scripts\smoke_reports.php before-invoice NLS 5
```

## Referensi Dokumen Pendamping

- [MIGRATION_EXECUTION_CHECKLIST.md](/d:/WORKSPACE/approval_app/backend-laravel/MIGRATION_EXECUTION_CHECKLIST.md)
- [PARITY_VALIDATION_MATRIX.md](/d:/WORKSPACE/approval_app/backend-laravel/PARITY_VALIDATION_MATRIX.md)
- [PRIORITY1_UAT_RUNBOOK.md](/d:/WORKSPACE/approval_app/backend-laravel/PRIORITY1_UAT_RUNBOOK.md)
- [BACKDATE_LARAVEL_RUN.md](/d:/WORKSPACE/approval_app/backend-laravel/BACKDATE_LARAVEL_RUN.md)
- [ORACLE_SETUP_NOTES.md](/d:/WORKSPACE/approval_app/backend-laravel/ORACLE_SETUP_NOTES.md)
