---
date: 2026-12-29
title: "python-sqlite-create-table"
group: "DSA"
sorts: 
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python SQLite- Intro-creta-table-Translation"
---

## General

### Membuat Sebuah Tabel
Sebuah Tabel Menyimpan Data Dalam Baris Dan Kolom, Seperti Lembar Kerja (Spreadsheet). Setiap Kolom Memiliki Nama, Dan Setiap Baris Merupakan Satu Rekaman (Record).

Gunakan Pernyataan 'CREATE TABLE' Untuk Membuat Tabel. Tuliskan Nama Tabel, Lalu Cantumkan Kolom-Kolomnya Di Dalam Tanda Kurung:
### Contoh : 
Membuat Sebuah Tabel Nama-Nama Pemain:
        cur.execute("""
      CREATE TABLE players
      (name TEXT, score INTEGER)
    """)
Tabelnaya Telah Memiliki Dua Kolom, 'Name Dan 'Score'. Tetapi Belum Ada Baris, Kamu Akan Menambhkan Baris Di Bab Selanjutnya.

Sebuah Contoh Di Halaman Ini Hanya Menunjukkan KOde Untuk Pernyataan SQL. Klik "Try It Youself" Untuk Melihat Kode Lengkapnya, Dengan 'import sqlite3' Dan 'CONNECT()'.
### Tipe Tipe Data 
Setelah Setiap Kolom Nama, Tulis Tipe Data Dari Kolom. Sebuah Tipe Data Meberi Tahu Jenis Data Apa Yang Kolom Simpan.
------
Data Type|Gunakan Itu Untuk|Nilai Contoh|
TEXT|Text|Emil|
Integer|Seluruh nomor|120|
REAL|Nomor Desimal|9.5|
Di SQL, Nilai Teks Dituli Di Tanda Kutip Tunggal, Seperti'Emil'

### Cek Jika Sebuah Ada 
SQLite Menyimpan Sebuah list Dari Seluruh Tabel Di Tabel Spesial Bernama 'sqlite_master'. Pilih Dari Situ Untuk Melihat Nama Dari Tabelmu: 
Contoh
    cur.execute("""
      SELECT name FROM sqlite_master
    """)
    print(cur.fetchall())
    Setiap Baris Di hasil Adalah Tuple. Baris Ini Hanya mEMILIKI Sat Nilai, Sebuah Nama Tabel, Jadi Sebuah Tuple Ditulis Dengan Koma Di Ujungnya ('Players',).
### Tabelnya Sudah Ada
Jika Kamu Mencoba Membuat Sebuah Tabel Ynag Sudah Ada, Kamu Mendapat Sebuah Error:
Contoh 
Membuat Tabel Yang Sama Dua Kali:
```python
    cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")
    cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")
```
### JIka Tabelnya Tidak Ada
Tambahkan 'IF NOT EXISTS' Untuk Hanay Mebuat Sebauh Tabel Jika Itu Tidak muncul:
Contoh
Tidak Error, Bahkan Jika Tabelnya Sudah Ada:
```python
    cur.execute("""
  CREATE TABLE IF NOT EXISTS players
  (name TEXT, score INTEGER)
""")
cur.execute("""
  CREATE TABLE IF NOT EXISTS players
  (name TEXT, score INTEGER)
""")
```
Kali Ini Tidak Ada Kesalahan. Pernyataan Kedua Tidak Melakukan Apa Pun Karena Tabel Tersebut Sudah Ada.

Hal Ini Berguna Ketika Basis Data Disimpan Dalam Sebuah Berkas. Saat Program Dijalankan Untuk Pertama Kalinya, Tabel Akan Dibuat. Pada Kesempatan Berikutnya, Tabel Tersebut Sudah Tersedia, Sehingga Tidak Ada Tindakan Apa Pun Yang Terjadi. Anda Akan Melihat Hal Ini Dalam Bab Mengenai Penyimpanan Basis Data Sqlite Ke Dalam Berkas.
### Beri Setiap Baris Sebuah ID/Pengenal
Seringnya Berguna Untuk Memberi Setiap Baris Nomor Unik, Jadi Kmau Dapat Menemukan Barisnya Dengan Tepat nanti, Bahkan Jika 2 Baris Punya Nama Yang Sama.
Tambahkan Sebuah kolom Dengan Tipe 'Integer Primary Key', SQLite Llau Memberi Setiap Baris Baru Nomor Selanjtnya Secara Otomatis:
Contoh: Membuat Sebuah Tabel Dengan Kolom Id, Dan 2 Baris:
```python
cur.execute("""
  CREATE TABLE players (
    id INTEGER PRIMARY KEY,
    name TEXT,
    score INTEGER
  )
""")
cur.execute("""
  INSERT INTO players (name, score)
  VALUES ('Emil', 120), ('Tobias', 95)
""")
con.commit()
```

