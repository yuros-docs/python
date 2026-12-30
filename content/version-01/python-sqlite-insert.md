---
date: 2026-12-29T09:00:00+07:00
title: "python-sqlite-insert"
group: "DSA"
sorts: 255
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA-Insert-Translation"
---

## General


    Membuat Sebuah Tabel
Sebuah Tabel Menyimpan Data Dalam Baris Dan Kolom, Seperti Lembar Kerja (Spreadsheet). Setiap Kolom Memiliki Nama, Dan Setiap Baris Merupakan Satu Rekaman (Record).

Gunakan Pernyataan 'CREATE TABLE' Untuk Membuat Tabel. Tuliskan Nama Tabel, Lalu Cantumkan Kolom-Kolomnya Di Dalam Tanda Kurung:
### Contoh : 
Membuat Sebuah Tabel Nama-Nama Pemain:
        cur.execute("""
      CREATE TABLE players
      (name TEXT, score INTEGER)
    """)
Tabelnya Telah Memiliki Dua Kolom, 'Name Dan 'Score'. Tetapi Belum Ada Baris, Kamu Akan Menambahkan Baris Di Bab Selanjutnya.

Sebuah Contoh Di Halaman Ini Hanya Menunjukkan KOde Untuk Pernyataan SQL. Klik "Try It Youself" Untuk Melihat Kode Lengkapnya, Dengan 'import sqlite3' Dan 'CONNECT()'.
### Tipe Tipe Data 
Setelah Setiap Kolom Nama, Tulis Tipe Data Dari Kolom. Sebuah Tipe Data Meberi Tahu Jenis Data Apa Yang Kolom Simpan.

|Data Type|Gunakan Itu Untuk|Nilai Contoh|
|---|---|---|
|TEXT|Text|Emil|
|Integer|Seluruh nomor|120|
|REAL|Nomor Desimal|9.5|
Di SQL, Nilai Teks Ditulis Di Tanda Kutip Tunggal, Seperti'Emil'

### Cek Jika Sebuah Ada 
SQLite Menyimpan Sebuah list Dari Seluruh Tabel Di Tabel Spesial Bernama 'sqlite_master'. Pilih Dari Situ Untuk Melihat Nama Dari Tabelmu: 
Contoh
```python
    cur.execute("""
      SELECT name FROM sqlite_master
    """)
    print(cur.fetchall())
```
    Setiap Baris Di hasil Adalah Tuple. Baris Ini Hanya Memiliki Satu Nilai, Sebuah Nama Tabel, Jadi Sebuah Tuple Ditulis Dengan Koma Di Ujungnya ('Players',).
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
Tambahkan 'IF NOT EXISTS' Untuk Hanya Mebuatt Sebuah Tabel Jika Itu Tidak muncul:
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
Tambahkan Sebuah kolom Dengan Tipe 'Integer Primary Key', SQLite Llau Memberi Setiap Baris Baru Nomor Selanjutnya Secara Otomatis:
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
Saat ebuah Tabel Mempunyai Banyak Kolom, Kodenya Lebih Mudah Dibaca Jika Kmau Menulis Tiap Kolom Barisny Sendiri, Seperti Di Contoh.
Pernyataan 'Insert' Hanya Memberi Nilai Untuk 'Nma Dan 'SKOR', Jadi SQLite Mengsis 'ID'. Kmau Akan Belajar Bagaimana Untuk Memasukkan Barisan Di Bab Selanjutnya.

## Attribute
Komponen | Keterangan |
|:--- |:--- |
|Tuple |tipe data di Python yang dipakai untuk menyimpan kumpulan nilai (mirip seperti list), tetapi tidak bisa diubah isinya (immutable) setelah dibuat |

## Example
###  code snippet 1
Pencarian Basic

```python
import sqlite3

def simpan_stok(con, kode_barang, tambahan_stok):
    cur = con.cursor()
    cur.execute("""
        INSERT INTO inventaris (kode, jumlah)
        VALUES (?, ?)
        ON CONFLICT(kode) DO UPDATE SET jumlah = jumlah + excluded.jumlah
    """, (kode_barang, tambahan_stok))
    con.commit()

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE inventaris (kode TEXT UNIQUE, jumlah INTEGER)")

simpan_stok(con, "BRG01", 10)
simpan_stok(con, "BRG01", 5)  # Otomatis menambah menjadi 15
print(con.execute("SELECT * FROM inventaris").fetchall())
# Output: [('BRG01', 15)]

```
###  code snippet 2

```python
import sqlite3

def insert_aman(con, email, umur):
    try:
        with con:  # Otomatis commit jika sukses, atau rollback jika gagal
            con.execute("INSERT INTO anggota (email, umur) VALUES (?, ?)", (email, umur))
        return True
    except sqlite3.IntegrityError as e:
        print(f"Gagal menyimpan data: {e}")
        return False

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE anggota (email TEXT NOT NULL, umur INTEGER CHECK(umur >= 17))")

print(insert_aman(con, "budi@mail.com", 20))  # Output: True
print(insert_aman(con, "ani@mail.com", 15))   # Output: Gagal menyimpan data: CHECK constraint failed... -> False

```
###  code snippet 3
```python
import sqlite3

def catat_log(con, aktivitas):
    cur = con.cursor()
    cur.execute("""
        INSERT INTO log_sistem (aktivitas, waktu)
        VALUES (?, datetime('now', 'localtime'))
    """, (aktivitas,))
    con.commit()

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE log_sistem (aktivitas TEXT, waktu TEXT)")

catat_log(con, "User berhasil login")
print(con.execute("SELECT * FROM log_sistem").fetchall())
# Output: [('User berhasil login', '2026-12-29 10:08:00')]

```
###  code snippet 4

```Python
import sqlite3

def buat_tiket(con, judul):
    cur = con.cursor()
    cur.execute("""
        INSERT INTO tiket (judul, status)
        VALUES (?, 'Terbuka')
        RETURNING id, judul, status
    """, (judul,))
    hasil = cur.fetchone()
    con.commit()
    return hasil

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE tiket (id INTEGER PRIMARY KEY AUTOINCREMENT, judul TEXT, status TEXT)")

print(buat_tiket(con, "Perbaikan Jaringan"))
# Output: (1, 'Perbaikan Jaringan', 'Terbuka')

```
###  code snippet 5
```Python
import sqlite3

def insert_dinamis(con, nama_tabel, data_dict):
    kolom = ", ".join(data_dict.keys())
    placeholders = ", ".join(["?"] * len(data_dict))
    query = f"INSERT INTO {nama_tabel} ({kolom}) VALUES ({placeholders})"

    cur = con.cursor()
    cur.execute(query, tuple(data_dict.values()))
    con.commit()

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE buku (judul TEXT, penulis TEXT, tahun INTEGER)")

insert_dinamis(con, "buku", {"judul": "Laskar Pelangi", "penulis": "Andrea Hirata", "tahun": 2005})
print(con.execute("SELECT * FROM buku").fetchall())
# Output: [('Laskar Pelangi', 'Andrea Hirata', 2005)]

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
|perangkat|Basic Desktop Computer|
|runtime|python 3.x|

## Reference
- W3Schools. (n.d.). Python -create table. https://www.w3schools.com/python/python_sqlite_insert.asp
 (Diakses pada 29 Desember 2026).
