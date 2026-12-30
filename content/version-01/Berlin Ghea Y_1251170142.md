---
date: 2026-12-27T13:04:00+07:00
title: "python mysql order by"
group: "python"
sorts: 116
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara mengurutkan data dari tabel MySQL berdasarkan kolom tertentu menggunakan perintah ORDER BY."
---

## General

ORDER BY digunakan untuk mengurutkan data yang diambil dari tabel MySQL. Pengurutan dapat dilakukan secara menaik menggunakan ASC atau menurun menggunakan DESC. Jika arah urutan tidak ditentukan, ORDER BY mengurutkan data secara menaik (ASC).

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| ORDER BY | Perintah SQL untuk mengurutkan data berdasarkan kolom tertentu. | Mengatur urutan data yang ditampilkan. |
| ASC | Pengurutan data secara menaik. | Mengurutkan data dari A–Z atau angka terkecil ke terbesar. |
| DESC | Pengurutan data secara menurun. | Mengurutkan data dari Z–A atau angka terbesar ke terkecil. |
| SELECT | Perintah untuk mengambil data dari tabel. | Menentukan data yang akan ditampilkan dan diurutkan. |
| execute() | Metode Python untuk menjalankan perintah SQL. | Menjalankan query ORDER BY. |
| fetchall() | Metode untuk mengambil seluruh hasil query. | Mengambil semua data yang sudah diurutkan. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengolahan data. | Memastikan akses data dibatasi sesuai hak pengguna. |

## Example

### Code snippet 1: berdasarkan nama

#### Mengurutkan berdasarkan nama

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY name")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

#### Mengurutkan nama secara terbalik

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY name DESC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

### Code snippet 2: berdasarkan alamat

#### Mengurutkan berdasarkan alamat

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY address")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

#### Mengurutkan alamat secara terbalik

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY address DESC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

### Code snippet 3: nama dengan ASC dan DESC

#### Mengurutkan berdasarkan nama dengan ASC

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY name ASC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

#### Menampilkan kolom nama dengan urutan DESC

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name FROM customers ORDER BY name DESC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

### Code snippet 4: alamat dengan ASC dan DESC

#### Mengurutkan berdasarkan alamat dengan ASC

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers ORDER BY address ASC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

#### Menampilkan kolom alamat dengan urutan DESC

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT address FROM customers ORDER BY address DESC")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

### Code snippet 5: berdasarkan nama dan alamat

#### Mengurutkan berdasarkan nama dan alamat

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute(
    "SELECT * FROM customers ORDER BY name, address"
)

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

#### Mengurutkan berdasarkan nama dan alamat secara menurun

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute(
    "SELECT * FROM customers ORDER BY name DESC, address DESC"
)

hasil = mycursor.fetchall()

for data in hasil:
    print(data)
```

## Security and Privacy

- Jangan menyimpan password database langsung di dalam kode yang dibagikan. Gunakan variabel lingkungan atau file konfigurasi terpisah.
- Berikan pengguna database hak akses seperlunya, misalnya hanya SELECT untuk membaca data.
- Nama kolom dan arah urutan tidak dapat diisi melalui parameter (%s). Jika berasal dari input pengguna, cocokkan dengan daftar pilihan yang diizinkan:

```python
kolom_diizinkan = {"name", "address"}
if kolom in kolom_diizinkan:
    mycursor.execute(f"SELECT * FROM customers ORDER BY {kolom}")
```

- Tampilkan hanya kolom yang diperlukan, terutama jika tabel berisi data pribadi.

## Technical Summary

Perintah ORDER BY digunakan untuk mengurutkan hasil query MySQL berdasarkan kolom tertentu. Pengurutan dapat menggunakan ASC untuk urutan menaik dan DESC untuk urutan menurun. Dalam Python, perintah dijalankan menggunakan execute() dan hasilnya dapat diambil dengan fetchall().

## Spesifications

- Bahasa pemrograman: Python 3
- Database: MySQL
- Pustaka: MySQL Connector/Python (`pip install mysql-connector-python`)
- Kebutuhan: server MySQL aktif, database `mydatabase`, dan tabel `customers` dengan kolom `name` dan `address`
- Sintaks dasar: `SELECT kolom FROM nama_tabel ORDER BY kolom ASC|DESC;`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Melalui MySQL Connector/Python. |
| Tipe data MySQL | Didukung | Antara lain teks, angka, dan tanggal. |
| SELECT dan WHERE | Didukung | ORDER BY ditulis setelah WHERE. |
| SQLite | Didukung dengan penyesuaian | Klausa ORDER BY serupa, tetapi koneksinya menggunakan modul sqlite3. |
| PostgreSQL | Didukung dengan penyesuaian | Klausa ORDER BY serupa, tetapi memerlukan driver lain. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *SELECT statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/select.html
- W3Schools. (n.d.). *Python MySQL order by*. https://www.w3schools.com/python/python_mysql_orderby.asp
