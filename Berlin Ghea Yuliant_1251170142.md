---
Date: 2026-12-27 23:31:00 +0700
Title: Python MySql
Group: My Sql Drop Table
Sorts: 1
Terms: programming
Owner: Berlin Ghea Yuliant
Description: Mempelajari cara menghapus tabel dari database MySQL menggunakan perintah DROP TABLE melalui Python dan MySQL Connector.
---

# General
DROP TABLE digunakan untuk menghapus tabel beserta seluruh data dan struktur di dalamnya dari database MySQL. Perintah ini berbeda dengan DELETE FROM, karena DELETE FROM hanya menghapus isi tabel, sedangkan DROP TABLE menghapus tabelnya sekaligus.

# Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| DROP TABLE | Perintah SQL untuk menghapus tabel dari database. | Menghapus tabel beserta struktur dan seluruh datanya. |
| IF EXISTS | Klausa untuk memeriksa keberadaan tabel sebelum dihapus. | Menghindari error jika tabel tidak ditemukan. |
| execute() | Metode Python untuk menjalankan perintah SQL. | Menjalankan query DROP TABLE. |
| MySQL Connector | Library Python untuk menghubungkan program dengan MySQL. | Menghubungkan Python ke database MySQL. |
| Database | Tempat penyimpanan kumpulan tabel dan data. | Menjadi tempat tabel yang akan dihapus. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengolahan data. | Mencegah penghapusan tabel tanpa izin dan kehilangan data penting. |


# Hapus Tabel
    Contoh 1 : Menghapus tabel customers
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE customers"
mycursor.execute(sql)

print("Tabel customers berhasil dihapus")

    Contoh 2 : Menghapus tabel students
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE students"
mycursor.execute(sql)

print("Tabel students berhasil dihapus")

    Contoh 3 : Menghapus tabel books
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE books"
mycursor.execute(sql)

print("Tabel books berhasil dihapus")

    Contoh 4 : Menghapus tabel products
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE products"
mycursor.execute(sql)

print("Tabel products berhasil dihapus")

    Contoh 5 : Menghapus tabel employyes
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE employees"
mycursor.execute(sql)

print("Tabel employees berhasil dihapus")

# Hapus hanya jika ada
    Contoh 1 : Menghapus tabel customers jika  tersedia
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE IF EXISTS customers"
mycursor.execute(sql)

print("Proses penghapusan selesai")

    Contoh 2 : Menghapus tabel students jika tersedia 
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE IF EXISTS students"
mycursor.execute(sql)

print("Proses penghapusan selesai")

    Contoh 3 : Menghapus tabel books jika tersedia
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE IF EXISTS books"
mycursor.execute(sql)

print("Proses penghapusan selesai")

    Contoh 4 : Menghapus tabel products jika tersedia
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE IF EXISTS products"
mycursor.execute(sql)

print("Proses penghapusan selesai")

    Contoh 5 : Menghapus tabel employess jika tersedia
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DROP TABLE IF EXISTS employees"
mycursor.execute(sql)

print("Proses penghapusan selesai")

# Technical Summary
Perintah DROP TABLE digunakan untuk menghapus tabel dari database MySQL secara permanen. Dalam Python, perintah dijalankan menggunakan execute() melalui MySQL Connector. Klausa IF EXISTS dapat ditambahkan untuk menghindari error ketika tabel yang ingin dihapus tidak tersedia.
# Compatibility
DROP TABLE dapat digunakan melalui Python dengan bantuan MySQL Connector. Perintah ini kompatibel dengan MySQL Server dan dapat dijalankan melalui aplikasi pengelola database seperti MySQL Workbench. Penghapusan tabel juga dapat memengaruhi tabel lain yang memiliki hubungan foreign key.
# References
https://www.w3schools.com/python/python_mysql_drop_table.asp
