# Cutover Readiness

Dokumen ini merangkum kesiapan cutover dari backend Node.js ke Laravel dalam format singkat untuk pengambilan keputusan.

Tanggal evaluasi:
- 2026-04-14

Dokumen pendukung:
- `MIGRATION_STATUS_AUDIT.md`
- `IMPLEMENTATION_COVERAGE_MATRIX.md`
- `PARITY_VALIDATION_MATRIX.md`
- `PRIORITY1_UAT_RUNBOOK.md`
- `TEST_EVIDENCE_TEMPLATE.md`
- `MIGRATION_EXECUTION_CHECKLIST.md`

## Verdict Singkat

Status keseluruhan saat ini:
- `BELUM SIAP CUTOVER PENUH`

Alasan utama:
- endpoint utama Laravel sudah ada, tetapi parity belum dibuktikan penuh
- UAT prioritas 1 belum diisi hasil nyatanya
- UAT lintas PT belum ditutup
- Node masih dibutuhkan sebagai fallback resmi
- sebagian live validation masih berisiko `BLOCKED` karena isu Oracle runtime di host ini

## Aturan Status

Status yang dipakai:
- `READY`: area sudah lolos parity dan UAT, aman diarahkan penuh ke Laravel
- `HYBRID`: area sudah ada di Laravel tetapi masih perlu fallback ke Node
- `BLOCKED`: area belum bisa diputuskan karena blocker environment, data uji, atau dependency
- `NOT_STARTED`: area belum cukup evidence untuk dinilai

## Status Per Area

| Area | Implementasi Laravel | Parity | UAT | Readiness | Catatan |
|---|---|---|---|---|---|
| System | Lengkap | Belum final | Belum final | `HYBRID` | Endpoint ada, parity belum ditutup |
| Auth | Lengkap | `TODO` | `TODO` | `HYBRID` | Login prioritas 1, belum ada evidence final |
| Setup Backdate | Lengkap | `TODO` | `TODO` | `HYBRID` | Ada write action yang sensitif |
| Setup Users | Lengkap | `TODO` | `TODO` | `HYBRID` | Perlu data uji aman |
| Setup Suppliers | Lengkap | `TODO` | `TODO` | `HYBRID` | Supplier dan bank CRUD perlu evidence |
| Approvals | Lengkap | `TODO` | `TODO` | `HYBRID` | Flow sensitif, belum aman cutover penuh |
| Jurnals | Lengkap | `TODO` | `TODO` | `HYBRID` | Posting/reverse belum tervalidasi |
| Support | Lengkap | `TODO` | Belum final | `HYBRID` | Perlu parity dan smoke test nyata |
| Reports | Lengkap | `TODO` | Belum final | `BLOCKED` | Di host ini berpotensi kena `ORA-12546` |

## Ringkasan Keputusan Saat Ini

Keputusan yang aman per 2026-04-14:
- jangan lakukan cutover penuh semua area ke Laravel
- pertahankan strategi hybrid per area
- gunakan Node sebagai fallback sampai evidence parity dan UAT lengkap

Keputusan yang belum aman:
- mematikan backend Node
- mengarahkan semua `API_*_BASE_URL` ke Laravel tanpa rollback path
- menandai migrasi selesai

## Syarat Minimum Agar Status Menjadi READY

Satu area hanya boleh berubah ke `READY` jika:
- endpoint area tersebut berstatus `IMPLEMENTED`
- parity endpoint utamanya minimal `PASS`
- UAT Flutter area tersebut `PASS`
- tidak ada mismatch breaking untuk parsing Flutter
- rollback plan area tersebut tetap tersedia

Tambahan untuk area sensitif:
- `approvals` dan `jurnals`: wajib evidence write yang aman
- `reports` dan sebagian `support`: wajib lolos di host Oracle yang tidak terkena `ORA-12546`
- lintas PT: area tidak boleh `READY` global kalau baru lolos di satu PT yang tidak representatif

## Prioritas Perubahan Status

Urutan paling realistis:
1. `Auth`
2. `Setup Backdate`
3. `Setup Users`
4. `Setup Suppliers`
5. `Approvals`
6. `Jurnals`
7. `Support`
8. `Reports`

Alasan:
- mengikuti urutan prioritas UAT yang sudah ada
- mulai dari flow dasar
- tunda area paling sensitif atau yang masih mungkin `BLOCKED`

## Tracker Readiness

| Area | Current | Next Action | Owner | Target Date | Evidence Needed |
|---|---|---|---|---|---|
| Auth | `HYBRID` | parity login + UAT login |  |  | response Node/Laravel + screenshot |
| Setup Backdate | `HYBRID` | read/write UAT |  |  | toggle evidence + hasil balik ke kondisi awal |
| Setup Users | `HYBRID` | create/update UAT |  |  | payload + response + screenshot |
| Setup Suppliers | `HYBRID` | supplier dan bank CRUD UAT |  |  | payload + response + screenshot |
| Approvals | `HYBRID` | detail/date/action UAT |  |  | invoice uji + before/after status |
| Jurnals | `HYBRID` | posting/reverse UAT |  |  | jurnal uji + before/after status |
| Support | `HYBRID` | smoke test dan parity |  |  | response compare + log |
| Reports | `BLOCKED` | validasi di host Oracle yang sesuai |  |  | smoke test live + response compare |

## Exit Criteria Cutover Penuh

Cutover penuh hanya layak jika:
- semua area utama minimal `READY`
- reports/support yang dipakai user juga tidak `BLOCKED`
- UAT lintas PT selesai
- semua `API_*_BASE_URL` sudah bisa diarahkan ke Laravel
- tim sepakat rollback cukup matang
- Node tidak lagi dibutuhkan untuk flow utama

## Pesan Manajemen

Kalau ditanya singkat:
- "Laravel-nya sudah jadi?" jawabannya: `hampir semua sudah jadi`
- "sudah siap ganti penuh dari Node?" jawabannya: `belum`
