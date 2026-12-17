/*
=================================================
MILESTONES 1
PHASE 0: DATA PIPELINE (ETL)

Nama  : Daveena Jolice
Batch : CODA-RMT-026

Pembuatan Database, Tabel (DDL), dan Import CSV (DML)
=================================================
*/

-- 1. Membuat database untuk menyimpan data hasil ETL
CREATE DATABASE "coda_POM1_Daveena-Jolice";
-- Pakai tanda kutip ganda karena nama mengandung tanda hubung (-) & huruf kapital.

-- 2. Membuat tabel 'produk_erigo' (DDL) sesuai 4 kolom pada file coda_P0M1_Daveena-Jolice.csv
CREATE TABLE produk_erigo (
    id SERIAL PRIMARY KEY,
    nama_produk VARCHAR(255) NOT NULL,
    kategori VARCHAR(100),
    harga_diskon INTEGER,
    harga_normal INTEGER
);

-- 3. Mengimpor data dari file CSV ke dalam tabel (DML)
-- Kolom 'id' tidak dicantumkan karena terisi otomatis mulai dari angka 1
COPY produk_erigo(nama_produk, kategori, harga_diskon, harga_normal)
FROM '/Users/Shared/Milestone_1/coda_P0M1_Daveena-Jolice.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

-- 4. Verifikasi hasil import data
SELECT * FROM produk_erigo LIMIT 10;

-- 5. Mengecek total keseluruhan baris data yang berhasil masuk
SELECT COUNT(*) AS total_produk FROM produk_erigo;

