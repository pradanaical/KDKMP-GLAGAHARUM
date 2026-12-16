# KDKMP Desa Glagaharum — aplikasi web

Starter aplikasi web responsif untuk pengelolaan inventaris KDKMP. Antarmuka awal meniru pola halaman Barang pada referensi: pencarian, filter kategori, daftar stok, status stok menipis, dan form tambah barang.

## Menjalankan secara lokal
1. Pasang Node.js versi LTS.
2. Ekstrak ZIP, lalu buka terminal pada folder proyek.
3. Jalankan `npm install`.
4. Salin `.env.example` menjadi `.env` dan isi URL serta anon key Supabase.
5. Jalankan `npm run dev`.

Tanpa konfigurasi Supabase, aplikasi tampil dalam mode pratinjau menggunakan data contoh. Data pratinjau tidak tersimpan permanen.

## Menyiapkan database online
1. Buat proyek Supabase.
2. Buka SQL Editor dan jalankan isi `supabase/schema.sql`.
3. Di Authentication, buat akun admin melalui dashboard Supabase (jangan aktifkan pendaftaran publik).
4. Isi `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` di `.env`.
5. Deploy folder proyek ke layanan hosting statis yang mengizinkan penggunaan koperasi/komersial; isi environment variables yang sama pada pengaturan hosting.

## Catatan keamanan dan kelengkapan
- Jangan pernah memasukkan `service_role` key ke aplikasi browser.
- Kebijakan SQL pada starter ini memberi akses pengelolaan kepada semua pengguna yang sudah login. Sebelum dipakai operasional, perlu ditambahkan tabel profil/role dan pembatasan hak admin/kasir.
- Starter ini belum merupakan sistem kasir/akuntansi lengkap. Modul penjualan, laporan, barcode, Excel, stok opname, audit log, backup, dan pengaturan role perlu dikembangkan dan diuji sebelum penggunaan produksi.
- Periksa ketentuan paket gratis hosting/database saat deploy. Paket gratis memiliki batas penggunaan dan bukan jaminan layanan tanpa henti.
