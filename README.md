# Modeva — Toko Fashion Online

Aplikasi e-commerce fashion berbasis **Laravel 13** dengan tiga peran pengguna (Admin, Petugas, Pelanggan),
alur pesanan bertahap, verifikasi pembayaran transfer, pengiriman dengan nomor resi, dan laporan penjualan.

## Fitur utama

- **Pelanggan:** registrasi dan login, katalog produk, keranjang, checkout, unggah bukti transfer, lacak pesanan, konfirmasi pesanan diterima, ubah password.
- **Petugas:** verifikasi/penolakan pembayaran, input kurir dan nomor resi, dasbor operasional, ubah password.
- **Admin:** kelola pengguna (tambah, ubah, nonaktifkan, tentukan peran), produk dan varian, kategori, pelanggan, inventori, transaksi (cari/filter/paginasi), laporan periode (ekspor Excel dan PDF), foto situs, dasbor dengan grafik.

Alur status pesanan: `Menunggu Pembayaran → Verifikasi Pembayaran → Diproses → Dikirim → Selesai` (atau `Dibatalkan`).

## Kebutuhan sistem

- PHP 8.3+ (ekstensi: mbstring, openssl, pdo, fileinfo, gd)
- Composer 2
- Node.js 18+ dan npm
- MySQL (disarankan, sesuai `.env.example`) atau SQLite

## Instalasi

```bash
# 1. Pasang dependensi (termasuk barryvdh/laravel-dompdf untuk ekspor PDF)
composer install
npm install

# 2. Siapkan environment
cp .env.example .env          # Windows: copy .env.example .env
php artisan key:generate

# 3. Siapkan database
#    MySQL (default .env.example): buat database kosong bernama "db_modeva"
#    (DB_USERNAME=root, DB_PASSWORD kosong; ubah di .env jika berbeda), lalu:
php artisan migrate --seed
#
#    Alternatif: impor langsung file db_modeva.sql ke database "db_modeva"
#    lewat HeidiSQL/phpMyAdmin, tanpa menjalankan migrate --seed.
#
#    SQLite (opsional): ubah DB_CONNECTION=sqlite di .env dan hapus baris DB_* lainnya,
#    buat file kosong database/database.sqlite (Windows CMD: type nul > database\database.sqlite)

# 4. Tautkan folder penyimpanan (agar foto tampil)
php artisan storage:link

# 5. Build aset dan jalankan
npm run build
php artisan serve
```

Buka http://127.0.0.1:8000.

Untuk pengembangan, jalankan `npm run dev` di terminal terpisah sebagai pengganti `npm run build`.

> `php artisan migrate --seed` membuat akun uji, 6 produk contoh dengan foto, dan **35 transaksi contoh** (5 dari `OrderSeeder` + 30 dari `TransactionSeeder`, tanggal tersebar 45 hari terakhir dengan berbagai status).
> Untuk mengulang dari awal: `php artisan migrate:fresh --seed`.

## Akun uji

Semua akun memakai kata sandi `password` (sesuai `UserSeeder`; ubah di sini jika Anda mengubah seeder).

| Peran | Email | Keterangan |
|---|---|---|
| Admin | `admin@modeva.test` | Akses penuh dasbor admin |
| Petugas | `petugas@modeva.test` | Verifikasi pembayaran dan pengiriman |
| Pelanggan | `pelanggan@modeva.test` | Belanja dan lacak pesanan |
| Pelanggan nonaktif | `nonaktif@modeva.test` | Untuk menguji penolakan login akun nonaktif |

## Menjalankan test

```bash
php artisan test
```

## Struktur singkat

- `app/Http/Middleware/EnsureRole.php` — pembatas akses per peran (`role:admin`, `role:petugas`, `role:pelanggan`)
- `app/Http/Requests/` — validasi (Form Request)
- `app/Services/` — logika verifikasi pembayaran, laporan, dan statistik dasbor
- `database/seeders/` — data contoh (`TransactionSeeder` membuat 30 transaksi); foto contoh di `database/seeders/images/`
- `tests/Feature/` — feature test per modul

## Repositori

https://github.com/reyhanghfra/Modeva

## Catatan

Seluruh data contoh bersifat fiktif. Foto produk contoh hanya untuk keperluan pengembangan.