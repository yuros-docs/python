---
date: 2026-12-29T09:00:00+07:00
title: "python-sqlite-intro"
group: "DSA"
sorts: 253
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python SQLite- Intro- Translation"
---

## General
  Python SQLite

   Kenapa Menggunakan Sebuah Database?
Saat Sebuah Program Python Berakhir, Variabelnya Hilang/Pergi. Jika Kamu Ingin Menyimpan Data Sampai Waktu Selanjutnya Program Berjalan, Seperti Skor Tinggi, Catatan Atau Sebuah To-Do List, Kamu Perlu Menyimpannya Di Suatu tempat.
Sebuah Database Adalah Sebuah Tempat Untuk Menyimpan Data. Itu Juga Membuat muddah Untuk Ditemukan, Disusun Dan Diubah Datanya Ke Depannya.

### Apa Itu SQLite?
SQLite Adalah Database Ynag Menyimpan Seluruh Datanya Di Satu File.
- SQLite Dibangun Di Dalam Python, Di Dalam Modul 'sqlite3', Jadi Tidak Ada Yang Di Install
- Tidak Ada Server Database Untk Diurus
- SQLite Digunakan Di Telepon Genggam, Berbagai Web Browser, Dan Program Lainnya

Untuk Bekerja Dengan Database, Kmau Menggunakan SQL, Bahasa Dari Berbagai Database, Kamu tidak perlu Mengetahui SQL Dari Awal. Tutorial Ini Menjelaskan Penjelasan SQL Saat Kita Menggunakannya
### Database Pertamamu
Contoh Ini Membuat Database Dengan Tabel, Menambahkan Baris Ke Tabel, Dan Membaca Barisnya Kembali:
 Contoh: 
 ```python
 import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")
cur.execute("""
  INSERT INTO players
  VALUES ('Emil', 120)
""")
con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
    Penjelasan Contoh
- 'import' sqlite3 Mengimport Modul sqlite3
- sqlite3.connect() Membuka Sebuah Database, Dan Mengembalikan Sebuah Koneksi. Kita Menyimpannya Di Variabel Bernama 'con'
- con.cursor()Membuat Sebuah Kursor, cur. Kamu Menggunakan Kursornya Unuk Menjalankan Pernyataan SQL.
- Cur.execute() Menjalankan Satu PernyataanSQL.
- Cur Commit() Menyimpan Perubahan Di Database.
- Cur.fetchall() Mengembalikan Baris-Baris Dari Pernyataan 'SELECT', Sebagai Daftar.
Sebuah Pernyataan SQL Ditulis Di Tanda Kutip Rangkap Tiga, Sebagai String Multi-Baris, Sehingga Dapat Dipisah Ke Dalam Beberapa Baris.

Berikut Adalah Tiga Pernyataan Sql Dalam Contoh Tersebut:

|Pernyataan | Apa Yang Dijalankan |
|--- |--- |
|Create Table | Menyiptakan Sebuah Tabel Bernama Pemain Dengan Sebuah Kolom Nama Dan Skor|
|Insert Into| Menambahkan Baris Di Tabel |
|Select| Membaca Barisan Dari Sebuah Tabel. (*) Berarti Seluruh Kolom |
#### Memory Atau File?
Nama Spesial " :memory:" Membuat Sebuah Database Di Memori Komputer, bukan Di Sebuah File. Setiap Kali Kmau Menjalankan Program, Kamu Mendapatkan Database Kosong Dan Baru, Dan Saat Program Berakhir, Database Tersebut Hilang.

Ini Sempurna Untuk Belajar, Karena Setiap Contoh Dimulai Baru. Itulah Kenapa Kebanyakan Contoh Di Tutorial Ini Menggunakan ":memory:".
Tapi Ini Juga Berarti Setiap Contoh Harus Dibuatkan Tabel Da Menambahkan Baris Lagi. Jadi Di Bab Selanjutnya, Contoh-Contoh Di Halaman Hanya Menampilkan Bagian Dari Kode Tentang Bab Itu. Coba"TRY it Yourself' untuk Melihat KOde Lengkap. 
Unutk Menyimpan Data, Tulis Sebuah Nama File Daripada ":memory:". 
## Attribute
Komponen | Keterangan |
|:--- |:--- |
| con = sqlite3.connect(":memory:") | Membuka koneksi ke database. Parameter ":memory:" berarti database dibuat secara sementara di RAM (sangat cepat dan otomatis hilang saat program selesai) |
| cur = con.cursor() |  "perantara" atau "penunjuk" yang bertugas mengirimkan perintah SQL ke database dan mengambil hasil kembaliannya|

## Example
###  code snippet 1
```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE produk (nama TEXT, harga INTEGER)")

daftar_produk = [
    ("Buku", 15000),
    ("Pulpen", 5000),
    ("Penggaris", 7000)
]
cur.executemany("INSERT INTO produk VALUES (?, ?)", daftar_produk)
con.commit()

cur.execute("SELECT * FROM produk")
print(cur.fetchall())
# Output: [('Buku', 15000), ('Pulpen', 5000), ('Penggaris', 7000)]

```
###  code snippet 2

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Andi', 85), ('Budi', 92), ('Citra', 78)")
con.commit()

cur.execute("SELECT * FROM siswa WHERE nilai > ?", (80,))
print(cur.fetchone())
# Output: ('Andi', 85)

```
###  code snippet 3
```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE tugas (judul TEXT, status TEXT)")
cur.execute("INSERT INTO tugas VALUES ('Belajar Python', 'Belum'), ('Olahraga', 'Belum')")

# Ubah status dan hapus salah satu data
cur.execute("UPDATE tugas SET status = 'Selesai' WHERE judul = 'Belajar Python'")
cur.execute("DELETE FROM tugas WHERE judul = 'Olahraga'")
con.commit()

cur.execute("SELECT * FROM tugas")
print(cur.fetchall())
# Output: [('Belajar Python', 'Selesai')]

```
###  code snippet 4

```python
import sqlite3

with sqlite3.connect("skor_game.db") as con:
    cur = con.cursor()
    cur.execute("CREATE TABLE IF NOT EXISTS leaderboard (username TEXT, poin INTEGER)")
    cur.execute("INSERT INTO leaderboard VALUES (?, ?)", ("Rina", 450))

    cur.execute("SELECT * FROM leaderboard")
    print(cur.fetchall())
# Output: [('Rina', 450)] (File skor_game.db otomatis dibuat di folder kerja)

```
###  code snippet 5
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.row_factory = sqlite3.Row  # Mengaktifkan akses berdasarkan nama kolom
cur = con.cursor()

cur.execute("CREATE TABLE kontak (nama TEXT, telepon TEXT)")
cur.execute("INSERT INTO kontak VALUES ('Deni', '08123456789')")
con.commit()

cur.execute("SELECT * FROM kontak")
for baris in cur.fetchall():
    print(f"Nama: {baris['nama']} | HP: {baris['telepon']}")
# Output: Nama: Deni | HP: 08123456789

```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
|Komponen|Keterangan|
|---|---|
|perangkat|Basic Desktop Computer (Windows, macOS, Linux)|
|runtime|python 3.x|

## Reference
- W3Schools. (n.d.). Python -SQLite Intro part. https://www.w3schools.com/python/python_sqlite.asp  (Diakses pada 29 Desember 2026).
