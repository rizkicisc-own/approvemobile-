# Priority 1 UAT Runbook

Dokumen ini fokus pada eksekusi UAT untuk flow yang paling kritikal setelah migrasi Node ke Laravel.

Prioritas 1 mencakup:
- `auth/login`
- `setup/backdate`
- `setup/users`
- `setup/suppliers`
- `approvals`
- `jurnals`

Dokumen ini dipakai bersama:
- `MIGRATION_EXECUTION_CHECKLIST.md`
- `PARITY_VALIDATION_MATRIX.md`
- `IMPLEMENTATION_COVERAGE_MATRIX.md`
- `TEST_EVIDENCE_TEMPLATE.md`

## 1. Tujuan

Tujuan runbook ini:
- memberi urutan test yang aman
- meminimalkan test write ke data produksi
- memastikan flow Flutter dan API Laravel konsisten
- mempermudah rollback jika ada modul yang belum stabil

## 2. Persiapan Sebelum UAT

Checklist:
- Laravel server hidup dan route terbaca
- backend Node lama tetap hidup sebagai pembanding
- PT yang akan diuji sudah ditentukan
- akun uji valid sudah tersedia
- daftar dokumen uji aman untuk approval/jurnal sudah tersedia
- tester tahu area mana yang sudah diarahkan ke Laravel
- tester tahu bahwa endpoint Laravel untuk prioritas 1 sudah `IMPLEMENTED`, tetapi parity masih perlu dibuktikan

Command dasar:

```powershell
cd d:\WORKSPACE\approval_app\backend-laravel
php artisan serve --host=127.0.0.1 --port=8000
```

```powershell
flutter run ^
  --dart-define=API_BASE_URL=http://localhost:8080/api ^
  --dart-define=API_AUTH_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_BACKDATE_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_SETUP_USERS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_SETUP_SUPPLIERS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_APPROVALS_BASE_URL=http://127.0.0.1:8000/api ^
  --dart-define=API_JURNALS_BASE_URL=http://127.0.0.1:8000/api
```

## 3. Urutan Eksekusi Yang Disarankan

1. Login
2. Setup Backdate read
3. Setup User read
4. Setup Supplier read
5. Approval read
6. Jurnal read
7. Setup Backdate write
8. Setup User write
9. Setup Supplier write
10. Approval write
11. Jurnal write

Alasan urutan ini:
- mulai dari flow paling dasar
- validasi read lebih dulu
- write dikerjakan setelah data tampil benar
- modul paling sensitif dikerjakan belakangan

## 4. Skenario UAT Per Modul

### A. Login

Target:
- user bisa login ke PT yang diuji
- error invalid credential tetap sesuai

Test minimum:
- login dengan kredensial valid
- login dengan password salah
- login dengan PT salah jika relevan

Evidence:
- screenshot halaman sebelum dan sesudah login
- response login Node dan Laravel jika dibandingkan langsung

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

### B. Setup Backdate

Target:
- semua menu tampil
- status awal sesuai `APPL_MST_PARAM`
- toggle `ENABLE/DISABLE` bekerja untuk semua mapping

Test minimum:
- buka halaman setup backdate
- cek 6 menu tampil
- ubah 1 menu dari `N` ke `Y`
- kembalikan lagi ke kondisi awal

Evidence:
- screenshot sebelum dan sesudah toggle
- hasil query validasi DB jika diizinkan

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

### C. Setup Users

Target:
- list user tampil
- tambah user uji berhasil
- edit user uji berhasil

Test minimum:
- buka list user
- cari user tertentu
- tambah 1 user uji
- edit user uji

Evidence:
- screenshot list
- payload create/update
- response Node dan Laravel

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

### D. Setup Suppliers

Target:
- list supplier tampil
- detail bank supplier tampil
- create/update supplier dan bank supplier berjalan

Test minimum:
- buka list supplier
- buka bank supplier untuk 1 `custId`
- tambah supplier uji
- edit supplier uji
- tambah dan edit bank supplier uji

Evidence:
- screenshot list supplier
- screenshot bank supplier
- payload create/update/delete

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

### E. Approvals

Target:
- list approval tampil
- detail approval tampil
- edit detail dan invoice date berjalan
- approve/reject/release/cancel pada dokumen uji sesuai hasil Node

