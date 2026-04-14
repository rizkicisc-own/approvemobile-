# Oracle Setup Notes for Laravel Backend

## Kondisi Saat Ini

Command `php -m` menunjukkan:
- `PDO`
- `pdo_mysql`
- `pdo_sqlite`

Extension Oracle belum tersedia:
- `oci8`
- `pdo_oci`

## Yang Perlu Dipasang

Untuk Laravel berbasis Oracle, minimal salah satu harus tersedia:
- `oci8`
- `pdo_oci`

Rekomendasi praktik umum:
- aktifkan `oci8`
- gunakan package `yajra/laravel-oci8`

## Catatan Lingkungan Saat Ini

- PHP: `7.4.28`
- Composer: `2.9.5`
- Laravel: `8.x`

## Langkah Umum Setelah OCI8 Tersedia

1. Install package:

```powershell
composer require yajra/laravel-oci8:^8
```

2. Sesuaikan connection Oracle di `config/database.php`

3. Pindahkan helper query dari Node ke service class Laravel

4. Uji endpoint:
- `/api/health`
- `/api/pt-configured`
- `/api/setup/backdate/menu-input-tagihan`

## Target Pertama

Target parity pertama yang paling kecil:
- `GET /api/setup/backdate/menu-input-tagihan`
- `PUT /api/setup/backdate/menu-input-tagihan`

Jika dua endpoint ini stabil di Laravel, endpoint backdate lain bisa dipindahkan dengan pola yang sama.
