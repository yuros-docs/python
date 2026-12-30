---
date: 2026-12-27T20:04:00+07:00
title: "python mysql select from"
group: "python"
sorts: 114
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara mengambil dan menampilkan data dari tabel MySQL menggunakan Python dan MySQL Connector."
---

## General

Materi ini membahas cara mengambil data yang tersimpan dalam tabel database MySQL menggunakan Python. Proses pengambilan data dilakukan dengan perintah SQL SELECT melalui fungsi execute() pada MySQL Connector. Hasil pencarian dapat ditampilkan menggunakan fetchall() untuk mengambil seluruh baris data atau fetchone() untuk mengambil satu baris data. Pengguna juga dapat memilih kolom tertentu sesuai kebutuhan.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Data Selection | Proses mengambil data dari tabel database. | Menampilkan data yang tersimpan dalam tabel. |
| SELECT | Perintah SQL untuk mengambil data. | Memilih data dari satu atau beberapa kolom tabel. |
| SELECT * | Perintah untuk mengambil seluruh kolom dalam tabel. | Menampilkan semua kolom dari data yang dipilih. |
| fetchall() | Metode untuk mengambil seluruh baris hasil query. | Mengambil semua data yang sesuai dengan perintah SELECT. |
| fetchone() | Metode untuk mengambil satu baris hasil query. | Mengambil satu data dari hasil pencarian. |
| execute() | Fungsi untuk menjalankan perintah SQL melalui Python. | Menjalankan query SELECT pada database. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengambilan data. | Membatasi pengambilan data sesuai kebutuhan dan menggunakan parameter query untuk menghindari SQL Injection. |

## Example

Contoh memakai tabel `customers` dengan kolom `name` dan `address` yang sudah berisi data. Jika setelah fetchone() masih ada baris tersisa dan akan menjalankan query lain, gunakan `mydb.cursor(buffered=True)`.

### Code snippet 1: seluruh data dan kolom

#### Menampilkan seluruh data pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers")

myresult = mycursor.fetchall()

for data in myresult:
    print(data)

mydb.close()
```

#### Menampilkan kolom nama dan alamat

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name, address FROM customers")

hasil = mycursor.fetchall()

for data in hasil:
    print(data)

mydb.close()
```

#### Mengambil satu baris data

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers")

myresult = mycursor.fetchone()

print(myresult)

mydb.close()
```

### Code snippet 2: variabel dan kolom nama

#### Menampilkan data menggunakan variabel

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

query = "SELECT * FROM customers"
mycursor.execute(query)

hasil = mycursor.fetchall()

for data in hasil:
    print(data)

mydb.close()
```

#### Menampilkan kolom nama saja

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name FROM customers")

hasil = mycursor.fetchall()

for data in hasil:
    print(data[0])

mydb.close()
```

#### Mengambil satu nama pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name FROM customers")

hasil = mycursor.fetchone()

if hasil:
    print("Nama pelanggan:", hasil[0])
else:
    print("Data tidak ditemukan")

mydb.close()
```

### Code snippet 3: perulangan dan kolom alamat

#### Menampilkan data menggunakan perulangan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers")

for data in mycursor.fetchall():
    print("Data pelanggan:", data)

mydb.close()
```

#### Menampilkan kolom alamat saja

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT address FROM customers")

hasil = mycursor.fetchall()

for data in hasil:
    print(data[0])

mydb.close()
```

#### Mengambil satu alamat pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT address FROM customers")

hasil = mycursor.fetchone()

if hasil:
    print("Alamat:", hasil[0])
else:
    print("Data tidak ditemukan")

mydb.close()
```

### Code snippet 4: format tampilan dan variabel query

#### Menampilkan data dengan format tertentu

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name, address FROM customers")

hasil = mycursor.fetchall()

for data in hasil:
    print("Nama:", data[0])
    print("Alamat:", data[1])
    print("----------------")

mydb.close()
```

#### Menggunakan variabel query

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

query = "SELECT name, address FROM customers"
mycursor.execute(query)

for data in mycursor.fetchall():
    print("Nama dan alamat:", data)

mydb.close()
```

#### Menampilkan nama dan alamat dari satu baris

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name, address FROM customers")

hasil = mycursor.fetchone()

if hasil:
    print("Nama:", hasil[0])
    print("Alamat:", hasil[1])
else:
    print("Data tidak ditemukan")

mydb.close()
```

### Code snippet 5: jumlah data dan daftar nama

#### Menghitung jumlah data pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers")

hasil = mycursor.fetchall()

print("Jumlah data pelanggan:", len(hasil))

mydb.close()
```

#### Menampilkan nama pelanggan dalam daftar

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT name FROM customers")

daftar_nama = mycursor.fetchall()

for nama in daftar_nama:
    print("Nama pelanggan:", nama[0])

mydb.close()
```

#### Mengambil data satu per satu

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()
mycursor.execute("SELECT * FROM customers")

data1 = mycursor.fetchone()
data2 = mycursor.fetchone()

print("Data pertama:", data1)
print("Data kedua:", data2)

mydb.close()
```

## Security and Privacy

- Ambil hanya kolom yang diperlukan, terutama jika tabel berisi data pribadi.
- Jika query memakai input pengguna, gunakan parameter %s.
- Berikan hak SELECT saja kepada akun yang hanya perlu membaca data.
- Jangan menyimpan password database langsung di dalam kode yang dibagikan.

## Technical Summary

Pengambilan data menggunakan Python dilakukan dengan perintah SQL SELECT. Metode fetchall() digunakan untuk mengambil seluruh baris hasil query, sedangkan fetchone() digunakan untuk mengambil satu baris data. Pengguna juga dapat menentukan kolom tertentu agar hanya data yang dibutuhkan saja yang ditampilkan.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif, database `mydatabase`, dan tabel `customers`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan perintah pengambilan data. |
| MySQL Connector/Python | Didukung | Menghubungkan program dengan database. |
| MySQL Server | Didukung | Memproses query dan mengembalikan hasil. |
| MySQL Workbench | Didukung | Memeriksa data yang diambil. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *SELECT statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/select.html
- W3Schools. (n.d.). *Python MySQL select from*. https://www.w3schools.com/python/python_mysql_select.asp