Saat sebuah Tabel Mempunyai Banyak Kolom, Kodenya Lebih Mudah Dibaca Jika Kmau Menulis Tiap Kolom Barisny Sendiri, Seperti Di Contoh.
Pernyataan 'Insert' Hanya Memberi Nilai Untuk 'Nma Dan 'SKOR', Jadi SQLite Mengsis 'ID'. Kmau Akan Belajar Bagaimana Untuk Memasukkan Barisan Di Bab Selanjutnya.
## Attribute
Komponen | Keterangan |
|:--- |:--- |


## Example
###  code snipet 1
Pencarian Basic
```python
import sqlite3

def tambah_pemain(con, nama, skor):
    cur = con.cursor()
    cur.execute("INSERT INTO players (name, score) VALUES (?, ?)", (nama, skor))
    con.commit()

# Contoh penggunaan
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE players (name TEXT, score INTEGER)")

tambah_pemain(con, "Emil", 120)
tambah_pemain(con, "Sari", 250)

print(con.execute("SELECT * FROM players").fetchall())
# Output: [('Emil', 120), ('Sari', 250)]


```
###  code snipet 2

```python
import sqlite3

def tambah_banyak_produk(con, daftar_produk):
    cur = con.cursor()
    cur.executemany("INSERT INTO produk (nama, harga) VALUES (?, ?)", daftar_produk)
    con.commit()

# Contoh penggunaan
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE produk (nama TEXT, harga INTEGER)")

data = [
    ("Kopi Hitam", 15000),
    ("Teh Tarik", 12000),
    ("Roti Bakar", 18000)
]
tambah_banyak_produk(con, data)

print(con.execute("SELECT * FROM produk").fetchall())
# Output: [('Kopi Hitam', 15000), ('Teh Tarik', 12000), ('Roti Bakar', 18000)]

```
###  code snipet 3
```python
import sqlite3

def buat_pesanan(con, pelanggan, total):
    cur = con.cursor()
    cur.execute("INSERT INTO pesanan (pelanggan, total) VALUES (?, ?)", (pelanggan, total))
    con.commit()
    return cur.lastrowid  # Mengembalikan ID otomatis yang baru dibuat

# Contoh penggunaan
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE pesanan (id INTEGER PRIMARY KEY AUTOINCREMENT, pelanggan TEXT, total INTEGER)")

id_baru = buat_pesanan(con, "Dina", 75000)
print(f"Pesanan tersimpan dengan ID: {id_baru}")
# Output: Pesanan tersimpan dengan ID: 1

```
###  code snipet 4

```Python
import sqlite3

def daftar_user(con, username, email):
    cur = con.cursor()
    cur.execute("""
        INSERT OR IGNORE INTO users (username, email)
        VALUES (?, ?)
    """, (username, email))
    con.commit()
    return cur.rowcount > 0  # True jika berhasil masuk, False jika diabaikan karena duplikat

# Contoh penggunaan
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE users (username TEXT UNIQUE, email TEXT)")

print(daftar_user(con, "andi99", "andi@mail.com"))  # Output: True
print(daftar_user(con, "andi99", "lain@mail.com"))  # Output: False (diabaikan)

```
###  code snipet 5
```Python
import sqlite3

def tambah_karyawan(con, data_dict):
    cur = con.cursor()
    cur.execute("""
        INSERT INTO karyawan (nama, divisi, gaji)
        VALUES (:nama, :divisi, :gaji)
    """, data_dict)
    con.commit()

# Contoh penggunaan
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE karyawan (nama TEXT, divisi TEXT, gaji INTEGER)")

karyawan_baru = {"nama": "Budi", "divisi": "IT", "gaji": 8500000}
tambah_karyawan(con, karyawan_baru)

print(con.execute("SELECT * FROM karyawan").fetchall())
# Output: [('Budi', 'IT', 8500000)]

```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
Basic Desktop Computer

## Reference
- W3Schools. (n.d.). Python -SQLite Create Table.  (Diakses pada 29 Desember 2026).