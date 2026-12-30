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

### Code snippet 1: data siswa

sql = "DELETE FROM customers WHERE name = %s"
nama = ("John",)

mycursor.execute(sql, nama)

Output:

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 3: kondisi alamat tertentu

#### Menghapus data dengan kondisi alamat tertentu

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 50000)")

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = 'Park Lane 38'"

#### Menambahkan jumlah peminjaman buku

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan alamat tertentu dengan parameter

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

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
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.executemany("INSERT INTO buku VALUES (?, ?)", [
    ("Novel", 50000), ("Komik", 20000), ("Kamus", 25000)
])

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = 'Peter'"

mycursor.execute(sql)

### Code snippet 3: data barang

#### Mengubah stok barang

print(mycursor.rowcount, "record(s) deleted")
```

#### Menghapus data berdasarkan alamat menggunakan input

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")
cur.execute("INSERT INTO barang VALUES ('Buku', 50)")

mycursor = mydb.cursor()

alamat = input("Masukkan alamat: ")

sql = "DELETE FROM customers WHERE address = %s"

mycursor.execute(sql, (alamat,))

cur.execute("SELECT * FROM barang")
print(cur.fetchall())
```

print(mycursor.rowcount, "record(s) deleted")
```

### Code snippet 5: menghapus berdasarkan nama dan alamat

#### Menghapus data berdasarkan nama dan alamat

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")

cur.execute("UPDATE barang SET stok = stok + 5 WHERE nama = 'Pensil'")

cur.execute("SELECT * FROM barang")
print(cur.fetchall())
```

Output:

```text
[('Pensil', 25)]
```

#### Menghitung data berubah: stok di bawah 15

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.executemany("INSERT INTO barang VALUES (?, ?)", [
    ("Pensil", 10), ("Buku", 50), ("Pulpen", 12)
])

cur.execute("UPDATE barang SET stok = 20 WHERE stok < 15")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 4: data anggota dan tabungan

#### Mengubah umur anggota

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Andi', 18)")
cur.execute("INSERT INTO anggota VALUES ('Rina', 20)")

cur.execute("UPDATE anggota SET umur = 19 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())
```

Output:

```text
[('Andi', 19), ('Rina', 20)]
```

#### Mengubah umur anggota dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Dina', 18)")

nama = "Dina"
umur = 19

cur.execute("UPDATE anggota SET umur = ? WHERE nama = ?", (umur, nama))

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())
```

Output:

```text
[('Dina', 19)]
```

#### Menambahkan saldo tabungan

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE tabungan (nama TEXT, saldo INTEGER)")
cur.execute("INSERT INTO tabungan VALUES ('Dina', 100000)")

cur.execute("UPDATE tabungan SET saldo = saldo + 50000 WHERE nama = 'Dina'")

cur.execute("SELECT * FROM tabungan")
print(cur.fetchall())
```

Output:

```text
[('Dina', 150000)]
```

#### Menghitung data berubah: umur di bawah 20 tahun

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.executemany("INSERT INTO anggota VALUES (?, ?)", [
    ("Andi", 18), ("Rina", 22), ("Doni", 19)
])

cur.execute("UPDATE anggota SET umur = 20 WHERE umur < 20")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 5: data koleksi dan pemain

#### Mengubah tahun terbit buku

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")
cur.execute("INSERT INTO koleksi VALUES ('Hujan', 2016)")

cur.execute("UPDATE koleksi SET tahun = 2015 WHERE judul = 'Bumi'")

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())
```

Output:

```text
[('Bumi', 2015), ('Hujan', 2016)]
```

#### Mengubah tahun terbit dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")

judul = "Bumi"
tahun = 2018

cur.execute("UPDATE koleksi SET tahun = ? WHERE judul = ?", (tahun, judul))

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())
```

Output:

```text
[('Bumi', 2018)]
```

#### Menambahkan poin permainan

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.execute("INSERT INTO pemain VALUES ('Andi', 50)")

cur.execute("UPDATE pemain SET skor = skor + 20 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM pemain")
print(cur.fetchall())
```

Output:

```text
[('Andi', 70)]
```

#### Menghitung data berubah: skor di bawah 100

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.executemany("INSERT INTO pemain VALUES (?, ?)", [
    ("Andi", 80), ("Rani", 120), ("Doni", 90)
])

cur.execute("UPDATE pemain SET skor = skor + 10 WHERE skor < 100")

print(cur.rowcount, "data berhasil diubah")
```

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
