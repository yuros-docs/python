---
Date: 2026-12-27 14:21:03 +0700
Title: Python MySql
Group: My Sql Delete From By
Sorts: 1
Terms: programming
Owner: Berlin Ghea Yuliant
Description: Mempelajari cara menghapus data tertentu dari tabel MySQL menggunakan perintah DELETE FROM melalui Python dan MySQL Connector.
---

# General
DELETE FROM digunakan untuk menghapus satu atau beberapa data dari tabel MySQL. Perintah ini dapat digabungkan dengan WHERE agar hanya data yang memenuhi kondisi tertentu yang dihapus. Jika tidak menggunakan WHERE, seluruh data dalam tabel dapat terhapus.

# Attributes
| Attributes | Pengertian | Fungsi |
|---|---|---|
| DELETE FROM | Perintah SQL untuk menghapus data dari tabel. | Menghapus satu atau beberapa data. |
| WHERE | Klausa untuk menentukan kondisi data. | Membatasi data yang akan dihapus. |
| execute() | Metode Python untuk menjalankan perintah SQL. | Menjalankan query DELETE FROM. |
| commit() | Metode untuk menyimpan perubahan ke database. | Memastikan penghapusan data diterapkan. |
| rowcount | Atribut untuk mengetahui jumlah baris yang terpengaruh. | Menampilkan jumlah data yang berhasil dihapus. |
| %s | Placeholder untuk memasukkan nilai ke dalam query. | Membantu mencegah SQL Injection. |
| Security and Privacy | Aspek keamanan dan privasi dalam pengolahan data. | Mengurangi risiko SQL Injection dan mencegah penghapusan data yang tidak diinginkan. |

# Hapus Rekaman

    Contoh 1 : Menghapus data berdasarkan alamat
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

    Contoh 2 : Menghapus data berdasarkan nama
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = 'John'"
mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

    Contoh 3 : Menghapus data dengan kondisi alamat tertentu 
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE address = 'Park Lane 38'"
mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

    Contoh 4 : Menghapus data berdasarkan nama lainnya
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = 'Peter'"
mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

    Contoh 5 : Mednghapus data dan nama sesuai alamat
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = """
DELETE FROM customers
WHERE name = 'John' AND address = 'Mountain 21'
"""

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

# Mencegah SQL Injection

    Contoh 1 : Menghapus data berdasarkan alamat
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

    Contoh 2 : Menghapus data berdasasrkan nama
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = %s"
nama = ("John",)

mycursor.execute(sql, nama)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

    Contoh 3 : DMenghapus data berdasarkan data lainnya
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

    Contoh 4 : Menghapus data berdasarkan nama dan alamat
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "DELETE FROM customers WHERE name = %s AND address = %s"
data = ("John", "Mountain 21")

mycursor.execute(sql, data)

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

    Contoh 5 : Menghapus data berdasarkan alamat menggunakan input
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

alamat = input("Masukkan alamat: ")

sql = "DELETE FROM customers WHERE address = %s"

mycursor.execute(sql, (alamat,))

mydb.commit()

print(mycursor.rowcount, "record(s) deleted")

# Technical Summary
Perintah DELETE FROM digunakan untuk menghapus data dari tabel MySQL berdasarkan kondisi tertentu. Dalam Python, perintah dijalankan menggunakan execute() dan perubahan disimpan menggunakan commit(). Atribut rowcount dapat digunakan untuk mengetahui jumlah data yang terhapus. Penggunaan placeholder %s membantu melindungi query dari SQL Injection.
# Compatibility
Perintah DELETE FROM dapat digunakan melalui Python dengan bantuan MySQL Connector. Perintah ini kompatibel dengan database MySQL dan dapat digabungkan dengan klausa WHERE untuk menentukan data yang ingin dihapus. Placeholder %s juga didukung oleh MySQL Connector untuk pengolahan nilai query secara lebih aman.
# References
https://www.w3schools.com/python/python_mysql_delete.asp
