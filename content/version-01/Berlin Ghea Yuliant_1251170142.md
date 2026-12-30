---
date: 2026-12-27T17:04:00+07:00
title: "python mysql create table"
group: "python"
sorts: 112
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara membuat tabel baru di dalam database MySQL menggunakan Python dan MySQL Connector."
---

## General

Materi ini membahas cara membuat tabel pada database MySQL menggunakan Python. Pembuatan tabel dilakukan dengan perintah SQL CREATE TABLE melalui fungsi execute() pada MySQL Connector. Tabel digunakan untuk menyimpan data dalam bentuk baris dan kolom. Setiap kolom dapat memiliki nama dan tipe data tertentu, serta dapat dilengkapi dengan aturan seperti PRIMARY KEY untuk menentukan identitas unik setiap data.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Table Creation | Proses membuat tabel baru dalam database. | Menyediakan struktur untuk menyimpan data. |
| CREATE TABLE | Perintah SQL untuk membuat tabel. | Membuat tabel beserta kolom-kolomnya. |
| Columns | Bagian tabel yang berisi nama dan tipe data. | Menentukan jenis informasi yang dapat disimpan. |
| Data Types | Jenis data yang digunakan pada setiap kolom. | Mengatur bentuk data, seperti teks, angka, dan tanggal. |
| PRIMARY KEY | Kunci utama yang memiliki nilai unik pada setiap baris. | Membedakan setiap data dalam tabel. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengelolaan tabel. | Mengatur hak akses agar data hanya dapat dikelola oleh pengguna yang berwenang. |

## Example

Setiap snippet berisi pembuatan tabel, pemeriksaan tabel, dan penerapan Primary Key. Contoh Primary Key memakai nama tabel yang sama dengan contoh pembuatan tabel. Karena itu, hapus dulu tabel lama (`DROP TABLE nama_tabel`) atau gunakan database latihan lain sebelum menjalankannya. `DROP TABLE` menghapus tabel beserta seluruh datanya.

### Code snippet 1: tabel customers

#### Membuat tabel customers

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE customers (
    name VARCHAR(255),
    address VARCHAR(255)
)
""")

print("Tabel customers berhasil dibuat")
mydb.close()
```

#### Memeriksa tabel customers

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW TABLES")

for tabel in mycursor:
    if tabel[0] == "customers":
        print("Tabel customers ditemukan")

mydb.close()
```

#### Membuat tabel customers dengan Primary Key

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    address VARCHAR(255)
)
""")

print("Tabel dengan Primary Key berhasil dibuat")
mydb.close()
```

### Code snippet 2: tabel students

#### Membuat tabel students

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE students (
    id INT,
    name VARCHAR(100),
    age INT
)
""")

print("Tabel students berhasil dibuat")
mydb.close()
```

#### Memeriksa keberadaan tabel students

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW TABLES")

daftar_tabel = [tabel[0] for tabel in mycursor.fetchall()]

if "students" in daftar_tabel:
    print("Tabel students tersedia")
else:
    print("Tabel students tidak ditemukan")

mydb.close()
```

#### Membuat Primary Key pada tabel students

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT
)
""")

print("Primary Key pada tabel students berhasil dibuat")
mydb.close()
```

### Code snippet 3: tabel books

#### Membuat tabel books

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE books (
    id INT,
    title VARCHAR(200),
    author VARCHAR(100)
)
""")

print("Tabel books berhasil dibuat")
mydb.close()
```

#### Menampilkan semua tabel

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW TABLES")

for tabel in mycursor:
    print(tabel)

mydb.close()
```

#### Membuat Primary Key dengan nama constraint

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE books (
    id INT AUTO_INCREMENT,
    title VARCHAR(200),
    author VARCHAR(100),
    CONSTRAINT pk_books PRIMARY KEY (id)
)
""")

print("Primary Key berhasil dibuat")
mydb.close()
```

### Code snippet 4: tabel employees

#### Membuat tabel employees

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE employees (
    id INT,
    name VARCHAR(100),
    position VARCHAR(100),
    salary INT
)
""")

print("Tabel employees berhasil dibuat")
mydb.close()
```

#### Menampilkan tabel menggunakan fetchall()

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW TABLES")

hasil = mycursor.fetchall()

for tabel in hasil:
    print(tabel[0])

mydb.close()
```

#### Menambahkan Primary Key pada tabel yang sudah ada

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE employees (
    name VARCHAR(100),
    position VARCHAR(100)
)
""")

mycursor.execute("""
ALTER TABLE employees
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY
""")

print("Primary Key berhasil ditambahkan")
mydb.close()
```

### Code snippet 5: tabel products

#### Membuat tabel dengan IF NOT EXISTS

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE IF NOT EXISTS products (
    id INT,
    product_name VARCHAR(100),
    price INT
)
""")

print("Tabel products tersedia")
mydb.close()
```

#### Menghitung jumlah tabel

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW TABLES")

daftar_tabel = mycursor.fetchall()

print("Jumlah tabel:", len(daftar_tabel))

mydb.close()
```

#### Menambahkan Primary Key pada tabel products

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("""
CREATE TABLE products (
    product_name VARCHAR(100),
    price INT
)
""")

mycursor.execute("""
ALTER TABLE products
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY
""")

print("Primary Key tabel products berhasil ditambahkan")
mydb.close()
```

## Security and Privacy

- Jangan menyimpan password langsung di dalam kode yang dibagikan. Gunakan variabel lingkungan atau file konfigurasi terpisah.
- Berikan hak CREATE, ALTER, dan DROP hanya kepada akun yang memerlukannya.
- Cadangkan data sebelum mengubah struktur atau menghapus tabel.

## Technical Summary

Pembuatan tabel menggunakan Python dilakukan melalui MySQL Connector dengan perintah SQL CREATE TABLE. Setiap tabel dapat memiliki beberapa kolom dengan tipe data yang berbeda, seperti VARCHAR untuk teks dan INT untuk angka. Untuk menentukan identitas unik setiap baris, dapat digunakan PRIMARY KEY dan AUTO_INCREMENT. Untuk memeriksa tabel yang tersedia digunakan SHOW TABLES, sedangkan ALTER TABLE digunakan untuk mengubah struktur tabel yang sudah ada.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif dan database `mydatabase`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan perintah. |
| MySQL Connector/Python | Didukung | Menghubungkan program dengan database. |
| MySQL Server | Didukung | Memproses dan menyimpan struktur tabel. |
| MySQL Workbench | Didukung | Melihat dan mengelola tabel. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *CREATE TABLE statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/create-table.html
- W3Schools. (n.d.). *Python MySQL create table*. https://www.w3schools.com/python/python_mysql_create_table.asp
