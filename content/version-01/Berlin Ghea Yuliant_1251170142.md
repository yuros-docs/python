---
date: 2026-12-27 17:49:00 +0700
title: python mysql create database
group: python
sorts: 111
terms: programming
owner: Berlin Ghea Yuliant
description: mempelajari cara membuat database baru dan memeriksa keberadaan database mysql menggunakan python.
---

## General
Materi ini membahas cara membuat database MySQL melalui program Python menggunakan MySQL Connector. Pembuatan database dilakukan dengan perintah SQL CREATE DATABASE, sedangkan untuk memeriksa database yang tersedia dapat menggunakan perintah SHOW DATABASES. Selain itu, Python juga dapat mencoba menghubungkan diri ke database tertentu untuk memastikan database tersebut sudah tersedia.

## Attributes

| Attributes | Pengertian | Fungsi |
|---|---|---|
| Database Creation | Proses membuat database baru di MySQL. | Menyediakan tempat untuk menyimpan dan mengelola data. |
| CREATE DATABASE | Perintah SQL untuk membuat database. | Membuat database baru sesuai nama yang ditentukan. |
| SHOW DATABASES | Perintah SQL untuk menampilkan daftar database. | Memeriksa database yang tersedia pada server MySQL. |
| Database Connection | Hubungan antara Python dengan server MySQL. | Memungkinkan Python menjalankan perintah untuk membuat dan memeriksa database. |
| Security and Privacy | Aspek keamanan akun dan akses database. | Melindungi username, password, dan hak akses database agar tidak digunakan oleh pihak yang tidak berwenang. |

## Membuat Basis Data
    Contoh 1 :Membuat database sederhana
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

    Contoh 2 : Membuat database perpustakaan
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

   Contoh 3 : Membuat database mahasiswa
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

    Contoh 4 : Membuat database dengan IF NOT EXISTS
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

    Contoh 5 : Membuat database inventaris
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

## Periksa apakah basis data ada
    Contoh 1 : Menampilkan semua database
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

    Contoh 2 : Menampilkan database menggunakan fetchall()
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

    Contoh 3 : Memeriksa database perpustakaan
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

    Contoh 4 : Memeriksa database mahasiswa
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

    Contoh 5 : Menghitung jumlah database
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

## Cobalah Menghubungkan ke Basis Data
    Contoh 1 : Menghubungkan ke database
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

print("Berhasil terhubung ke database")
mydb.close()

    Contoh 2 : Menghubungkan ke database perpustakaan
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="perpustakaan"
)

print("Database perpustakaan berhasil diakses")
mydb.close()

    Contoh 3 : Menghubungkan ke database mahasiswa
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mahasiswa"
)

print("Database mahasiswa berhasil diakses")
mydb.close()

    Contoh 4 : Menguji koneksi dengan try-except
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

    Contoh 5 : Memeriksa status koneksi database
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

## Technical Summary
Pembuatan database menggunakan Python dilakukan melalui MySQL Connector dengan perintah SQL CREATE DATABASE. Untuk melihat database yang tersedia, digunakan perintah SHOW DATABASES. Sementara itu, fungsi mysql.connector.connect() dapat digunakan untuk mencoba menghubungkan Python ke database yang dituju. Database yang dibuat harus memiliki nama unik agar tidak terjadi kesalahan saat proses pembuatan.
## Compatibility
Fitur ini dapat digunakan bersama Python, MySQL Server, dan MySQL Connector/Python. Python berfungsi menjalankan kode, MySQL Server mengelola database, sedangkan MySQL Connector/Python menjadi penghubung keduanya. Pengguna juga dapat memanfaatkan MySQL Workbench atau phpMyAdmin untuk melihat dan mengelola database yang telah dibuat.
## References
https://www.w3schools.com/python/python_mysql_create_db.asp

