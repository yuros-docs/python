---
Date: 2026-12-27 13:51:00 +0700
Title: Python SQLite
Group: Pembaruan SQLite
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description:  Cara memperbarui data dalam tabel SQLite menggunakan Python..
---

# General
Materi tentang penggunaan perintah UPDATE pada Python SQLite untuk mengubah atau memperbarui data yang sudah ada di dalam tabel database. Perintah ini dapat digunakan untuk mengubah isi data sesuai kebutuhan dengan menggunakan kondisi tertentu.

### Attributes

| Attributes | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi yang berkaitan dengan perlindungan data dalam database SQLite. | Membantu melindungi data agar tidak diubah oleh pihak yang tidak memiliki izin. Penggunaan kondisi WHERE juga membantu membatasi data yang akan diperbarui. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Memastikan perubahan data dilakukan pada informasi yang tepat sehingga data tetap konsisten dan tidak terjadi perubahan yang tidak diinginkan. |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Mengurangi risiko kesalahan query dengan menggunakan parameter (?) saat memasukkan nilai ke dalam perintah UPDATE. |
| Update Control | Pengaturan terhadap proses pembaruan data dalam tabel. | Mengontrol data yang akan diperbarui menggunakan kondisi tertentu agar tidak semua baris berubah secara tidak sengaja. |

# Memperbarui Data
    Contoh 1 : Mengubah nilai mahasiswa
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")
cur.execute("INSERT INTO siswa VALUES ('Dina', 90)")

cur.execute("UPDATE siswa SET nilai = 95 WHERE nama = 'Rani'")

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())

    Contoh 2 : Mengubah harga buku
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 50000)")
cur.execute("INSERT INTO buku VALUES ('Komik', 20000)")

cur.execute("UPDATE buku SET harga = 60000 WHERE judul = 'Novel'")

cur.execute("SELECT * FROM buku")
print(cur.fetchall())

    Contoh 3 : Mengubah stok barang
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")
cur.execute("INSERT INTO barang VALUES ('Buku', 50)")

cur.execute("UPDATE barang SET stok = 30 WHERE nama = 'Pensil'")

cur.execute("SELECT * FROM barang")
print(cur.fetchall())

    Contoh 4 : Mengubah umur anggota
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Andi', 18)")
cur.execute("INSERT INTO anggota VALUES ('Rina', 20)")

cur.execute("UPDATE anggota SET umur = 19 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())

    Contoh 5 : Mengubah tahun terbit buku
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")
cur.execute("INSERT INTO koleksi VALUES ('Hujan', 2016)")

cur.execute("UPDATE koleksi SET tahun = 2015 WHERE judul = 'Bumi'")

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())

## Memperbarui Data dengan Variabel
Pada bagian ini, kita menggunakan variabel untuk mengisi data yang ingin diubah. Tanda ? digunakan sebagai tempat nilai variabel.

    Contoh 1 : Mengubah nilai mahasiswa
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")

nama = "Rani"
nilai = 95

cur.execute("UPDATE siswa SET nilai = ? WHERE nama = ?", (nilai, nama))

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())

    Contoh 2 : Mengubah harga buku
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 50000)")

judul = "Novel"
harga = 60000

cur.execute("UPDATE buku SET harga = ? WHERE judul = ?", (harga, judul))

cur.execute("SELECT * FROM buku")
print(cur.fetchall())

    Contoh 3 : Mengubah stok barang
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")

nama = "Pensil"
stok = 40

cur.execute("UPDATE barang SET stok = ? WHERE nama = ?", (stok, nama))

cur.execute("SELECT * FROM barang")
print(cur.fetchall())

     Contoh 4 : Mengubah umur anggota
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Dina', 18)")

nama = "Dina"
umur = 19

cur.execute("UPDATE anggota SET umur = ? WHERE nama = ?", (umur, nama))

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())

    Contoh 5 : Mengubah tahun terbit buku
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")

judul = "Bumi"
tahun = 2018

cur.execute("UPDATE koleksi SET tahun = ? WHERE judul = ?", (tahun, judul))

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())

