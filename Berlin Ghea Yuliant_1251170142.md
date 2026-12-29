---
Date: 2026-12-27 13:04:00 +0700
Title: Python SQLite
Group: Hapus SQLite
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description:  Materi tentang penggunaan perintah untuk menyimpan database ke dalam sebuah file agar data tetap tersimpan dan dapat dibuka atau digunakan kembali meskipun program sudah ditutup.
---

# General
Materi tentang penggunaan perintah DELETE pada Python SQLite untuk menghapus data yang sudah tersimpan di dalam tabel database. Perintah ini dapat digunakan untuk menghapus satu atau beberapa data sesuai kebutuhan dengan menggunakan kondisi tertentu melalui perintah WHERE.

# Atributes

| Attributes | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi dalam penggunaan perintah DELETE pada database SQLite. | Melindungi data dari penghapusan oleh pihak yang tidak berwenang serta memastikan penghapusan dilakukan dengan hati-hati menggunakan kondisi WHERE. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Menjaga agar data yang dihapus sesuai dengan data yang memang sudah tidak diperlukan. |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Mengurangi risiko SQL Injection dengan menggunakan parameter (?) saat memasukkan nilai ke dalam perintah DELETE. |
| Delete Control | Aspek pengendalian proses penghapusan data. | Membatasi baris yang akan dihapus agar tidak seluruh data dalam tabel terhapus secara tidak sengaja. |

# Menghapus Satu Data
     Contoh 1 : Menghapus data sisw
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 90)")
kursor.execute("INSERT INTO siswa VALUES ('Budi', 70)")

kursor.execute("DELETE FROM siswa WHERE nama = 'Rani'")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())

     Contoh 2 : Menghapus data buku
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Laskar Pelangi', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Bumi', 60000)")
kursor.execute("INSERT INTO buku VALUES ('Dilan', 45000)")

kursor.execute("DELETE FROM buku WHERE judul = 'Dilan'")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())

     Contoh 3 : Menghapus data barang
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 20)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 15)")
kursor.execute("INSERT INTO barang VALUES ('Penghapus', 10)")

kursor.execute("DELETE FROM barang WHERE nama = 'Penghapus'")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())

    Contoh 4 : Menghapus data anggota
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Andi', 19)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 20)")
kursor.execute("INSERT INTO anggota VALUES ('Dimas', 18)")

kursor.execute("DELETE FROM anggota WHERE umur = 18")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())

    Contoh 5 : Menghapus data koleksi berdasarkan tahun terbit
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
kursor.execute("INSERT INTO koleksi VALUES ('Sejarah Indonesia', 2010)")
kursor.execute("INSERT INTO koleksi VALUES ('Ilmu Perpustakaan', 2020)")
kursor.execute("INSERT INTO koleksi VALUES ('Teknologi Informasi', 2015)")

kursor.execute("DELETE FROM koleksi WHERE tahun = 2010")

kursor.execute("SELECT * FROM koleksi")
print(kursor.fetchall())

# Menghapus Beberapa Data
    Contoh 1 : Menghapus siswa dengan nilai di bawah 75
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 60)")
kursor.execute("INSERT INTO siswa VALUES ('Budi', 70)")

kursor.execute("DELETE FROM siswa WHERE nilai < 75")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())

    Contoh 2 : Menghapus buku dengan harga di bawah 30.000
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Novel A', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Novel B', 25000)")
kursor.execute("INSERT INTO buku VALUES ('Novel C', 20000)")

kursor.execute("DELETE FROM buku WHERE harga < 30000")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())

    Contoh 3 : Menghapus barang yang stoknya habis
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 10)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 0)")
kursor.execute("INSERT INTO barang VALUES ('Pulpen', 0)")

kursor.execute("DELETE FROM barang WHERE stok = 0")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())

    Contoh 4 : Menghapus anggota yang usianya dibawah 18 tahun
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Rina', 20)")
kursor.execute("INSERT INTO anggota VALUES ('Doni', 17)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 16)")

kursor.execute("DELETE FROM anggota WHERE umur < 18")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())

    Contoh 5 : Menghapus koleksi lama
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku A', 2000)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku B', 2020)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku C', 2005)")

kursor.execute("DELETE FROM koleksi WHERE tahun < 2010")

kursor.execute("SELECT * FROM koleksi")
print(kursor.fetchall())

# Menghapus Semua Data
    Contoh 1 : Menghapus semua data siswa
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 90)")

kursor.execute("DELETE FROM siswa")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())

    Contoh 2 : Menghapus semua data buku
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Novel A', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Novel B', 40000)")

kursor.execute("DELETE FROM buku")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())

    Contoh 3 : Menghapus semua data baranhg
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 10)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 20)")

kursor.execute("DELETE FROM barang")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())

    Contoh 4 : Menghapus semua data anggota
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Andi', 19)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 20)")

kursor.execute("DELETE FROM anggota")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())

     Contoh 5 : Menghapus semua data peminjaman
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE peminjaman (nama TEXT, buku TEXT)")
kursor.execute("INSERT INTO peminjaman VALUES ('Rani', 'Katalogisasi')")
kursor.execute("INSERT INTO peminjaman VALUES ('Dimas', 'Kearsipan')")

kursor.execute("DELETE FROM peminjaman")

kursor.execute("SELECT * FROM peminjaman")
print(kursor.fetchall())

## Technical Summary

Materi ini membahas penggunaan perintah DELETE pada Python SQLite untuk menghapus data yang sudah tersimpan di dalam tabel database. Penghapusan dapat dilakukan berdasarkan kondisi tertentu menggunakan WHERE. Jika WHERE tidak digunakan, seluruh baris dalam tabel dapat terhapus.

## Compatibility

Dokumentasi ini menggunakan Python dengan modul sqlite3 dan database SQLite. Perintah DELETE menggunakan sintaks SQL yang didukung oleh SQLite sehingga dapat dijalankan melalui Python.

## References
https://www.w3schools.com/python/trypython.asp?filename=demo_sqlite_orderby_name
https://www.w3schools.com/python/python_sqlite_delete.asp
