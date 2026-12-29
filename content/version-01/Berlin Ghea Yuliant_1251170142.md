---
Date: 2026-12-27 19:34:09 +0700
Title: Python MySql
Group: My Sql Insert
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description: Mempelajari cara menambahkan data baru ke dalam tabel MySQL menggunakan Python dan MySQL Connector.
---

# General
Materi ini membahas cara memasukkan data ke dalam tabel database MySQL melalui program Python. Proses penambahan data menggunakan perintah SQL INSERT INTO yang dijalankan melalui fungsi execute() pada MySQL Connector. Setelah data dimasukkan, fungsi commit() digunakan untuk menyimpan perubahan ke dalam database agar data tidak hilang setelah koneksi ditutup.

# Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| Data Insertion | Proses memasukkan data baru ke dalam tabel. | Menambahkan informasi ke dalam database. |
| INSERT INTO | Perintah SQL untuk memasukkan data. | Menentukan tabel dan kolom tempat data akan ditambahkan. |
| VALUES | Bagian perintah SQL yang berisi nilai data. | Menentukan nilai yang akan dimasukkan ke setiap kolom. |
| execute() | Fungsi pada MySQL Connector untuk menjalankan perintah SQL. | Menjalankan perintah INSERT INTO dari Python. |
| commit() | Fungsi untuk menyimpan perubahan pada database. | Memastikan data yang dimasukkan tersimpan. |
| Security and Privacy | Aspek keamanan dan privasi saat memasukkan data. | Menggunakan parameter query agar data lebih aman dari SQL Injection serta menjaga informasi akun database. |

# Masukkan ke dalam Tabel
    Contoh 1 :  Memasukkan satu data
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

    Contoh 2 : Memasukkan data pelanggan lainnya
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

    Contoh 3 : Memasukkan beberapa data menggunakan executemany()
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

    Contoh 4 : Memasukkan data menggunakan variabel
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

    Contoh 5 : Memasukkan data dengan input pengguna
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

# Sisipkan Beberapa Baris
    Contoh 1 : Memasukkan beberapa data pelanggan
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

    Contoh 2 : Memasukkan data mahasiswa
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

    Contoh 3 : Memasukkan data buku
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

    Contoh 4 : Memasukkan data produk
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

    Contoh 5: Menampilkan jumlah data yang dimasukkan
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

# Dapatkan ID yang Disisipkan
    Contoh 1 : Mendapatkan ID data yang baru dimasukkan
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

    Contoh 2 : Mendapatkan ID pelanggan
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

    Contoh 3 : Menampilkan ID dan nama pelanggan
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

    Contoh 4 : Mendapatkan ID setelah memasukkan data buku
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

    Contoh 5 : Mendapatkan ID terakhir setelah memasukkan beberapa data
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

print("ID terakhir yang dimasukkan:", mycursor.lastrowid)
mydb.close()

# Technical Summary
Python MySQL menggunakan perintah INSERT INTO untuk menambahkan data ke dalam tabel. Fungsi execute() digunakan untuk memasukkan satu data, sedangkan executemany() digunakan untuk memasukkan beberapa data sekaligus. Fungsi commit() diperlukan untuk menyimpan perubahan ke database. Selain itu, lastrowid dapat digunakan untuk mendapatkan ID terakhir yang dihasilkan oleh kolom AUTO_INCREMENT.
# Compatibility
Fitur Insert dapat digunakan bersama Python, MySQL Server, dan MySQL Connector/Python. Python menjalankan perintah untuk memasukkan data, MySQL Connector/Python menghubungkan program dengan database, sedangkan MySQL Server memproses dan menyimpan data tersebut. Data yang dimasukkan juga dapat dilihat melalui aplikasi pengelola database seperti MySQL Workbench.
# References
https://www.w3schools.com/python/python_mysql_insert.asp

