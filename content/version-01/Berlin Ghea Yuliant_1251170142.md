---
date: 2026-12-27 17:04:00 +0700
title: python mysql create table
group: python
sorts: 112
terms: programming
owner: Berlin Ghea Yuliant
description: Mempelajari cara membuat tabel baru di dalam database MySQL menggunakan Python dan MySQL Connector.
---

## General
Materi ini membahas cara membuat tabel pada database MySQL menggunakan Python. Pembuatan tabel dilakukan dengan perintah SQL CREATE TABLE melalui fungsi execute() pada MySQL Connector. Tabel digunakan untuk menyimpan data dalam bentuk baris dan kolom. Setiap kolom dapat memiliki nama dan tipe data tertentu, serta dapat dilengkapi dengan aturan seperti PRIMARY KEY untuk menentukan identitas unik setiap data.

## Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| Table Creation | Proses membuat tabel baru dalam database. | Menyediakan struktur untuk menyimpan data. |
| CREATE TABLE | Perintah SQL untuk membuat tabel. | Membuat tabel beserta kolom-kolomnya. |
| Columns | Bagian tabel yang berisi nama dan tipe data. | Menentukan jenis informasi yang dapat disimpan. |
| Data Types | Jenis data yang digunakan pada setiap kolom. | Mengatur bentuk data, seperti teks, angka, dan tanggal. |
| PRIMARY KEY | Kunci utama yang memiliki nilai unik pada setiap baris. | Membedakan setiap data dalam tabel. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengelolaan tabel. | Mengatur hak akses agar data hanya dapat dikelola oleh pengguna yang berwenang. |

## Membuat Tabel
    Contoh 1 : Membuat tabel customers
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

    Contoh 2 : Membuat tabel students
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

    Contoh 3 : Membuat tabel books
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

    Contoh 4 : Membuat tabel employees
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

    Contoh 5 : Membuat tabel dengan IF NOT EXISTS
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

## Check if Table Exists
    Contoh 1 : Menampilkan semua tabel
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

    Contoh 2 : Menampilkan tabel menggunakan fetchall()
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

    Contoh 3 : Memeriksa tabel customers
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

    Contoh 4 : Memeriksa keberadaan tabel students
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

    Contoh 5 : Menghitung jumlah tabel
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

# Kunci Utama
    Contoh 1 : Membuat tabel dengan Primary Key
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

    Contoh 2 : Membuat Primary Key pada tabel students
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

    Contoh 3 : Membuat Primary Key dengan nama constraint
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

    Contoh 4 : Menambahkan Primary Key pada tabel yang sudah ada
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

    Contoh 5 : Menambahkan Primary Key pada tabel products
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

## Technical Summary
Pembuatan tabel menggunakan Python dilakukan melalui MySQL Connector dengan perintah SQL CREATE TABLE. Setiap tabel dapat memiliki beberapa kolom dengan tipe data yang berbeda, seperti VARCHAR untuk teks dan INT untuk angka. Untuk menentukan identitas unik setiap baris, dapat digunakan PRIMARY KEY dan AUTO_INCREMENT. Jika ingin memeriksa tabel yang tersedia, gunakan SHOW TABLES, sedangkan ALTER TABLE digunakan untuk mengubah struktur tabel yang sudah ada.
## Compatibility
Fitur Create Table dapat digunakan bersama Python, MySQL Server, dan MySQL Connector/Python. Python berfungsi menjalankan perintah, MySQL Connector/Python menghubungkan program dengan database, sedangkan MySQL Server memproses dan menyimpan struktur tabel. Tabel yang dibuat juga dapat dilihat dan dikelola melalui aplikasi seperti MySQL Workbench.
## References
https://www.w3schools.com/python/python_mysql_create_table.asp
