| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python SQLite - Intro |
| Group | Python |
| Sorts | 1 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python SQLite - Intro on W3Schools website page. |

## General
SQLite adalah sistem manajemen basis data yang digunakan untuk menyimpan dan mengelola data. SQLite menyimpan seluruh database dalam satu file dan dapat digunakan langsung melalui Python menggunakan modul sqlite3. 

Python sudah menyediakan modul sqlite3, sehingga tidak perlu memasang perangkat lunak tambahan untuk mulai menggunakan SQLite. 

**Cara kerja:** 
1. Impor modul sqlite3.
2. Hubungkan Python dengan database menggunakan sqlite3.connect().
3. Buat cursor menggunakan con.cursor().
4. Jalankan perintah SQL menggunakan cur.execute().
5. Simpan perubahan menggunakan con.commit().
6. Ambil data menggunakan cur.fetchall().

## Attribute
- SQLite: Sistem basis data yang menyimpan data dalam satu file.
- sqlite3: Modul Python yang menyediakan antarmuka untuk menggunakan SQLite.
- Connection: Objek yang digunakan untuk menghubungkan program Python dengan database.
- Cursor: Objek yang digunakan untuk menjalankan perintah SQL.
- Execute: Metode untuk menjalankan perintah SQL.
- Commit: Metode untuk menyimpan perubahan pada database.
- Fetchall: Metode untuk mengambil seluruh baris hasil query.

## Example

###  code snipet 1 - Membuat Database dan Menampilkan Data Pemain
```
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
**Output:**
```
[('Emil', 120)]
```
**Penjelasan:** Program membuat database sementara, membuat tabel players, memasukkan data pemain, kemudian menampilkan seluruh data menggunakan SELECT.

###  code snipet 2 - Menyimpan Data Siswa 
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE students
  (name TEXT, age INTEGER)
""") 

cur.execute("""
  INSERT INTO students
  VALUES ('Andi', 17)
""")

con.commit()

cur.execute("SELECT * FROM students")
print(cur.fetchall())
```
**Output:**
```
[('Andi', 17)]
```
**Penjelasan:** Program membuat tabel students, menyimpan nama dan usia siswa, kemudian mengambil data yang telah dimasukkan.

###  code snipet 3 - Menyimpan Data Buku
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE books
  (title TEXT, year INTEGER)
""") 

cur.execute("""
  INSERT INTO books
  VALUES ('Python Dasar', 2025)
""")

con.commit()

cur.execute("SELECT * FROM books")
print(cur.fetchall())
```
**Output:**
```
[('Python Dasar', 2025)]
```
**Penjelasan:** Program membuat tabel books untuk menyimpan judul dan tahun terbit buki, kemudian menampilkan data tersebut.

###  code snipet 4 - Menyimpan Data Barang
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE products
  (name TEXT, price INTEGER)
""") 

cur.execute("""
  INSERT INTO products
  VALUES ('Keyboard', 150000)
""")

con.commit()

cur.execute("SELECT * FROM products")
print(cur.fetchall())
```
**Output:**
```
[('Keyboard', 150000)]
```
**Penjelasan:** Program menyimpan nama dan harga baranv ke dalam tabel products, kemudian mengambil seluruh data dari tabel.

###  code snipet 5 - Menyimpan Data Karyawan
```
import sqlite3

con = sqlite3.connect(":memory:") 
cur = con.cursor()

cur.execute("""
  CREATE TABLE employees
  (name TEXT, salary INTEGER)
""") 

cur.execute("""
  INSERT INTO employees
  VALUES ('Budi', 5000000)
""")

con.commit()

cur.execute("SELECT * FROM employees")
print(cur.fetchall())
```
**Output:**
```
[('Budi', 5000000)]
```
**Penjelasan:** Program membuat tabel employees, memasukkan nama dan gaki karyawan, kemudian menampilkan data yang tersimpan.

## Security and Privacy

Tidak ada.

## Technical Summary
SQLite dapat digunakan melalui modul sqlite3 pada Python. 

Beberapa fungsi dan metode yang digunakan: 
- import sqlite3 mengimpor modul SQLite.
- sqlite3.connect() membuka koneksi ke database.
- con.cursor() membuat objek cursor untuk menjalankan perintah SQL.
- cur.execute() menjalankan perintah SQL.
- con.commit() menyimpan perubahan pada database.
- cur.fetchall() mengambil seluruh baris hasil query.

SQLite juga menyediakan database sementara menggunakan ":memory:". Database tersebut disimpan di memori dan akan hilang ketika program berakhir.

Jika ingin menyimpan data secara permanen, gunakan nama file database, misalnya game.db.


## Spesifications

- Menggunakan modul Python sqlite3.
- Tidak memerlukan database server terpisah.
- Menyimpan database dalam satu file.
- Mendukung perintah SQL untuk mengelola data.
- Dapat menggunakan database sementara dengan ":memory:".
- Mendukung penyimpanan database ke file.

## Compability

Dapat digunakan pada Python yang menyediakan modul bawaan sqlite3. Tidak memerlukan instalasi modul tambahan untuk penggunaan dasar.

## Reference

- W3Schools - Python SQLite Intro
  https://www.w3schools.com/python/python_sqlite.asp
- Python sqlite3 Module Reference
  https://www.w3schools.com/python/ref_module_sqlite3.asp
  