Test minimum:
- buka list approval
- buka detail invoice
- ubah satu detail aman
- ubah invoice date
- jalankan satu action pada dokumen uji

Evidence:
- nomor invoice uji
- status sebelum dan sesudah
- screenshot detail approval

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

### F. Jurnals

Target:
- list upload jurnal dan jurnal tampil
- detail jurnal tampil
- posting/reverse berjalan pada jurnal uji

Test minimum:
- buka upload jurnal
- buka list jurnal
- buka detail 1 jurnal
- posting atau reverse 1 jurnal uji

Evidence:
- nomor jurnal uji
- status sebelum dan sesudah
- screenshot halaman jurnal

Status implementasi:
- `IMPLEMENTED`

Status:
- `TODO`

## 5. Tracker Eksekusi

| No | Modul | Implementasi Laravel | Read | Write | PT | Tester | Tanggal | Status Read | Status Write | Status Modul | Catatan |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Login | `IMPLEMENTED` | Ya | Tidak |  |  |  | `TODO` | `N/A` | `TODO` | |
| 2 | Setup Backdate | `IMPLEMENTED` | Ya | Ya |  |  |  | `TODO` | `TODO` | `TODO` | |
| 3 | Setup Users | `IMPLEMENTED` | Ya | Ya |  |  |  | `TODO` | `TODO` | `TODO` | |
| 4 | Setup Suppliers | `IMPLEMENTED` | Ya | Ya |  |  |  | `TODO` | `TODO` | `TODO` | |
| 5 | Approvals | `IMPLEMENTED` | Ya | Ya |  |  |  | `TODO` | `TODO` | `TODO` | |
| 6 | Jurnals | `IMPLEMENTED` | Ya | Ya |  |  |  | `TODO` | `TODO` | `TODO` | |

Panduan isi tracker:
- `Status Read` diisi berdasarkan skenario read untuk modul tersebut
- `Status Write` diisi berdasarkan skenario write untuk modul tersebut
- `Status Modul` adalah rangkuman akhir modul

Aturan ringkas `Status Modul`:
- `PASS` jika read dan write lolos, atau untuk modul tanpa write jika read lolos
- `PARTIAL` jika hanya read yang lolos atau ada mismatch minor
- `FAIL` jika ada mismatch breaking
- `BLOCKED` jika tidak bisa diuji karena environment, akun, data uji, atau dependency

## 6. Rule Status

Gunakan status berikut:
- `TODO`: belum diuji
- `IN_PROGRESS`: sedang diuji
- `PASS`: lolos dan tidak ada mismatch penting
- `PARTIAL`: jalan tapi ada mismatch minor
- `FAIL`: gagal atau ada mismatch yang mengganggu Flutter
- `BLOCKED`: belum bisa diuji karena dependency/environment
- `N/A`: tidak relevan untuk kolom tertentu, misalnya write pada modul login

## 7. Saat Menemukan Mismatch

Jika ada mismatch:
- catat endpoint
- catat PT
- catat payload atau query
- simpan response Node
- simpan response Laravel
- tandai apakah mismatch itu breaking atau non-breaking
- jika breaking, rollback area tersebut ke Node lebih dulu
- sinkronkan hasil mismatch itu ke `PARITY_VALIDATION_MATRIX.md`

## 8. Rollback Cepat Per Area

Jika ada modul yang bermasalah saat UAT Flutter:
- `auth`: arahkan `API_AUTH_BASE_URL` kembali ke Node
- `setup backdate`: arahkan `API_BACKDATE_BASE_URL` kembali ke Node
- `setup users`: arahkan `API_SETUP_USERS_BASE_URL` kembali ke Node
- `setup suppliers`: arahkan `API_SETUP_SUPPLIERS_BASE_URL` kembali ke Node
- `approvals`: arahkan `API_APPROVALS_BASE_URL` kembali ke Node
- `jurnals`: arahkan `API_JURNALS_BASE_URL` kembali ke Node

## 9. Catatan Environment

- Jika Laravel di host ini masih terkena `ORA-12546: TNS:permission denied`, lakukan UAT live di host yang punya akses Oracle penuh.
- Untuk write action, selalu siapkan daftar data uji yang boleh disentuh terlebih dahulu.
- Jangan ubah status modul menjadi `PASS` hanya karena route Laravel sudah ada; status `PASS` harus berdasarkan evidence UAT nyata.
