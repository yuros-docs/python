---
date: 2026-12-27T19:34:09+07:00
title: "python mysql insert"
group: "python"
sorts: 113
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara menambahkan data baru ke dalam tabel MySQL menggunakan Python dan MySQL Connector."
---

## General

Materi ini membahas cara memasukkan data ke dalam tabel database MySQL melalui program Python. Proses penambahan data menggunakan perintah SQL INSERT INTO yang dijalankan melalui fungsi execute() pada MySQL Connector. Setelah data dimasukkan, fungsi commit() digunakan untuk menyimpan perubahan ke dalam database agar data tidak hilang setelah koneksi ditutup.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Data Insertion | Proses memasukkan data baru ke dalam tabel. | Menambahkan informasi ke dalam database. |
| INSERT INTO | Perintah SQL untuk memasukkan data. | Menentukan tabel dan kolom tempat data akan ditambahkan. |
| VALUES | Bagian perintah SQL yang berisi nilai data. | Menentukan nilai yang akan dimasukkan ke setiap kolom. |
| execute() | Fungsi pada MySQL Connector untuk menjalankan perintah SQL. | Menjalankan perintah INSERT INTO dari Python. |
| commit() | Fungsi untuk menyimpan perubahan pada database. | Memastikan data yang dimasukkan tersimpan. |
| Security and Privacy | Aspek keamanan dan privasi saat memasukkan data. | Menggunakan parameter query agar data lebih aman dari SQL Injection serta menjaga informasi akun database. |

## Example

Tabel yang dipakai harus sudah dibuat. Agar `lastrowid` menampilkan ID, tabel `customers` dan `books` harus memiliki kolom `id` dengan AUTO_INCREMENT PRIMARY KEY.

### Code snippet 1: insert satu data dan ID

#### Memasukkan satu data

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = ("Rani", "Jakarta")

mycursor.execute(sql, val)
mydb.commit()

print("Data berhasil ditambahkan")
mydb.close()
```

#### Memasukkan beberapa data pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = [
    ("Peter", "Jakarta"),
    ("Amy", "Bogor"),
    ("Hannah", "Depok")
]

mycursor.executemany(sql, val)
mydb.commit()

print(mycursor.rowcount, "data berhasil ditambahkan")
mydb.close()
```

#### Mendapatkan ID data yang baru dimasukkan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = ("Michelle", "Jakarta")

mycursor.execute(sql, val)
mydb.commit()

print("ID data yang dimasukkan:", mycursor.lastrowid)
mydb.close()
```

### Code snippet 2: insert data pelanggan dan mahasiswa

#### Memasukkan data pelanggan lainnya

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = ("Dimas", "Bogor")

mycursor.execute(sql, val)
mydb.commit()

print("Data Dimas berhasil ditambahkan")
mydb.close()
```

#### Memasukkan data mahasiswa

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO students (name, age) VALUES (%s, %s)"
val = [
    ("Rani", 20),
    ("Dimas", 21),
    ("Salsa", 19)
]

mycursor.executemany(sql, val)
mydb.commit()

print(mycursor.rowcount, "data mahasiswa berhasil ditambahkan")
mydb.close()
```

#### Mendapatkan ID pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = ("Rani", "Bogor")

mycursor.execute(sql, val)
mydb.commit()

id_baru = mycursor.lastrowid

print("ID pelanggan:", id_baru)
mydb.close()
```

### Code snippet 3: executemany() dan data buku

#### Memasukkan beberapa data menggunakan executemany()

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = [
    ("Salsa", "Depok"),
    ("Nayla", "Tangerang"),
    ("Rara", "Bekasi")
]

mycursor.executemany(sql, val)
mydb.commit()

print(mycursor.rowcount, "data berhasil ditambahkan")
mydb.close()
```

#### Memasukkan data buku

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO books (title, author) VALUES (%s, %s)"
val = [
    ("Dasar Pemrograman", "Andi"),
    ("Pengantar Perpustakaan", "Budi"),
    ("Belajar Database", "Citra")
]

mycursor.executemany(sql, val)
mydb.commit()

print(mycursor.rowcount, "data buku berhasil ditambahkan")
mydb.close()
```

