---
date: 2026-12-27T21:30:00+07:00
title: "python mysql where"
group: "python"
sorts: 115
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara mengambil data tertentu dari tabel MySQL berdasarkan kondisi yang ditentukan menggunakan Python dan MySQL Connector."
---

## General

Materi ini membahas cara mengambil data tertentu dari tabel database MySQL menggunakan perintah SQL WHERE melalui Python. Perintah WHERE digunakan untuk menyaring data berdasarkan kondisi tertentu sehingga hanya data yang sesuai dengan kriteria yang ditentukan yang ditampilkan. Kondisi dapat menggunakan operator perbandingan seperti =, >, <, >=, <=, dan !=. Dalam Python, perintah tersebut dijalankan menggunakan fungsi execute() pada MySQL Connector.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| WHERE | Perintah SQL untuk menentukan kondisi pencarian data. | Menampilkan data berdasarkan kriteria tertentu. |
| Condition | Syarat yang digunakan untuk menyaring data. | Menentukan data yang sesuai dengan kebutuhan. |
| Comparison Operators | Operator untuk membandingkan nilai data. | Membantu menentukan kondisi pencarian. |
| AND | Operator logika yang menggabungkan beberapa kondisi. | Menampilkan data jika semua kondisi terpenuhi. |
| OR | Operator logika yang menggabungkan beberapa kondisi. | Menampilkan data jika salah satu kondisi terpenuhi. |
| execute() | Fungsi untuk menjalankan perintah SQL melalui Python. | Menjalankan query WHERE pada database. |
| Security and Privacy | Aspek keamanan dan privasi dalam pencarian data. | Menggunakan parameter query untuk mengurangi risiko SQL Injection dan membatasi akses data sesuai kebutuhan. |

## Example

Contoh memakai tabel `customers` (kolom `name`, `address`) dan `students` (kolom `name`, `age`) yang sudah berisi data.

### Code snippet 1: mencari berdasarkan nama

#### Mencari pelanggan berdasarkan nama

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM customers WHERE name = %s"
val = ("Rani",)

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

### Code snippet 2: mencari berdasarkan alamat

#### Mencari pelanggan berdasarkan alamat

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM customers WHERE address = %s"
val = ("Jakarta",)

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

### Code snippet 3: operator lebih besar dan lebih kecil

#### Mencari data menggunakan operator lebih besar

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM students WHERE age > %s"
val = (20,)

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

#### Mencari data menggunakan operator lebih kecil

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM students WHERE age < %s"
val = (20,)

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

### Code snippet 4: operator tidak sama dengan

#### Mencari data menggunakan operator tidak sama dengan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM customers WHERE address != %s"
val = ("Jakarta",)

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

### Code snippet 5: operator AND dan OR

#### Mencari berdasarkan nama dan alamat dengan AND

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM customers WHERE name = %s AND address = %s"
val = ("Rani", "Jakarta")

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

#### Mencari berdasarkan dua alamat dengan OR

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "SELECT * FROM customers WHERE address = %s OR address = %s"
val = ("Jakarta", "Bogor")

mycursor.execute(sql, val)

for data in mycursor.fetchall():
    print(data)

mydb.close()
```

## Security and Privacy

- Gunakan parameter %s untuk nilai dari pengguna, jangan menggabungkannya langsung ke teks SQL.
- Berikan hak SELECT saja kepada akun yang hanya perlu membaca data.
- Jangan menyimpan password database langsung di dalam kode yang dibagikan.
- Batasi data pribadi yang ditampilkan sesuai kebutuhan.

## Technical Summary

Pengambilan data berdasarkan kondisi menggunakan perintah SQL WHERE melalui MySQL Connector. Kondisi pencarian dapat menggunakan operator perbandingan seperti =, >, <, dan !=, serta operator logika AND dan OR untuk menggabungkan beberapa kondisi. Parameter %s digunakan untuk memasukkan nilai ke dalam query secara lebih aman.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif, database `mydatabase`, serta tabel `customers` dan `students`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan perintah pencarian. |
| MySQL Connector/Python | Didukung | Menghubungkan program dengan database. |
| MySQL Server | Didukung | Memproses kondisi dan mengembalikan data. |
| MySQL Workbench | Didukung | Melihat hasil pencarian. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *SELECT statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/select.html
- W3Schools. (n.d.). *Python MySQL where*. https://www.w3schools.com/python/python_mysql_where.asp
