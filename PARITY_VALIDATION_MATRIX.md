# Parity Validation Matrix: Node.js vs Laravel

Dokumen ini dipakai saat UAT dan parity check untuk memastikan backend Laravel benar-benar setara dengan backend Node lama.

Dokumen pendamping:
- `TEST_EVIDENCE_TEMPLATE.md` untuk format bukti test

Tujuan dokumen ini:
- membandingkan endpoint Node dan Laravel per modul
- menandai apakah endpoint Laravel sudah terimplementasi
- memberi panduan input minimum untuk test
- memberi checklist field/behavior yang harus sama
- mencatat bukti test dan hasil akhirnya

## 1. Aturan Validasi

Saat membandingkan Node vs Laravel, cek hal berikut:
- status code HTTP
- shape JSON response
- nama field
- tipe data utama
- field nullable atau empty string
- format tanggal
- urutan data bila endpoint sensitif sorting
- pagination, limit, filter, dan query param
- pesan error untuk input invalid

Tolerance yang masih bisa diterima:
- urutan key JSON berbeda
- tambahan field non-breaking yang tidak mengganggu Flutter

Yang tidak boleh berbeda:
- field penting hilang
- tipe data berubah sehingga memecahkan parsing Flutter
- status code berubah tanpa alasan
- filtering, sorting, atau side effect write berubah

## 2. Cara Eksekusi Test

Untuk setiap endpoint:
1. Hit endpoint Node dengan request yang sama.
2. Hit endpoint Laravel dengan request yang sama.
3. Simpan request, response body, status code, dan PT.
4. Bandingkan hasilnya.
5. Catat status: `PASS`, `PARTIAL`, atau `FAIL`.
6. Jika `PARTIAL` atau `FAIL`, tulis mismatch yang ditemukan.

Evidence minimum yang disimpan:
- tanggal test
- nama tester
- PT
- payload/query param
- response Node
- response Laravel
- screenshot UI jika diuji lewat Flutter

## 3. Status Yang Dipakai

Status implementasi:
- `IMPLEMENTED`: route Laravel sudah ada dan siap diuji
- `NOT_IMPLEMENTED`: route Laravel belum ada

Status parity:
- `TODO`: belum diuji
- `IN_PROGRESS`: sedang diuji
- `PASS`: parity lolos
- `PARTIAL`: ada mismatch minor non-breaking
- `FAIL`: ada mismatch breaking atau behavior tidak setara
- `BLOCKED`: belum bisa diuji karena environment, data uji, atau dependency lain

## 4. Matrix Per Modul