#### Menampilkan ID dan nama pelanggan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = ("Dimas", "Depok")

mycursor.execute(sql, val)
mydb.commit()

print("Nama: Dimas")
print("ID:", mycursor.lastrowid)

mydb.close()
```

### Code snippet 4: variabel, data produk, dan ID buku

#### Memasukkan data menggunakan variabel

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

nama = "Andi"
alamat = "Bandung"

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = (nama, alamat)

mycursor.execute(sql, val)
mydb.commit()

print("Data berhasil ditambahkan")
mydb.close()
```

#### Memasukkan data produk

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO products (product_name, price) VALUES (%s, %s)"
val = [
    ("Buku", 25000),
    ("Pulpen", 5000),
    ("Pensil", 3000)
]

mycursor.executemany(sql, val)
mydb.commit()

print(mycursor.rowcount, "data produk berhasil ditambahkan")
mydb.close()
```

#### Mendapatkan ID setelah memasukkan data buku

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO books (title, author) VALUES (%s, %s)"
val = ("Belajar Python", "Andi")

mycursor.execute(sql, val)
mydb.commit()

print("ID buku:", mycursor.lastrowid)
mydb.close()
```

### Code snippet 5: input pengguna dan banyak data

#### Memasukkan data dengan input pengguna

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

nama = input("Masukkan nama: ")
alamat = input("Masukkan alamat: ")

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = (nama, alamat)

mycursor.execute(sql, val)
mydb.commit()

print("Data berhasil disimpan")
mydb.close()
```

#### Menampilkan jumlah data yang dimasukkan

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = [
    ("Nayla", "Tangerang"),
    ("Rara", "Bekasi"),
    ("Andi", "Bandung")
]

mycursor.executemany(sql, val)
mydb.commit()

print("Jumlah data yang dimasukkan:", mycursor.rowcount)
mydb.close()
```

#### Mendapatkan ID pertama setelah memasukkan beberapa data

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "INSERT INTO customers (name, address) VALUES (%s, %s)"
val = [
    ("Salsa", "Tangerang"),
    ("Nayla", "Jakarta"),
    ("Rara", "Bekasi")
]

mycursor.executemany(sql, val)
mydb.commit()

print("ID pertama dari data yang dimasukkan:", mycursor.lastrowid)
mydb.close()
```

## Security and Privacy

- Gunakan parameter %s untuk nilai dari pengguna, jangan menggabungkannya langsung ke teks SQL.
- Jangan menyimpan password database langsung di dalam kode yang dibagikan.
- Validasi input, misalnya pastikan nama dan alamat tidak kosong.
- Kumpulkan hanya data pribadi yang diperlukan dan batasi siapa yang dapat mengaksesnya.

## Technical Summary

Python MySQL menggunakan perintah INSERT INTO untuk menambahkan data ke dalam tabel. Fungsi execute() digunakan untuk memasukkan satu data, sedangkan executemany() digunakan untuk memasukkan beberapa data sekaligus. Fungsi commit() diperlukan untuk menyimpan perubahan ke database. Selain itu, lastrowid dapat digunakan untuk mendapatkan ID yang dihasilkan oleh kolom AUTO_INCREMENT. Pada penambahan banyak baris sekaligus, nilainya adalah ID baris pertama.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif, database `mydatabase`, serta tabel `customers`, `students`, `books`, dan `products`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan perintah untuk memasukkan data. |
| MySQL Connector/Python | Didukung | Menghubungkan program dengan database. |
| MySQL Server | Didukung | Memproses dan menyimpan data. |
| MySQL Workbench | Didukung | Melihat data yang dimasukkan. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *INSERT statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/insert.html
- W3Schools. (n.d.). *Python MySQL insert into table*. https://www.w3schools.com/python/python_mysql_insert.asp
