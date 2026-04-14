# Run Laravel API Backend

## Start Laravel backend

From `backend-laravel`:

```powershell
powershell -ExecutionPolicy Bypass -File .\start-laravel-server.ps1
```

Script `start-backdate-server.ps1` masih tetap ada untuk kompatibilitas, tapi entry point yang disarankan sekarang adalah `start-laravel-server.ps1`.

## Stop Laravel backend

```powershell
powershell -ExecutionPolicy Bypass -File .\stop-laravel-server.ps1
```

## Opsi 1: migrasi bertahap

Tetap pakai backend Node sebagai default, lalu arahkan modul yang sudah siap ke Laravel:

```powershell
flutter run `
  --dart-define=API_BASE_URL=http://localhost:8080/api `
  --dart-define=API_SYSTEM_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_BACKDATE_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SETUP_USERS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SETUP_SUPPLIERS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SUPPORT_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_APPROVALS_BASE_URL=http://127.0.0.1:8000/api
```

Catatan:
- `API_BASE_URL` tetap ke backend Node lama.
- `API_SYSTEM_BASE_URL` dipakai untuk `pt-configured`.
- `API_SUPPORT_BASE_URL` dipakai untuk `job-requests` termasuk log/output.
- `API_APPROVALS_BASE_URL` sekarang aman dipakai juga karena route kompatibilitas `/approvals/{id}/status` sudah ada di Laravel.

## Opsi 2: full switch ke Laravel

Kalau mau semua domain yang sudah tersedia pindah ke Laravel:

```powershell
flutter run `
  --dart-define=API_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_AUTH_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SYSTEM_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_APPROVALS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_JURNALS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SUPPORT_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_REPORTS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_BACKDATE_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SETUP_USERS_BASE_URL=http://127.0.0.1:8000/api `
  --dart-define=API_SETUP_SUPPLIERS_BASE_URL=http://127.0.0.1:8000/api
```

## Smoke test cepat

Jalankan dari folder `backend-laravel`:

```powershell
php scripts/smoke_support.php menus NLS
php scripts/smoke_reports.php report-deposit NLS 10
php scripts/smoke_auth.php NLS <USERNAME> <PASSWORD>
php scripts/smoke_approvals.php list NLS 10
php scripts/smoke_jurnals.php jurnals NLS 10
```

## Domain Laravel yang sudah tersedia

- `auth`: `/auth/login`
- `system`: `/health`, `/pt-configured`, `/context`
- `support`: `/coyareas`, `/menus`, `/tables`, `/job-requests`
- `approvals`: `/approvals`, detail, permissions, approve/reject, invoice action, update status, update invoice date
- `jurnals`: upload, `trn-jurnal`, `jurnals`, detail, posting, reverse, posting all
- `reports`: `report-deposit`, `report-pelunasan`, `report-success-fee`, `before-invoice`
- `setup`: users, suppliers, banks, backdate
