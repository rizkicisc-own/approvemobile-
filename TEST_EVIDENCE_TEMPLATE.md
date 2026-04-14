# Test Evidence Template

Dokumen ini dipakai sebagai template bukti test untuk parity check, UAT, dan keputusan cutover.

Tujuan template ini:
- menyeragamkan bukti test antar tester
- memudahkan update `PARITY_VALIDATION_MATRIX.md`
- memudahkan update `PRIORITY1_UAT_RUNBOOK.md`
- memudahkan penilaian `CUTOVER_READINESS.md`

Tanggal dibuat:
- 2026-04-14

## Cara Pakai

Gunakan template ini untuk:
- test parity endpoint per endpoint
- test UAT per modul
- test read
- test write

Aturan praktis:
- satu blok evidence untuk satu skenario test
- jika satu endpoint diuji di banyak PT, buat evidence terpisah per PT
- jika hasil read dan write berbeda, pisahkan evidence-nya
- simpan screenshot, payload, dan response di lokasi yang mudah dirujuk

## Status Yang Dipakai

Status implementasi:
- `IMPLEMENTED`
- `NOT_IMPLEMENTED`

Status hasil:
- `TODO`
- `IN_PROGRESS`
- `PASS`
- `PARTIAL`
- `FAIL`
- `BLOCKED`
- `N/A`

## Template Parity Endpoint

```md
### Endpoint Evidence

- Modul:
- Endpoint Node:
- Endpoint Laravel:
- Method:
- PT:
- Tester:
- Tanggal:
- Implementasi Laravel: IMPLEMENTED / NOT_IMPLEMENTED
- Status Parity: TODO / IN_PROGRESS / PASS / PARTIAL / FAIL / BLOCKED

### Tujuan Test

- Ringkas tujuan pengujian:

### Request

- Header penting:
- Query:
- Payload:

### Hasil Node

- Status code:
- Ringkasan body:
- File evidence:

### Hasil Laravel

- Status code:
- Ringkasan body:
- File evidence:

### Perbandingan

- Shape JSON:
- Field penting:
- Tipe data:
- Sorting/filter/pagination:
- Error handling:

### Mismatch

- Tidak ada / tulis mismatch detail
- Breaking atau non-breaking:

### Keputusan

- Hasil akhir: PASS / PARTIAL / FAIL / BLOCKED
- Catatan:
```

## Template UAT Modul

```md
### UAT Module Evidence

- Modul:
- PT:
- Tester:
- Tanggal:
- Implementasi Laravel: IMPLEMENTED / NOT_IMPLEMENTED
- Status Read: TODO / IN_PROGRESS / PASS / PARTIAL / FAIL / BLOCKED / N/A
- Status Write: TODO / IN_PROGRESS / PASS / PARTIAL / FAIL / BLOCKED / N/A
- Status Modul: TODO / IN_PROGRESS / PASS / PARTIAL / FAIL / BLOCKED

### Area Yang Diuji

- Flutter screen/page:
- Endpoint terkait:

### Skenario Read

- Langkah:
- Hasil:
- Screenshot:

### Skenario Write

- Langkah:
- Data uji:
- Hasil:
- Screenshot:

### Mismatch Terhadap Node

- Tidak ada / tulis detail mismatch

### Dampak Ke Flutter

- Tidak ada / jelaskan

### Rekomendasi

- Lanjut cutover / tetap hybrid / rollback area ini
```

## Template Quick Evidence

Gunakan ini kalau perlu format singkat untuk update cepat:

```md
### Quick Evidence

- Modul:
- Endpoint:
- PT:
- Tester:
- Status:
- Ringkasan:
- Evidence path:
- Tindak lanjut:
```

## Struktur Penyimpanan Yang Disarankan

Contoh struktur folder evidence:

```text
backend-laravel/
  test-evidence/
    2026-04-14/
      NLS/
        auth-login.md
        setup-users-read.md
        approvals-write.md
        screenshots/
```

## Mapping Ke Dokumen Lain

Setelah evidence dibuat:
- update `PARITY_VALIDATION_MATRIX.md` untuk endpoint yang diuji
- update `PRIORITY1_UAT_RUNBOOK.md` untuk modul yang diuji
- update `CUTOVER_READINESS.md` jika status area berubah

## Rule Penting

- jangan tandai `PASS` tanpa evidence yang bisa dilacak
- jangan tandai `READY` di cutover readiness tanpa parity dan UAT yang mendukung
- jika test gagal karena environment, gunakan `BLOCKED`, bukan `FAIL`
- untuk write test, selalu catat data uji yang disentuh
