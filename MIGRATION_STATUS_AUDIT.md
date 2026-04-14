# Migration Status Audit

Audit ini merangkum status migrasi backend Node.js ke Laravel berdasarkan:
- endpoint yang ada di `backend/server.js`
- route aktif Laravel dari `php artisan route:list`
- konfigurasi Flutter untuk pemisahan base URL per area
- dokumen migrasi dan UAT yang sudah ada

Dokumen pendamping:
- `CUTOVER_READINESS.md` untuk keputusan siap cutover atau belum
- `IMPLEMENTATION_COVERAGE_MATRIX.md` untuk status endpoint per endpoint
- `PARITY_VALIDATION_MATRIX.md` untuk hasil parity test nyata
- `PRIORITY1_UAT_RUNBOOK.md` untuk hasil UAT modul prioritas 1

Tanggal audit:
- 2026-04-14

## Ringkasan Eksekutif

Kesimpulan saat ini:
- implementasi endpoint utama di Laravel pada dasarnya sudah lengkap
- backend Node masih belum bisa dipensiunkan
- status migrasi masih `BELUM SELESAI 100%`

Alasan utama:
- parity response Node vs Laravel masih belum ditandai selesai
- UAT prioritas 1 dan lintas PT masih belum diisi hasilnya
- rollback ke Node masih dipertahankan sebagai strategi resmi
- environment Laravel saat ini masih punya blocker live Oracle untuk sebagian skenario

## Status Per Area

| Area | Status Implementasi Laravel | Status Verifikasi | Catatan |
|---|---|---|---|
| System | Sudah ada | Belum tervalidasi penuh | `health`, `pt-configured` sudah ada |
| Auth | Sudah ada | Belum tervalidasi penuh | `auth/login` sudah ada |
| Setup Backdate | Sudah ada | Belum tervalidasi penuh | Route generik Laravel sudah mencakup semua menu backdate |
| Setup Users | Sudah ada | Belum tervalidasi penuh | `GET/POST/PUT` sudah ada |
| Setup Suppliers | Sudah ada | Belum tervalidasi penuh | supplier dan bank CRUD sudah ada |
| Master Banks | Sudah ada | Belum tervalidasi penuh | `GET /api/setup/banks` sudah ada |
| Approvals | Sudah ada | Belum tervalidasi penuh | read/write utama sudah ada |
| TrxDtl Codes | Sudah ada | Belum tervalidasi penuh | search endpoint sudah ada |
| Upload Jurnals | Sudah ada | Belum tervalidasi penuh | `GET/POST` sudah ada |
| Trn Jurnal | Sudah ada | Belum tervalidasi penuh | read/import sudah ada |
| Jurnals | Sudah ada | Belum tervalidasi penuh | list/detail/posting/reverse/posting-all sudah ada |
| Support | Sudah ada | Belum tervalidasi penuh | `coyareas`, `menus`, `tables`, `job-requests` sudah ada |
| Reports | Sudah ada | Belum tervalidasi penuh | deposit, pelunasan, success fee, before-invoice sudah ada |

## Temuan Utama

### 1. Tidak terlihat gap endpoint besar antara Node dan Laravel

Endpoint Node yang dipakai Flutter dan dokumen parity sudah memiliki padanan route di Laravel, termasuk:
- `POST /api/auth/login`
- semua route `setup/backdate`
- `GET/POST/PUT /api/setup/users`
- supplier dan bank supplier CRUD
- approvals read/write
- jurnal read/write
- support endpoints
- report endpoints

Tambahan di Laravel:
- `GET /api/context`

Catatan:
- untuk backdate, Laravel memakai route generik `GET/PUT /api/setup/backdate/{menu}` sehingga secara cakupan sudah mewakili route Node yang sebelumnya ditulis satu per satu

### 2. Yang belum selesai adalah verifikasi dan cutover

Dokumen migrasi masih menyebut pekerjaan berikut sebagai sisa:
- validasi parity response terhadap backend Node untuk seluruh modul
- UAT menyeluruh lintas PT
- cutover final semua `API_*_BASE_URL` ke Laravel
- live smoke test support/report di environment Oracle yang izinnya lengkap

### 3. Tracker parity dan UAT masih kosong

Semua baris di matrix parity masih berstatus `TODO`.

Ini berarti:
- implementasi route ada
- tetapi belum ada bukti formal bahwa behavior Laravel sudah setara Node untuk endpoint tersebut

Runbook UAT prioritas 1 juga masih `TODO` untuk:
- Login
- Setup Backdate
- Setup Users
- Setup Suppliers
- Approvals
- Jurnals

### 4. Node masih resmi dipakai sebagai fallback

Migrasi masih didesain hybrid:
- dokumen rollback masih mengarahkan area tertentu kembali ke Node bila ada mismatch
- dokumen migrasi menyebut Node dipertahankan selama transisi
- Flutter sudah mendukung pemisahan base URL per area supaya cutover bisa bertahap

## Status Sebenarnya Yang Paling Akurat

Kalau mau dijawab singkat:
- `implementasi Laravel`: hampir semua atau kemungkinan sudah semua untuk flow utama
- `migrasi end-to-end`: belum selesai

## Yang Masih Harus Dikerjakan Supaya Bisa Disebut Selesai

### Wajib

- isi hasil parity di `PARITY_VALIDATION_MATRIX.md`
- isi hasil UAT di `PRIORITY1_UAT_RUNBOOK.md`
- jalankan UAT lintas PT
- pastikan semua area Flutter benar-benar diarahkan ke Laravel saat cutover final
- pastikan Node tidak lagi dibutuhkan untuk flow utama

### Sebelum pensiun Node

- bukti `PASS` untuk endpoint prioritas 1
- tidak ada mismatch breaking di Flutter
- support/report lolos live test di host yang tidak terkena `ORA-12546`
- rollback plan tetap siap bila cutover final bermasalah

## Rekomendasi Langkah Berikutnya

Urutan paling aman:
1. verifikasi parity untuk modul prioritas 1 terlebih dulu
2. isi tracker UAT berdasarkan hasil nyata, jangan biarkan tetap `TODO`
3. lanjut ke support/report pada host Oracle yang izinnya lengkap
4. lakukan cutover final per area
5. setelah stabil, baru tandai Node siap dipensiunkan

## Verdict

Verdict audit:
- `Kode Laravel`: sudah sangat lengkap
- `Migrasi operasional`: belum selesai
- `Node legacy`: masih dibutuhkan sebagai fallback sampai parity, UAT, dan cutover final selesai
