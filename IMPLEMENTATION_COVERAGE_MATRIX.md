# Implementation Coverage Matrix

Dokumen ini memisahkan tiga hal yang sebelumnya tercampur:
- endpoint Laravel sudah ada atau belum
- endpoint sudah diverifikasi parity atau belum
- endpoint sudah aman untuk cutover atau belum

Tanggal audit:
- 2026-04-14

Status yang dipakai:
- `IMPLEMENTED`: route Laravel sudah ada
- `NOT_IMPLEMENTED`: route Laravel belum ada
- `UNVERIFIED`: route ada, tapi parity/UAT belum dinyatakan lolos
- `READY_FOR_CUTOVER`: sudah lolos parity dan UAT, aman diarahkan ke Laravel
- `HYBRID`: Flutter masih boleh fallback ke Node untuk area ini
- `BLOCKED`: ada blocker environment atau dependency

## Ringkasan

Kesimpulan matrix ini:
- semua endpoint yang tercatat di `PARITY_VALIDATION_MATRIX.md` sudah memiliki route Laravel
- belum ada endpoint yang aman ditandai `READY_FOR_CUTOVER` berdasarkan dokumen saat ini
- hampir semua endpoint saat ini berstatus praktis `IMPLEMENTED + UNVERIFIED + HYBRID`

## Matrix Endpoint

| Modul | Method | Endpoint | Laravel Route | Status Implementasi | Status Verifikasi | Status Cutover | Catatan |
|---|---|---|---|---|---|---|---|
| System | `GET` | `/api/health` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Route aktif di Laravel |
| System | `GET` | `/api/pt-configured` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Route aktif di Laravel |
| Auth | `POST` | `/api/auth/login` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 UAT |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-input-tagihan` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup `GET /api/setup/backdate/{menu}` |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-input-tagihan` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-proses-biaya-cabang` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup route generik |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-proses-biaya-cabang` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-input-asset-dan-prepaid` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup route generik |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-input-asset-dan-prepaid` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-pembayaran-asset-dan-prepaid` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup route generik |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-pembayaran-asset-dan-prepaid` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-pembayaran-invoice` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup route generik |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-pembayaran-invoice` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Backdate | `GET` | `/api/setup/backdate/menu-penerimaan-uang-new` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Dicakup route generik |
| Setup Backdate | `PUT` | `/api/setup/backdate/menu-penerimaan-uang-new` | Ada via route generik | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action, uji hati-hati |
| Setup Users | `GET` | `/api/setup/users` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 UAT |
| Setup Users | `POST` | `/api/setup/users` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Setup Users | `PUT` | `/api/setup/users/{userId}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Setup Suppliers | `GET` | `/api/setup/suppliers` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 UAT |
| Setup Suppliers | `POST` | `/api/setup/suppliers` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Setup Suppliers | `PUT` | `/api/setup/suppliers/{suplCustId}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Supplier Bank | `GET` | `/api/setup/suppliers/{custId}/banks` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Bagian dari setup supplier |
| Supplier Bank | `POST` | `/api/setup/suppliers/{custId}/banks` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Supplier Bank | `PUT` | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Supplier Bank | `DELETE` | `/api/setup/suppliers/{custId}/banks/{bankAcctNo}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Master Bank | `GET` | `/api/setup/banks` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Read support untuk setup supplier |
| Approval | `GET` | `/api/approvals` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 UAT |
| Approval | `GET` | `/api/approvals/action-permissions` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Perlu cek permission flags |
| Approval | `GET` | `/api/approvals/{id}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Detail header |
| Approval Detail | `GET` | `/api/approvals/{invoiceNo}/details` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Detail line invoice |
| Approval Detail | `PUT` | `/api/approvals/{invNumber}/details/{invDtlNo}` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Date | `PUT` | `/api/approvals/{invNo}/invoice-date` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Action | `POST` | `/api/approvals/{id}/approve` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Action | `POST` | `/api/approvals/{id}/reject` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Action | `POST` | `/api/approvals/{invNumber}/invoice-approve` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Action | `POST` | `/api/approvals/{invNumber}/invoice-release` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Approval Action | `POST` | `/api/approvals/{invNumber}/invoice-cancel` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| TrxDtl Codes | `GET` | `/api/trxdtl-codes` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Upload Jurnals | `GET` | `/api/upload-jurnals` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 area jurnal |
| Upload Jurnals | `POST` | `/api/upload-jurnals` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action |
| Trn Jurnal | `GET` | `/api/trn-jurnal` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 area jurnal |
| Trn Jurnal | `POST` | `/api/trn-jurnal/process-import` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Jurnal | `GET` | `/api/jurnals` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 1 |
| Jurnal Detail | `GET` | `/api/jurnals/{jhdrNo}/details` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Detail jurnal |
| Jurnal Action | `POST` | `/api/jurnals/{jhdrNo}/posting` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Jurnal Action | `POST` | `/api/jurnals/{jhdrNo}/reverse` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Write action sensitif |
| Jurnal Action | `POST` | `/api/jurnals/posting-all` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Batch write sensitif |
| Support | `GET` | `/api/coyareas` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Support | `GET` | `/api/menus` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Support | `GET` | `/api/tables` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Support | `GET` | `/api/job-requests` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Support | `GET` | `/api/job-requests/{jobName}/output` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Support | `GET` | `/api/job-requests/{jobName}/log` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 2 |
| Report | `GET` | `/api/report-deposit` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 3 |
| Report | `GET` | `/api/report-pelunasan` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 3 |
| Report | `GET` | `/api/report-success-fee` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 3 |
| Report | `GET` | `/api/before-invoice` | Ada | `IMPLEMENTED` | `UNVERIFIED` | `HYBRID` | Prioritas 3 |

## Evidence Yang Dipakai

Sumber utama audit ini:
- route Laravel di `routes/api.php`
- hasil `php artisan route:list`
- endpoint Node di `backend/server.js`
- status parity di `PARITY_VALIDATION_MATRIX.md`
- status UAT di `PRIORITY1_UAT_RUNBOOK.md`

## Blocker Yang Masih Berlaku

Blocker utama saat ini:
- parity matrix belum diisi hasil nyata
- runbook UAT prioritas 1 belum diisi hasil nyata
- UAT lintas PT belum ditutup
- live Oracle untuk sebagian skenario masih terhambat `ORA-12546: TNS:permission denied` di environment ini

Status blocker:
- support/report: `BLOCKED` untuk live validation pada host saat ini
- write endpoint sensitif: `UNVERIFIED` sampai ada data uji dan evidence UAT

## Arti Praktis Untuk Tim

Kalau pertanyaannya:
- "sudah dibuat belum di Laravel?" jawabannya: hampir pasti `sudah`
- "sudah aman dipakai penuh dan Node bisa dimatikan?" jawabannya: `belum`

## Langkah Update Status Berikutnya

Setelah ada hasil test nyata, ubah status dengan aturan ini:
- jika route ada dan test belum jalan: tetap `IMPLEMENTED + UNVERIFIED + HYBRID`
- jika parity dan UAT lolos: ubah menjadi `READY_FOR_CUTOVER`
- jika gagal karena mismatch: tetap `HYBRID` dan beri catatan mismatch
- jika gagal karena environment: tandai `BLOCKED`
