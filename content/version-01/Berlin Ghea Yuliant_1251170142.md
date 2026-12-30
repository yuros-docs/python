---
date: 2026-12-27T17:49:00+07:00
title: "python mysql create database"
group: "python"
sorts: 111
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara membuat database baru dan memeriksa keberadaan database MySQL menggunakan Python."
---

## General

Materi ini membahas cara membuat database MySQL melalui program Python menggunakan MySQL Connector. Pembuatan database dilakukan dengan perintah SQL CREATE DATABASE, sedangkan untuk memeriksa database yang tersedia dapat menggunakan perintah SHOW DATABASES. Selain itu, Python juga dapat mencoba menghubungkan diri ke database tertentu untuk memastikan database tersebut sudah tersedia.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Database Creation | Proses membuat database baru di MySQL. | Menyediakan tempat untuk menyimpan dan mengelola data. |
| CREATE DATABASE | Perintah SQL untuk membuat database. | Membuat database baru sesuai nama yang ditentukan. |
| SHOW DATABASES | Perintah SQL untuk menampilkan daftar database. | Memeriksa database yang tersedia pada server MySQL. |
| Database Connection | Hubungan antara Python dengan server MySQL. | Memungkinkan Python menjalankan perintah untuk membuat dan memeriksa database. |
| Security and Privacy | Aspek keamanan akun dan akses database. | Melindungi username, password, dan hak akses database agar tidak digunakan oleh pihak yang tidak berwenang. |

## Example

Setiap snippet berisi tiga langkah: membuat database, memeriksa daftar database, dan menghubungkan ke database. Ganti `yourusername` dan `yourpassword` dengan akun MySQL milik sendiri.

### Code snippet 1: database dasar

#### Membuat database sederhana

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("CREATE DATABASE mydatabase")

print("Database berhasil dibuat")
mydb.close()
```

#### Menampilkan semua database

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW DATABASES")

for database in mycursor:
    print(database)

mydb.close()
```

#### Menghubungkan ke database

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

print("Berhasil terhubung ke database")
mydb.close()
```

### Code snippet 2: database perpustakaan

#### Membuat database perpustakaan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("CREATE DATABASE perpustakaan")

print("Database perpustakaan berhasil dibuat")
mydb.close()
```

#### Memeriksa database perpustakaan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW DATABASES")

for database in mycursor:
    if database[0] == "perpustakaan":
        print("Database perpustakaan ditemukan")

mydb.close()
```

#### Menghubungkan ke database perpustakaan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="perpustakaan"
)

print("Database perpustakaan berhasil diakses")
mydb.close()
```

### Code snippet 3: database mahasiswa

#### Membuat database mahasiswa

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("CREATE DATABASE mahasiswa")

print("Database mahasiswa berhasil dibuat")
mydb.close()
```

#### Memeriksa database mahasiswa

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW DATABASES")

daftar_database = [db[0] for db in mycursor.fetchall()]

if "mahasiswa" in daftar_database:
    print("Database mahasiswa tersedia")
else:
    print("Database mahasiswa tidak ditemukan")

mydb.close()
```

#### Menghubungkan ke database mahasiswa

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mahasiswa"
)

print("Database mahasiswa berhasil diakses")
mydb.close()
```

### Code snippet 4: penanganan kondisi dan error

#### Membuat database dengan IF NOT EXISTS

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("CREATE DATABASE IF NOT EXISTS akademik")

print("Database akademik tersedia")
mydb.close()
```

#### Menampilkan database menggunakan fetchall()

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW DATABASES")

hasil = mycursor.fetchall()

for database in hasil:
    print(database[0])

mydb.close()
```

#### Menguji koneksi dengan try-except

```python
import mysql.connector

try:
    mydb = mysql.connector.connect(
        host="localhost",
        user="yourusername",
        password="yourpassword",
        database="mydatabase"
    )

    print("Koneksi database berhasil")
    mydb.close()

except mysql.connector.Error as error:
    print("Koneksi gagal:", error)
```

### Code snippet 5: database inventaris dan pemeriksaan

#### Membuat database inventaris

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("CREATE DATABASE inventaris")

print("Database inventaris berhasil dibuat")
mydb.close()
```

#### Menghitung jumlah database

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword"
)

mycursor = mydb.cursor()
mycursor.execute("SHOW DATABASES")

daftar_database = mycursor.fetchall()

print("Jumlah database:", len(daftar_database))

mydb.close()
```

#### Memeriksa status koneksi database

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

if mydb.is_connected():
    print("Database berhasil terhubung")
else:
    print("Database tidak terhubung")

mydb.close()
```

## Security and Privacy

- Jangan menyimpan password langsung di dalam kode yang dibagikan. Gunakan variabel lingkungan atau file konfigurasi terpisah.
- Berikan hak CREATE hanya kepada akun yang memang memerlukannya.
- Jangan membuat nama database langsung dari input pengguna tanpa validasi.

## Technical Summary

Pembuatan database menggunakan Python dilakukan melalui MySQL Connector dengan perintah SQL CREATE DATABASE. Untuk melihat database yang tersedia, digunakan perintah SHOW DATABASES. Fungsi mysql.connector.connect() dapat digunakan untuk mencoba menghubungkan Python ke database yang dituju. Nama database harus unik. Menjalankan CREATE DATABASE dengan nama yang sudah ada akan menghasilkan error, kecuali menggunakan IF NOT EXISTS.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif dan akun dengan hak membuat database

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan kode program. |
| MySQL Server | Didukung | Mengelola database. |
| MySQL Connector/Python | Didukung | Penghubung Python dan MySQL. |
| MySQL Workbench | Didukung | Melihat dan mengelola database. |
| phpMyAdmin | Didukung | Melihat dan mengelola database melalui browser. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *CREATE DATABASE statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/create-database.html
- W3Schools. (n.d.). *Python MySQL create database*. https://www.w3schools.com/python/python_mysql_create_db.asp