| Modul | Endpoint Node | Endpoint Laravel | Method | Implementasi Laravel | Input Minimum | Yang Harus Dicek | Status Parity | Catatan |
|---|---|---|---|---|---|---|---|---|
| System | `/api/health` | `/api/health` | `GET` | `IMPLEMENTED` | tanpa payload | status code, body sederhana | `TODO` | |
| System | `/api/pt-configured` | `/api/pt-configured` | `GET` | `IMPLEMENTED` | header `X-PT` | status PT, alias PT | `TODO` | |
| Auth | `/api/auth/login` | `/api/auth/login` | `POST` | `IMPLEMENTED` | user valid, password valid, PT valid | status code, success body, field user/session, error invalid login | `TODO` | Perlu akun uji aman |
| Setup Backdate | `/api/setup/backdate/menu-input-tagihan` | `/api/setup/backdate/menu-input-tagihan` | `GET` | `IMPLEMENTED` | PT valid | field menu, enabled/value, mapping `Y/N` | `TODO` | Dicakup route generik Laravel |
| Setup Backdate | `/api/setup/backdate/menu-input-tagihan` | `/api/setup/backdate/menu-input-tagihan` | `PUT` | `IMPLEMENTED` | toggle `ENABLE` lalu `DISABLE` | side effect `APPL_MST_PARAM`, response sukses/error | `TODO` | Test hati-hati |
| Setup Backdate | `/api/setup/backdate/menu-proses-biaya-cabang` | `/api/setup/backdate/menu-proses-biaya-cabang` | `GET/PUT` | `IMPLEMENTED` | PT valid | mapping `BCKMM_PCV` | `TODO` | Dicakup route generik Laravel |
| Setup Backdate | `/api/setup/backdate/menu-input-asset-dan-prepaid` | `/api/setup/backdate/menu-input-asset-dan-prepaid` | `GET/PUT` | `IMPLEMENTED` | PT valid | mapping `BCKMM_PRE` | `TODO` | Dicakup route generik Laravel |
| Setup Backdate | `/api/setup/backdate/menu-pembayaran-asset-dan-prepaid` | `/api/setup/backdate/menu-pembayaran-asset-dan-prepaid` | `GET/PUT` | `IMPLEMENTED` | PT valid | mapping `BCKMM_PVA` | `TODO` | Dicakup route generik Laravel |
| Setup Backdate | `/api/setup/backdate/menu-pembayaran-invoice` | `/api/setup/backdate/menu-pembayaran-invoice` | `GET/PUT` | `IMPLEMENTED` | PT valid | mapping `BCKMM_PVI` | `TODO` | Dicakup route generik Laravel |
| Setup Backdate | `/api/setup/backdate/menu-penerimaan-uang-new` | `/api/setup/backdate/menu-penerimaan-uang-new` | `GET/PUT` | `IMPLEMENTED` | PT valid | mapping `BCKMM_RV` | `TODO` | Dicakup route generik Laravel |
| Setup User | `/api/setup/users` | `/api/setup/users` | `GET` | `IMPLEMENTED` | PT valid | jumlah row, field user utama, sort default | `TODO` | |
| Setup User | `/api/setup/users` | `/api/setup/users` | `POST` | `IMPLEMENTED` | data user baru aman uji | validasi required, insert sukses, response body | `TODO` | Gunakan data uji |
| Setup User | `/api/setup/users/{userId}` | `/api/setup/users/{userId}` | `PUT` | `IMPLEMENTED` | update user uji | validasi, update sukses, field berubah | `TODO` | Gunakan data uji |
| Setup Supplier | `/api/setup/suppliers` | `/api/setup/suppliers` | `GET` | `IMPLEMENTED` | PT valid, q opsional | filter, field supplier, sorting | `TODO` | |
| Setup Supplier | `/api/setup/suppliers` | `/api/setup/suppliers` | `POST` | `IMPLEMENTED` | supplier uji baru | validasi, insert, response | `TODO` | Gunakan data uji |
| Setup Supplier | `/api/setup/suppliers/{suplCustId}` | `/api/setup/suppliers/{suplCustId}` | `PUT` | `IMPLEMENTED` | supplier uji | validasi, update, response | `TODO` | |
| Supplier Bank | `/api/setup/suppliers/{custId}/banks` | `/api/setup/suppliers/{custId}/banks` | `GET` | `IMPLEMENTED` | `custId` valid | list rekening bank, field utama | `TODO` | |
| Supplier Bank | `/api/setup/suppliers/{custId}/banks` | `/api/setup/suppliers/{custId}/banks` | `POST` | `IMPLEMENTED` | rekening bank uji | validasi, insert, response | `TODO` | |
| Supplier Bank | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | `PUT` | `IMPLEMENTED` | rekening bank uji | update sukses, response | `TODO` | |
| Supplier Bank | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | `DELETE` | `IMPLEMENTED` | rekening bank uji | delete sukses, idempotency/error | `TODO` | |
| Master Bank | `/api/setup/banks` | `/api/setup/banks` | `GET` | `IMPLEMENTED` | PT valid | daftar bank, sort, field kode/nama | `TODO` | |
| Approval | `/api/approvals` | `/api/approvals` | `GET` | `IMPLEMENTED` | filter default, PT valid | jumlah row, field invoice/header, limit/filter | `TODO` | |
| Approval | `/api/approvals/action-permissions` | `/api/approvals/action-permissions` | `GET` | `IMPLEMENTED` | invoice valid | permission flags | `TODO` | |
| Approval | `/api/approvals/{id}` | `/api/approvals/{id}` | `GET` | `IMPLEMENTED` | id valid | body detail header | `TODO` | |
| Approval Detail | `/api/approvals/{invoiceNo}/details` | `/api/approvals/{invoiceNo}/details` | `GET` | `IMPLEMENTED` | invoice valid | list detail, totals, kode akun | `TODO` | |
| Approval Detail | `/api/approvals/{invNumber}/details/{invDtlNo}` | `/api/approvals/{invNumber}/details/{invDtlNo}` | `PUT` | `IMPLEMENTED` | data edit aman | validasi, update sukses, side effect detail | `TODO` | |
| Approval Date | `/api/approvals/{invNo}/invoice-date` | `/api/approvals/{invNo}/invoice-date` | `PUT` | `IMPLEMENTED` | tanggal valid | format date, update sukses | `TODO` | |
| Approval Action | `/api/approvals/{id}/approve` | `/api/approvals/{id}/approve` | `POST` | `IMPLEMENTED` | request uji | side effect status, response | `TODO` | |
| Approval Action | `/api/approvals/{id}/reject` | `/api/approvals/{id}/reject` | `POST` | `IMPLEMENTED` | request uji | side effect status, response | `TODO` | |
| Approval Action | `/api/approvals/{invNumber}/invoice-approve` | `/api/approvals/{invNumber}/invoice-approve` | `POST` | `IMPLEMENTED` | invoice uji | side effect invoice | `TODO` | |
| Approval Action | `/api/approvals/{invNumber}/invoice-release` | `/api/approvals/{invNumber}/invoice-release` | `POST` | `IMPLEMENTED` | invoice uji | side effect invoice | `TODO` | |
| Approval Action | `/api/approvals/{invNumber}/invoice-cancel` | `/api/approvals/{invNumber}/invoice-cancel` | `POST` | `IMPLEMENTED` | invoice uji | side effect invoice | `TODO` | |
| TrxDtl Codes | `/api/trxdtl-codes` | `/api/trxdtl-codes` | `GET` | `IMPLEMENTED` | q valid | search result, limit, field code/desc | `TODO` | |
| Upload Jurnal | `/api/upload-jurnals` | `/api/upload-jurnals` | `GET` | `IMPLEMENTED` | PT valid | list upload, filter, sort | `TODO` | |
| Upload Jurnal | `/api/upload-jurnals` | `/api/upload-jurnals` | `POST` | `IMPLEMENTED` | metadata/file uji | validasi, response sukses, side effect | `TODO` | |
| Trn Jurnal | `/api/trn-jurnal` | `/api/trn-jurnal` | `GET` | `IMPLEMENTED` | PT valid | list import result | `TODO` | |
| Trn Jurnal | `/api/trn-jurnal/process-import` | `/api/trn-jurnal/process-import` | `POST` | `IMPLEMENTED` | batch uji | response sukses/gagal, side effect | `TODO` | |
| Jurnal | `/api/jurnals` | `/api/jurnals` | `GET` | `IMPLEMENTED` | PT valid | list jurnal, filter, sorting | `TODO` | |
| Jurnal Detail | `/api/jurnals/{jhdrNo}/details` | `/api/jurnals/{jhdrNo}/details` | `GET` | `IMPLEMENTED` | `jhdrNo` valid | detail lines, totals | `TODO` | |
| Jurnal Action | `/api/jurnals/{jhdrNo}/posting` | `/api/jurnals/{jhdrNo}/posting` | `POST` | `IMPLEMENTED` | jurnal uji | side effect status posting | `TODO` | |
| Jurnal Action | `/api/jurnals/{jhdrNo}/reverse` | `/api/jurnals/{jhdrNo}/reverse` | `POST` | `IMPLEMENTED` | jurnal uji | side effect reverse | `TODO` | |
| Jurnal Action | `/api/jurnals/posting-all` | `/api/jurnals/posting-all` | `POST` | `IMPLEMENTED` | batch aman | response, side effect mass posting | `TODO` | |
| Support | `/api/coyareas` | `/api/coyareas` | `GET` | `IMPLEMENTED` | `userId`, PT valid | row result, field area | `TODO` | |
| Support | `/api/menus` | `/api/menus` | `GET` | `IMPLEMENTED` | PT valid | list menu, sort | `TODO` | |
| Support | `/api/tables` | `/api/tables` | `GET` | `IMPLEMENTED` | PT valid | list table/schema | `TODO` | |
| Support | `/api/job-requests` | `/api/job-requests` | `GET` | `IMPLEMENTED` | limit valid | row result, newest-first | `TODO` | |
| Support | `/api/job-requests/{jobName}/output` | `/api/job-requests/{jobName}/output` | `GET` | `IMPLEMENTED` | job valid | output/log text, status code | `TODO` | |
| Support | `/api/job-requests/{jobName}/log` | `/api/job-requests/{jobName}/log` | `GET` | `IMPLEMENTED` | job valid | output/log text, status code | `TODO` | |
| Report | `/api/report-deposit` | `/api/report-deposit` | `GET` | `IMPLEMENTED` | limit valid | row result, numeric/date formatting | `TODO` | Bisa jadi `BLOCKED` di host ini karena Oracle runtime |
| Report | `/api/report-pelunasan` | `/api/report-pelunasan` | `GET` | `IMPLEMENTED` | limit valid, `noVa` opsional | filter dan shape row | `TODO` | Bisa jadi `BLOCKED` di host ini karena Oracle runtime |
| Report | `/api/report-success-fee` | `/api/report-success-fee` | `GET` | `IMPLEMENTED` | limit valid, `q` opsional | filter dan shape row | `TODO` | Bisa jadi `BLOCKED` di host ini karena Oracle runtime |
| Report | `/api/before-invoice` | `/api/before-invoice` | `GET` | `IMPLEMENTED` | limit valid, `q` opsional | filter dan shape row | `TODO` | Bisa jadi `BLOCKED` di host ini karena Oracle runtime |

