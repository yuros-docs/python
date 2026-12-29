---
Date: 2026-12-27 20:04:00 +0700
Title: Python MySql
Group: My Sql Select From
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description: Mempelajari cara mengambil dan menampilkan data dari tabel MySQL menggunakan Python dan MySQL Connector.

# General
Materi ini membahas cara mengambil data yang tersimpan dalam tabel database MySQL menggunakan Python. Proses pengambilan data dilakukan dengan perintah SQL SELECT melalui fungsi execute() pada MySQL Connector. Hasil pencarian dapat ditampilkan menggunakan fetchall() untuk mengambil seluruh baris data atau fetchone() untuk mengambil satu baris data. Pengguna juga dapat memilih kolom tertentu sesuai kebutuhan.

# Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| Data Selection | Proses mengambil data dari tabel database. | Menampilkan data yang tersimpan dalam tabel. |
| SELECT | Perintah SQL untuk mengambil data. | Memilih data dari satu atau beberapa kolom tabel. |
| SELECT * | Perintah untuk mengambil seluruh kolom dalam tabel. | Menampilkan semua kolom dari data yang dipilih. |
| fetchall() | Metode untuk mengambil seluruh baris hasil query. | Mengambil semua data yang sesuai dengan perintah SELECT. |
| fetchone() | Metode untuk mengambil satu baris hasil query. | Mengambil satu data dari hasil pencarian. |
| execute() | Fungsi untuk menjalankan perintah SQL melalui Python. | Menjalankan query SELECT pada database. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengambilan data. | Membatasi pengambilan data sesuai kebutuhan dan menggunakan parameter query untuk menghindari SQL Injection. |

# Pilih dari Tabel
    Contoh 1 : Menampilkan seluruh data pelanggan 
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

    Contoh 2 : Menampilkan data menggunakan variabel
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

    Contoh 3 : Menampilkan data menggunakan perulangan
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

    Contoh 4 : Menampilkan data dengan format tertentu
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

for data in hasil:
    print("Nama:", data[0])
    print("Alamat:", data[1])
    print("----------------")

mydb.close()

    Contoh 5 : Menghitung jumlah data pelanggan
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

# Memilih Kolom
    Contoh 1 : Menampilkan kolom nama dan alamat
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

    Contoh 2 : Menampilkan kolom nama saja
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

    Contoh 3 : Menampilkan kolom alamat saja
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

    Comtoh 4 : Menggunakan variabel query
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

    Contoh 5 : Menampilkan nama pelanggan dalam daftar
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

# Menggunakan Metode fetchone()
    Contoh 1 : Mengambil satu baris data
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

    Contoh 2 : Mengambil satu nama pelanggan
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

    Contoh 3 : Mengambil satu alamat pelanggan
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

    Contoh 4 : Menampilkan nama dan alamat dari satu baris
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

    Contoh 5 : Mengambil data satu per satu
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

# Technical Summary
Pengambilan data menggunakan Python dilakukan dengan perintah SQL SELECT. Metode fetchall() digunakan untuk mengambil seluruh baris hasil query, sedangkan fetchone() digunakan untuk mengambil satu baris data. Pengguna juga dapat menentukan kolom tertentu agar hanya data yang dibutuhkan saja yang ditampilkan.
# Compatibility
Fitur Select dapat digunakan bersama Python, MySQL Server, dan MySQL Connector/Python. Python menjalankan perintah pengambilan data, MySQL Connector/Python menghubungkan program dengan database, sedangkan MySQL Server memproses query dan mengembalikan hasilnya. Data yang diambil juga dapat diperiksa melalui aplikasi pengelola database seperti MySQL Workbench.
# References
https://www.w3schools.com/python/python_mysql_select.asp


