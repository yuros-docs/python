---
date: 2026-12-28T22:20:00+07:00
title: "python sqlite - create table"
group: "python sqlite"
sorts: 255
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python sqlite - create table on w3schools website."
---
## General
Tabel digunakan untuk menyimpan data dalam bentuk baris dan kolom, seperti spreadsheet. Setiap kolom memiliki nama, sedangkan setiap baris berisi satu catatan data. 

Untuk membuat tabel di SQLite, gunakan pernyataan CREATE TABLE, kemudian tuliskan nama tabel dan kolom-kolomnya di dalam tanda kurung. 

Setiap kolom harus memiliki nama dan tipe data. Tipe data menunjukkan jenis nilai yang disimpan dalam kolom tersebut.

## Attribute
- CREATE TABLE: Pernyataan SQL untuk membuat tabel baru.
- Column: Bagian tabel yang menyimpan jenis data tertentu dan memiliki nama.
- TEXT: Tipe data untuk menyimpan teks.
- INTEGER: Tipe data untuk menyimpan bilangan bulat.
- REAL: Tipe data untuk menyimpan bilangan desimal.
- sqlite_master: Tabel khusus SQLite yang menyimpan informasi mengenai tabel dalam database.
- IF NOT EXISTS: Klausa untuk membuat tabel hanya jika tabel tersebut belum ada.
- INTEGER PRIMARY KEY: Kolom bilangan bulat yang berfungsi sebagai identitas unik setiap baris. SQLite akan memberikan nomor secara otomatis.

## Example

###  code snipet 1 - Membuat Tabel Sederhana
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE students
  (name TEXT, age INTEGER)
""") 

cur.execute("""
  SELECT name FROM sqlite_master
""")
print(cur.fetchall())
```
**Output:**
```
[('students',)]
```
**Penjelasan:** Membuat tabel students dengan dua kolom, yaitu name bertipe TEXT dan age bertipe INTEGER. Kemudian, nama tabel diperiksa melalui sqlite_master.

###  code snipet 2 - Menggunakan Tipe Data REAL
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE products
  (name TEXT, price REAL)
""") 

cur.execute("""
  SELECT name FROM sqlite_master
""")
print(cur.fetchall())
```
**Output:**
```
[('products',)]
```
**Penjelasan:** Membuat tabel products dengan kolom name untuk teks dan price untuk angka desimal.

###  code snipet 3 - Memeriksa beberapa Tabel
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE books
  (title TEXT, year INTEGER)
""") 

cur.execute("""
  CREATE TABLE authors
  (name TEXT, country TEXT)
""")

cur.execute("""
  SELECT name FROM sqlite_master
""")
print(cur.fetchall())
```
**Output:**
```
[('books',), ('authors',)]
```
**Penjelasan:** Membuat dua tabel, yaitu books dan authors. Perintah SELECT name FROM sqlite_master menampilkan nama tabel yang tersedia dalam database.

###  code snipet 4 - Menggunakan IF NOT EXISTS
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE IF NOT EXISTS employees
  (name TEXT, salary INTEGER)
""") 

cur.execute("""
  CREATE TABLE IF NOT EXISTS employees
  (name TEXT, salary INTEGER)
""")

cur.execute("""
  SELECT name FROM sqlite_master
""")
print(cur.fetchall())
```
**Output:**
```
[('employees',)]
```
**Penjelasan:** Klausa IF NOT EXISTS mencegah kesalahan ketika tabel yang sama sudah tersedia. Perintah kedua tidak membuat tabel baru karena tabel employees telah dibuat sebelumnya.

###  code snipet 5 - Menggunakan INTEGER PRIMARY KEY
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE players (
    id INTEGER PRIMARY KEY,
    name TEXT,
    score INTEGER
  )
""") 

cur.execute("""
  INSERT INTO players (name, score) 
  VALUES ('Andi', 100), ('Budi', 85)
""")

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
[(1, 'Andi', 100), (2, 'Budi', 85)] 
```
**Penjelasan:** Membuat tabel players dengan kolom id sebagai INTEGER PRIMARY KEY. SQLite memberikan nomor ID secara otomatis untuk setiap baris yang ditambahkan.

## Security and Privacy

Tidak ada.

## Technical Summary
- CREATE TABLE digunakan untuk membuat tabel baru.
- Nama kolom dan tipe datanya ditentukan saat tabel dibuat.
- SQLite menyediakan tipe data seperti TEXT, INTEGER, dan REAL.
- sqlite_master dapat digunakan untuk melihat nama tabel dalam database.
- IF NOT EXISTS mencegah kesalahan ketika tabel sudah tersedia.
- INTEGER PRIMARY KEY memberikan identitas unik pada setiap baris secara otomatis.


## Spesifications

- Pernyataan utama: CREATE TAB
- Tipe data yang dibahas: TEXT, INTEGER, dan REAL.
- Pemeriksaan tabel: sqlite_master.
- Pencegahan pembuatan tabel berulang: IF NOT EXISTS.
- Identitas unik baris: INTEGER PRIMARY KEY.

## Compability

| Teknologi / Komponen | Hubungan dengan Selection Sort | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menjalankan perintah SQL melalui modul SQLite. |
| sqlite3 | Modul bawaan python | Digunakan untuk menghubungkan Python dengan database SQLite. |
| sqlite3.connect | Fungsi model SQLite | Digunakan untuk membuat koneksi ke database SQLite. |
| cursor() | Metode koneksi | Digunakan untuk membuat cursor yang menjalankan perintah SQL. |
| execute() | Metode cursor | Digunakan untuk menjalankan pernyataan SQL, termasuk CREATE TABLE. |
| CREATE TABLE | Pernyataan SQL | Digunakan untuk membuat tabel baru beserta kolom-kolomnya. |
| TEXT, INTEGER dan REAL | Tipe data SQLite | Digunakan untuk menentukan jenis nilai yang disimpan dalam kolom. |
| sqlite_master | Tabel sistem SQLite | Digunakan untuk memeriksa nama tabel yang tersedia dalam database. |
| IF NOT EXISTS | Klausa SQL | Mencegah kesalahan ketika tabel yang akan dibuat sudah tersedia. |
| INTEGER PRIMARY KEY | Penentu identitas unik | Digunakan untuk memberikan identitas unik pada setiap baris; SQLite dapat mengisi nomor secara otomatis. |
| INSERT INTO | Pernyataan SQL | Digunakan untuk memasukkan data ke dalam tabel yang telah dibuat. |
| commit() | Metode koneksi | Digunakan untuk menyimpan perubahan data ke database. |

## Reference 
- W3Schools. (n.d.). Python SQLite create table. https://www.w3schools.com/python/python_sqlite_create_table.asp
- W3Schools. (n.d.). Python sqlite3 module reference. https://www.w3schools.com/python/ref_module_sqlite3.asp
  
