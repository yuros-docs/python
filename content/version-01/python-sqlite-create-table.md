---
date: 2026-12-29T09:00:00+07:00
title: "python-sqlite-create-table"
group: "DSA"
sorts: 254
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python SQLite- Intro-create-table-Translation"
---

## General

        Membuat Sebuah Tabel
Sebuah Tabel Menyimpan Data Dalam Baris Dan Kolom, Seperti Lembar Kerja (Spreadsheet). Setiap Kolom Memiliki Nama, Dan Setiap Baris Merupakan Satu Rekaman (Record).

Gunakan Pernyataan 'CREATE TABLE' Untuk Membuat Tabel. Tuliskan Nama Tabel, Lalu Cantumkan Kolom-Kolomnya Di Dalam Tanda Kurung:
### Contoh : 
Membuat Sebuah Tabel Nama-Nama Pemain:
```python
        cur.execute("""
      CREATE TABLE players
      (name TEXT, score INTEGER)
    """)
```
Tabelnya Telah Memiliki Dua Kolom, 'Name Dan 'Score'. Tetapi Belum Ada Baris, Kamu Akan Menambahkan Baris Di Bab Selanjutnya.

Sebuah Contoh Di Halaman Ini Hanya Menunjukkan KOde Untuk Pernyataan SQL. Klik "Try It Youself" Untuk Melihat Kode Lengkapnya, Dengan 'import sqlite3' Dan 'CONNECT()'.
### Tipe Tipe Data 
Setelah Setiap Kolom Nama, Tulis Tipe Data Dari Kolom. Sebuah Tipe Data Meberi Tahu Jenis Data Apa Yang Kolom Simpan.
```python
Data Type|Gunakan Itu Untuk|Nilai Contoh|
TEXT|Text|Emil|
Integer|Seluruh nomor|120|
REAL|Nomor Desimal|9.5|
Di SQL, Nilai Teks Ditulis Di Tanda Kutip Tunggal, Seperti'Emil'
```
        Cek Jika Sebuah Ada 
SQLite Menyimpan Sebuah list Dari Seluruh Tabel Di Tabel Spesial Bernama 'sqlite_master'. Pilih Dari Situ Untuk Melihat Nama Dari Tabelmu: 
Contoh
```
    cur.execute("""
      SELECT name FROM sqlite_master
    """)
    print(cur.fetchall())
```
    Setiap Baris Di hasil Adalah Tuple. Baris Ini Hanya mEMILIKI Sat Nilai, Sebuah Nama Tabel, Jadi Sebuah Tuple Ditulis Dengan Koma Di Ujungnya ('Players',).
        Tabelnya Sudah Ada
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
        Jika Tabelnya Tidak Ada
Tambahkan 'IF NOT EXISTS' Untuk Hanya Membuat Sebuah Tabel Jika Itu Tidak muncul:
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
Seringnya Berguna Untuk Memberi Setiap Baris Nomor Unik, Jadi Kamu Dapat Menemukan Barisnya Dengan Tepat nanti, Bahkan Jika 2 Baris Punya Nama Yang Sama.
Tambahkan Sebuah kolom Dengan Tipe 'Integer Primary Key', SQLite Lalu  Memberi Setiap Baris Baru Nomor Selanjtnya Secara Otomatis:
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

Saat sebuah Tabel Mempunyai Banyak Kolom, Kodenya Lebih Mudah Dibaca Jika Kamu Menulis Tiap Kolom Barisny Sendiri, Seperti Di Contoh.
Pernyataan 'Insert' Hanya Memberi Nilai Untuk 'Name Dan 'SKOR', Jadi SQLite Mengisi 'ID'. Kamu Akan Belajar Bagaimana Untuk Memasukkan Barisan Di Bab Selanjutnya.
## Attribute
Komponen | Keterangan |
|:--- |:--- |
|cur.execute |perintah di Python untuk menjalankan kueri SQL ke dalam database |

## Example
###  code snippet 1

```python
import sqlite3

conn = sqlite3.connect('database.db')
cur = conn.cursor()

cur.execute("""
    CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT,
        age INTEGER
    )
""")

conn.commit()
conn.close()

```
###  code snippet 2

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
###  code snippet 3
```python
cur.execute("""
    CREATE TABLE IF NOT EXISTS customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL UNIQUE,
        full_name TEXT NOT NULL,
        phone TEXT
    )
""")
```
###  code snippet 4

```Python
cur.execute("""
    CREATE TABLE IF NOT EXISTS articles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        status TEXT DEFAULT 'draft',
        views INTEGER DEFAULT 0,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
""")

```
###  code snippet 5
```Python
cur.execute("""
    CREATE TABLE IF NOT EXISTS products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_name TEXT NOT NULL,
        price REAL CHECK (price >= 0),
        stock INTEGER CHECK (stock >= 0)
    )
""")
```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
Basic Desktop Computer
## Compability
|Komponen|Keterangan|
|---|---|
|perangkat|Basic Desktop Computer (Windows, macOS, Linux)|
|runtime|python 3.x|


## Reference
- W3Schools. (n.d.). Python -SQLite Create Table.  https://www.w3schools.com/python/python_sqlite_create_table.asp (Diakses pada 29 Desember 2026).
