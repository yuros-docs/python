---
date: 2026-12-27 14:57:00 +0700
title: "python save to file"
group: "python"
sorts: 108
terms: programming
owner: berlin ghea yuliant
description: pengenalan penggunaan mysql dengan python untuk menghubungkan program python ke database mysql menggunakan mysql connector.
---

## General
Materi tentang pengenalan penggunaan MySQL dengan Python untuk menghubungkan program Python ke database MySQL. Dengan menggunakan MySQL Connector, Python dapat terhubung dan berkomunikasi dengan server MySQL sehingga pengguna bisa mengakses serta mengelola data dalam database.


## Attributes ##
| Attributes | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi dalam penggunaan MySQL dengan Python. | Menjaga username dan password database agar tidak diketahui pihak yang tidak berwenang. |
| Database Connection | Hubungan antara program Python dengan server MySQL. | Menghubungkan Python ke server MySQL agar dapat mengakses database. |
| MySQL Connector | Modul penghubung antara Python dan MySQL. | Memungkinkan Python berkomunikasi dengan database MySQL. |
| Database Access | Proses mengakses database melalui Python. | Memungkinkan pengguna mengambil dan mengelola data dalam database. |

    A. Install MySQL Driver
Sebelum menggunakan MySQL dengan Python, pengguna perlu memasang MySQL Connector terlebih dahulu. MySQL Connector merupakan modul yang berfungsi menghubungkan Python dengan database MySQL. Untuk menginstalnya, buka terminal atau CMD, kemudian jalankan perintah berikut:

_pip install mysql-connector-python_

Setelah proses instalasi selesai, MySQL Connector sudah bisa digunakan dalam program Python.

    B. Test MySQL Connector
Pengujian dilakukan untuk memastikan MySQL Connector sudah terinstal dan dapat digunakan oleh Python.

    Contoh 1 : Mengimpor MySQL Connector
import mysql.connector

print("MySQL Connector berhasil diimpor")

    Contoh 2 : Memeriksa Versi Connector
import mysql.connector

print("Versi Connector:", mysql.connector.__version__)

    Contoh 3 : Menguji Koneksi ke MySQL
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

print("Koneksi berhasil")
koneksi.close()

    Contoh 4 : Memeriksa Status Koneksi
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

if koneksi.is_connected():
    print("MySQL terhubung")

koneksi.close()

    Contoh 5 : Menguji Koneksi dengan Try-Except
import mysql.connector

try:
    koneksi = mysql.connector.connect(
        host="localhost",
        user="root",
        password=""
    )

    print("Koneksi berhasil")

except mysql.connector.Error as error:
    print("Koneksi gagal:", error)

finally:
    if 'koneksi' in locals() and koneksi.is_connected():
        koneksi.close()

## Technical Summary ##
Python MySQL menggunakan modul mysql.connector untuk menghubungkan program Python dengan server MySQL. Modul ini dapat diinstal melalui perintah pip dan digunakan untuk membuat koneksi serta mengakses database.
## Compatibility ##
Python MySQL dapat digunakan bersama Python sebagai bahasa pemrograman, MySQL Server sebagai tempat penyimpanan database, dan MySQL Connector/Python sebagai penghubung keduanya. Selain itu, pengguna juga dapat menggunakan MySQL Workbench untuk membantu mengelola database.
## References ##
https://www.w3schools.com/python/python_sqlite_file.asp
