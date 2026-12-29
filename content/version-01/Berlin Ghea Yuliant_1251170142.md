---
Date: 2026-12-27 21:30:00 +0700
Title: Python MySql
Group: Proyek MySql Where
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description: Mempelajari cara mengambil data tertentu dari tabel MySQL berdasarkan kondisi yang ditentukan menggunakan Python dan MySQL Connector.
---

# General
Materi ini membahas cara mengambil data tertentu dari tabel database MySQL menggunakan perintah SQL WHERE melalui Python. Perintah WHERE digunakan untuk menyaring data berdasarkan kondisi tertentu sehingga hanya data yang sesuai dengan kriteria yang ditentukan yang ditampilkan. Kondisi dapat menggunakan operator perbandingan seperti =, >, <, >=, <=, dan !=. Dalam Python, perintah tersebut dijalankan menggunakan fungsi execute() pada MySQL Connector.

# Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| WHERE | Perintah SQL untuk menentukan kondisi pencarian data. | Menampilkan data berdasarkan kriteria tertentu. |
| Condition | Syarat yang digunakan untuk menyaring data. | Menentukan data yang sesuai dengan kebutuhan. |
| Comparison Operators | Operator untuk membandingkan nilai data. | Membantu menentukan kondisi pencarian. |
| AND | Operator logika yang menggabungkan beberapa kondisi. | Menampilkan data jika semua kondisi terpenuhi. |
| OR | Operator logika yang menggabungkan beberapa kondisi. | Menampilkan data jika salah satu kondisi terpenuhi. |
| execute() | Fungsi untuk menjalankan perintah SQL melalui Python. | Menjalankan query WHERE pada database. |
| Security and Privacy | Aspek keamanan dan privasi dalam pencarian data. | Menggunakan parameter query untuk mengurangi risiko SQL Injection dan membatasi akses data sesuai kebutuhan. |

# Pilih dengan Filter
    Contoh 1 : Mencari pelanggan berdasarkan nama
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

    Contoh 2 : Mencari pelanggan berdasarkan alamat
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

    Contoh 3 : Mencari data menggunakan operator lebih besar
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

    Contoh 4 : Mencari data menggunakan operator lebih kecil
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

    Contoh 5 : Mencari data menggunakan operator tidak sama dengan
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

 # Menggunakan AND
    Contoh  : Mencari berdasarkan nama dan alamat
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

# Menggunakan OR
    Contoh : Mencari berdasarkan dua alamat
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

# Technical Summary
Pengambilan data berdasarkan kondisi menggunakan perintah SQL WHERE melalui MySQL Connector. Kondisi pencarian dapat menggunakan operator perbandingan seperti =, >, <, dan !=, serta operator logika AND dan OR untuk menggabungkan beberapa kondisi. Parameter %s digunakan untuk memasukkan nilai ke dalam query secara lebih aman.
# Compatibility
Fitur Where dapat digunakan bersama Python, MySQL Server, dan MySQL Connector/Python. Python menjalankan perintah pencarian, MySQL Connector/Python menghubungkan program dengan database, sedangkan MySQL Server memproses kondisi pencarian dan mengembalikan data yang sesuai. Hasil pencarian juga dapat dilihat melalui aplikasi pengelola database seperti MySQL Workbench.
# References
https://www.w3schools.com/python/python_mysql_where.asp