## 5. Prioritas Testing

Prioritas 1:
- `auth/login`
- semua `setup/backdate`
- `setup/users`
- `setup/suppliers`
- `approvals`
- `jurnals`

Prioritas 2:
- `trxdtl-codes`
- `coyareas`
- `menus`
- `tables`
- `job-requests`

Prioritas 3:
- `report-deposit`
- `report-pelunasan`
- `report-success-fee`
- `before-invoice`

## 6. Template Hasil Test

Gunakan format ini untuk tiap endpoint yang diuji:

```md
### Endpoint
- Modul:
- Method:
- Node:
- Laravel:
- PT:
- Tester:
- Tanggal:

### Request
- Query/Payload:

### Hasil
- Implementasi Laravel: IMPLEMENTED / NOT_IMPLEMENTED
- Status Node:
- Status Laravel:
- Hasil parity: TODO / IN_PROGRESS / PASS / PARTIAL / FAIL / BLOCKED

### Mismatch
- Tidak ada / tulis detail mismatch

### Evidence
- path file response / screenshot / catatan log
```

## 7. Catatan Praktis

- Untuk endpoint write, selalu pakai data uji yang sudah disepakati aman.
- Untuk endpoint yang menyentuh approval/jurnal produksi, siapkan daftar nomor dokumen uji sebelum test.
- Jika environment Laravel terkena `ORA-12546: TNS:permission denied`, parity test live harus dipindahkan ke host yang punya izin Oracle penuh.
- Sampai ada bukti test nyata, jangan ubah status parity dari `TODO` hanya karena route Laravel sudah ada.
