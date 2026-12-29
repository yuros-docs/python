---
Date: 2026-12-27 13:04:00 +0700
Title: Python SQLite
Group: MySql Order By
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description: Mempelajari cara mengurutkan data dari tabel MySQL berdasarkan kolom tertentu menggunakan perintah ORDER BY.
---
# General
ORDER BY digunakan untuk mengurutkan data yang diambil dari tabel MySQL. Pengurutan dapat dilakukan secara menaik menggunakan ASC atau menurun menggunakan DESC. Jika tidak ditentukan, MySQL akan mengurutkan data secara menaik (ASC).

# Attributes

| Attributes | Pengertian | Fungsi |
|---|---|---|
| ORDER BY | Perintah SQL untuk mengurutkan data berdasarkan kolom tertentu. | Mengatur urutan data yang ditampilkan. |
| ASC | Pengurutan data secara menaik. | Mengurutkan data dari A–Z atau angka terkecil ke terbesar. |
| DESC | Pengurutan data secara menurun. | Mengurutkan data dari Z–A atau angka terbesar ke terkecil. |
| SELECT | Perintah untuk mengambil data dari tabel. | Menentukan data yang akan ditampilkan dan diurutkan. |
| execute() | Metode Python untuk menjalankan perintah SQL. | Menjalankan query ORDER BY. |
| fetchall() | Metode untuk mengambil seluruh hasil query. | Menampilkan semua data yang sudah diurutkan. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengolahan data. | Memastikan akses data dibatasi sesuai hak pengguna. |

# Urutkan Hasil
    Contoh 1 : Mengurutkan berdasarkan nama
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

    Contoh 2 : Mengurutkan berdasarkan alamat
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

    Contoh 3 : Mengurutkan berdasarkan nama dengan ASC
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

        Contoh 4 : Mengurutkan berdasarkan nama dengan ASC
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
    
    Contoh 5 : Mengurutkan berdasarkan nama dan alamat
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

# Urutkan Secara Menurum
    Contoh 1 : Mengurutkan nama secara terbalik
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

    Contoh 2 : Mengurutkan alamat secara terbalik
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

    Contoh 3 : Mengurutkan nama dengan DESC secara jelas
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

    Contoh 4 : Mengurutkan alamat dengan DESC secara jelas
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

    Contoh 5 : Mengurutkan berdasarkan nama dan alamat secara menurun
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

# Technical Summary
Perintah ORDER BY digunakan untuk mengurutkan hasil query MySQL berdasarkan kolom tertentu. Pengurutan dapat menggunakan ASC untuk urutan menaik dan DESC untuk urutan menurun. Dalam Python, perintah dijalankan menggunakan execute() dan hasilnya dapat diambil dengan fetchall().
# Compatibility
ORDER BY dapat digunakan bersama Python melalui MySQL Connector. Perintah ini juga kompatibel dengan berbagai tipe data MySQL, seperti teks, angka, dan tanggal. ORDER BY dapat digabungkan dengan perintah SQL lainnya, seperti SELECT dan WHERE, untuk mengatur hasil pencarian data.
# References
https://www.w3schools.com/python/python_mysql_orderby.asp


