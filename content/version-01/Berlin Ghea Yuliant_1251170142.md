---
date: 2026-12-27T14:21:03+07:00
title: "python mysql delete from by"
group: "python"
sorts: 117
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Mempelajari cara menghapus data tertentu dari tabel MySQL menggunakan perintah DELETE FROM melalui Python dan MySQL Connector."
---

## General

DELETE FROM digunakan untuk menghapus satu atau beberapa data dari tabel MySQL. Perintah ini dapat digabungkan dengan WHERE agar hanya data yang memenuhi kondisi tertentu yang dihapus. Jika tidak menggunakan WHERE, seluruh data dalam tabel dapat terhapus.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| DELETE FROM | Perintah SQL untuk menghapus data dari tabel. | Menghapus satu atau beberapa data. |
| WHERE | Klausa untuk menentukan kondisi data. | Membatasi data yang akan dihapus. |
| execute() | Metode Python untuk menjalankan perintah SQL. | Menjalankan query DELETE FROM. |
| commit() | Metode untuk menyimpan perubahan ke database. | Memastikan penghapusan data diterapkan. |
| rowcount | Atribut untuk mengetahui jumlah baris yang terpengaruh. | Menampilkan jumlah data yang berhasil dihapus. |
| %s | Placeholder untuk memasukkan nilai ke dalam query. | Membantu mencegah SQL Injection. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengolahan data. | Mengurangi risiko SQL Injection dan mencegah penghapusan data yang tidak diinginkan. |

## Example

Setiap snippet membandingkan nilai yang ditulis langsung di query dengan cara yang lebih aman, yaitu memakai placeholder %s. Gunakan data latihan, karena penghapusan yang sudah di-commit tidak dapat dibatalkan. Jika data sudah terhapus oleh contoh sebelumnya, `rowcount` akan bernilai 0.

### Code snippet 1: menghapus berdasarkan alamat

#### Menghapus data berdasarkan alamat

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = 'Mountain 21'"

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan alamat dengan parameter

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = %s"
adr = ("Yellow Garden 2",)

mycursor.execute(sql, adr)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 2: menghapus berdasarkan nama

#### Menghapus data berdasarkan nama

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

## Attribute

sql = "DELETE FROM customers WHERE name = 'John'"

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan nama dengan parameter

```python
import mysql.connector

### Instalasi MySQL Connector

Sebelum menggunakan MySQL dengan Python, pasang MySQL Connector terlebih dahulu. Buka terminal atau CMD, lalu jalankan:

sql = "DELETE FROM customers WHERE name = %s"
nama = ("John",)

mycursor.execute(sql, nama)

Setelah instalasi selesai, MySQL Connector sudah bisa digunakan dalam program Python. Lima contoh berikut menguji apakah connector terpasang dan dapat terhubung. Contoh 3 sampai 5 memerlukan server MySQL yang sedang berjalan.

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 3: kondisi alamat tertentu

#### Menghapus data dengan kondisi alamat tertentu

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = 'Park Lane 38'"

### Code snippet 2: Memeriksa versi connector

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan alamat tertentu dengan parameter

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = %s"
alamat = ("Park Lane 38",)

mycursor.execute(sql, alamat)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 4: nama lainnya dan input pengguna

#### Menghapus data berdasarkan nama lainnya

```python
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = 'Peter'"

mycursor.execute(sql)

### Code snippet 4: Memeriksa status koneksi

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan alamat menggunakan input

```python
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

mycursor = mydb.cursor()

alamat = input("Masukkan alamat: ")

sql = "DELETE FROM customers WHERE address = %s"

mycursor.execute(sql, (alamat,))

koneksi.close()
```

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 5: menghapus berdasarkan nama dan alamat

#### Menghapus data berdasarkan nama dan alamat

```python
import mysql.connector

try:
    koneksi = mysql.connector.connect(
        host="localhost",
        user="root",
        password=""
    )

    print("Koneksi berhasil")

sql = """
DELETE FROM customers
WHERE name = 'John' AND address = 'Mountain 21'
"""

mycursor.execute(sql)

## Security and Privacy

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan nama dan alamat dengan parameter

```python
import mysql.connector

Python MySQL menggunakan modul mysql.connector untuk menghubungkan program Python dengan server MySQL. Modul ini dapat diinstal melalui perintah pip dan digunakan untuk membuat koneksi serta mengakses database.

sql = "DELETE FROM customers WHERE name = %s AND address = %s"
data = ("John", "Mountain 21")

mycursor.execute(sql, data)

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Bahasa pemrograman yang digunakan. |
| MySQL Server | Didukung | Tempat penyimpanan database. |
| MySQL Connector/Python | Didukung | Penghubung antara Python dan MySQL. |
| MySQL Workbench | Didukung | Membantu mengelola database. |

print(mycursor.rowcount, "record(s) deleted")
```

## Security and Privacy

- Periksa kondisi WHERE sebelum menjalankan DELETE.
- Gunakan placeholder %s untuk nilai dari pengguna guna mencegah SQL Injection.
- Cadangkan data penting sebelum menghapusnya.
- Berikan hak DELETE hanya kepada akun yang memerlukannya.
- Jangan menyimpan password database langsung di dalam kode yang dibagikan.

## Technical Summary

Perintah DELETE FROM digunakan untuk menghapus data dari tabel MySQL berdasarkan kondisi tertentu. Dalam Python, perintah dijalankan menggunakan execute() dan perubahan disimpan menggunakan commit(). Atribut rowcount dapat digunakan untuk mengetahui jumlah data yang terhapus. Penggunaan placeholder %s membantu melindungi query dari SQL Injection.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Kebutuhan: server MySQL aktif, database `mydatabase`, dan tabel `customers`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Menjalankan perintah penghapusan. |
| MySQL Connector/Python | Didukung | Mendukung placeholder %s. |
| MySQL Server | Didukung | Memproses perintah DELETE FROM. |
| Klausa WHERE | Didukung | Menentukan data yang ingin dihapus. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Oracle. (n.d.). *DELETE statement*. MySQL. https://dev.mysql.com/doc/refman/8.4/en/delete.html
- W3Schools. (n.d.). *Python MySQL delete from by*. https://www.w3schools.com/python/python_mysql_delete.asp