## Menambahkan Nilai
    Contoh 1 : Menambahkan nilai mahasiswa
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")

cur.execute("UPDATE siswa SET nilai = nilai + 10 WHERE nama = 'Rani'")

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())

    Contoh 2 : Menambahkan stok barang
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")

cur.execute("UPDATE barang SET stok = stok + 5 WHERE nama = 'Pensil'")

cur.execute("SELECT * FROM barang")
print(cur.fetchall())

     Contoh 3 : Menambahkan jumlah peminjaman buku
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, jumlah INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 10)")

cur.execute("UPDATE buku SET jumlah = jumlah + 3 WHERE judul = 'Novel'")

cur.execute("SELECT * FROM buku")
print(cur.fetchall())

    Contoh 4 : Menambahkan saldo tabungan
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE tabungan (nama TEXT, saldo INTEGER)")
cur.execute("INSERT INTO tabungan VALUES ('Dina', 100000)")

cur.execute("UPDATE tabungan SET saldo = saldo + 50000 WHERE nama = 'Dina'")

cur.execute("SELECT * FROM tabungan")
print(cur.fetchall())

     Contoh 5 : Menambahkan poin permainan 
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.execute("INSERT INTO pemain VALUES ('Andi', 50)")

cur.execute("UPDATE pemain SET skor = skor + 20 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM pemain")
print(cur.fetchall())

## Menghitung Jumlah Data yang Berubah
    Contoh 1 : Mengubah nilai siswa yang di bawah 80
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.executemany("INSERT INTO siswa VALUES (?, ?)", [
    ("Rani", 70), ("Dina", 90), ("Budi", 75)
])

cur.execute("UPDATE siswa SET nilai = 80 WHERE nilai < 80")

print(cur.rowcount, "data berhasil diubah")

    Contoh 2 : Mengubah harga buku di bawah Rp.30.000
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.executemany("INSERT INTO buku VALUES (?, ?)", [
    ("Novel", 50000), ("Komik", 20000), ("Kamus", 25000)
])

cur.execute("UPDATE buku SET harga = 30000 WHERE harga < 30000")

print(cur.rowcount, "data berhasil diubah")

    Contoh 3 : Mengubah stok barang di bawah 15
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.executemany("INSERT INTO barang VALUES (?, ?)", [
    ("Pensil", 10), ("Buku", 50), ("Pulpen", 12)
])

cur.execute("UPDATE barang SET stok = 20 WHERE stok < 15")

print(cur.rowcount, "data berhasil diubah")

    Contoh 4 : Mengubah umur anggota di bawah 20 tahun
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.executemany("INSERT INTO anggota VALUES (?, ?)", [
    ("Andi", 18), ("Rina", 22), ("Doni", 19)
])

cur.execute("UPDATE anggota SET umur = 20 WHERE umur < 20")

print(cur.rowcount, "data berhasil diubah")

     Contoh 5 : Menambahkan poin pemain yang skornya dibawah 100
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.executemany("INSERT INTO pemain VALUES (?, ?)", [
    ("Andi", 80), ("Rani", 120), ("Doni", 90)
])

cur.execute("UPDATE pemain SET skor = skor + 10 WHERE skor < 100")

print(cur.rowcount, "data berhasil diubah")

## Technical Summary

Materi ini membahas penggunaan perintah UPDATE pada Python SQLite untuk memperbarui data yang sudah tersimpan di dalam tabel database. Pembaruan dapat dilakukan pada kolom tertentu maupun berdasarkan kondisi yang ditentukan menggunakan WHERE.

## Compatibility

Dokumentasi ini menggunakan Python dengan modul sqlite3 dan database SQLite. Perintah UPDATE juga menggunakan sintaks SQL yang didukung oleh SQLite sehingga dapat diterapkan pada database SQLite yang digunakan melalui Python.

## References
https://www.w3schools.com/python/trypython.asp?filename=demo_sqlite_orderby_name
https://www.w3schools.com/python/python_sqlite_update.asp
