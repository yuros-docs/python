---
date: 2026-12-27T17:20:00+07:00
title: "Python – MongoDB Create Database"
group: ""
sorts: 1
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan PyMongo untuk membuat database MongoDB dan memeriksa keberadaan database yang tersimpan."
---

## General
MongoDB menyediakan fitur untuk membuat database menggunakan Python dengan bantuan library PyMongo. Untuk membuat database, pengguna perlu membuat objek `MongoClient()` terlebih dahulu, kemudian menentukan nama database yang ingin digunakan. Database dapat dibuat dengan menentukan nama database melalui objek koneksi MongoDB. Namun, MongoDB tidak langsung menyimpan database tersebut setelah nama database ditentukan. Database baru benar-benar dibuat ketika sudah memiliki collection dan setidaknya satu dokumen di dalamnya. Oleh karena itu, pengguna perlu menambahkan collection dan dokumen agar database dapat tersimpan secara permanen. Selain membuat database, PyMongo juga menyediakan metode untuk memeriksa database yang tersedia. Pengguna dapat melihat seluruh daftar database menggunakan `list_database_names()` atau memeriksa keberadaan database tertentu menggunakan kondisi `if`.

## Attribute

Beberapa metode dan komponen yang digunakan dalam pembuatan database MongoDB:
    - `import pymongo`: Digunakan untuk memanggil library PyMongo.
    - `MongoClient()`: Digunakan untuk membuat koneksi antara Python dan server MongoDB.
    - `myclient`: Variabel yang menyimpan objek koneksi MongoDB.
    - `myclient["mydatabase"]`: Digunakan untuk menentukan atau mengakses database bernama `mydatabase`.
    - `list_database_names()`: Digunakan untuk menampilkan daftar database yang tersedia.
    - `dblist`: Variabel yang digunakan untuk menyimpan daftar nama database.
    - `if`: Digunakan untuk memeriksa kondisi tertentu.
    - `in`: Digunakan untuk memeriksa apakah suatu nilai terdapat dalam daftar.
    - `print()`: Digunakan untuk menampilkan hasil pemeriksaan ke layar.

## Example
Berikut adalah lima contoh penggunaan PyMongo untuk membuat dan memeriksa database MongoDB.

### Code Snippet 1 - Membuat database baru
Contoh ini digunakan untuk menentukan dan mengakses database bernama `mydatabase` pada MongoDB.

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")

mydb = myclient["mydatabase"]
```

**Penjelasan kode:**
    - `import pymongo` digunakan untuk memanggil library PyMongo.
    - `MongoClient()` digunakan untuk membuat koneksi ke server MongoDB lokal.
    - `myclient` menyimpan objek koneksi MongoDB.
    - `myclient["mydatabase"]` digunakan untuk menentukan database yang bernama `mydatabase`.
    - Database belum benar-benar dibuat sampai terdapat collection dan minimal satu dokumen di dalamnya.

### Code Snippet 2 - Menampilkan seluruh database
Contoh ini digunakan untuk menampilkan daftar seluruh database yang sudah tersimpan pada server MongoDB.

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")

print(myclient.list_database_names())
```

**Penjelasan kode:** 
    - `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
    - `list_database_names()` digunakan untuk mengambil daftar nama database yang tersedia.
    - `print()` digunakan untuk menampilkan seluruh nama database ke layar.

### Code Snippet 3 - Memeriksa keberadaan database
Contoh ini digunakan untuk memeriksa apakah database bernama `mydatabase` sudah tersedia di MongoDB.

```python
dblist = myclient.list_database_names()

if "mydatabase" in dblist:
    print("The database exists.")
```

**Penjelasan kode:**
    - `list_database_names()` digunakan untuk mengambil seluruh nama database.
    - `dblist` digunakan untuk menyimpan daftar database tersebut.
    - `if` digunakan untuk memeriksa suatu kondisi.
    - `"mydatabase" in dblist` digunakan untuk memeriksa apakah database `mydatabase` terdapat dalam daftar.
    - Jika database ditemukan, program akan menampilkan pesan `"The database exists."`.

### Code Snippet 4 - Memeriksa database yang tidak tersedia
Contoh ini digunakan untuk memeriksa apakah database bernama `schooldb` tersedia di MongoDB.

```python
dblist = myclient.list_database_names()

if "schooldb" in dblist:
    print("The database exists.")
else:
    print("The database does not exist.")
```

**Penjelasan kode:**
    - `list_database_names()` digunakan untuk mengambil daftar database.
    - `"schooldb" in dblist` digunakan untuk memeriksa keberadaan database `schooldb`.
    - `if` dijalankan jika database ditemukan.
    - `else` dijalankan jika database tidak ditemukan.
    - `print()` digunakan untuk menampilkan hasil pemeriksaan.

### Code Snippet 5 - Membuat database dan memeriksa keberadaannya
Contoh ini menggabungkan proses menentukan database dan memeriksa apakah database tersebut sudah tersimpan di MongoDB.

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")

mydb = myclient["schooldb"]

dblist = myclient.list_database_names()

if "schooldb" in dblist:
    print("The database exists.")
else:
    print("The database does not exist yet.")
```

**Penjelasan kode:**
    - `MongoClient()` digunakan untuk membuat koneksi ke server MongoDB.
    - `myclient["schooldb"]` digunakan untuk menentukan database bernama `schooldb`.
    - `list_database_names()` digunakan untuk mengambil daftar database yang tersedia.
    - `if` digunakan untuk memeriksa apakah `schooldb` sudah terdapat dalam daftar.
    - Jika database ditemukan, program menampilkan pesan bahwa database sudah tersedia.
    - Jika belum ditemukan, program menampilkan pesan bahwa database belum tersedia.

**Catatan:** Contoh 5 hanya menentukan database dan memeriksa keberadaannya. Database belum benar-benar dibuat apabila belum memiliki collection dan dokumen.

## Security and Privacy
Dalam pembuatan dan pengelolaan database MongoDB, keamanan data perlu diperhatikan agar database tidak dapat diakses oleh pihak yang tidak memiliki izin. Beberapa hal yang perlu diperhatikan:
    - Gunakan autentikasi untuk membatasi akses ke database.
    - Jangan membagikan informasi koneksi database kepada orang lain.
    - Atur hak akses pengguna sesuai kebutuhan.
    - Gunakan pengaturan keamanan jaringan untuk membatasi koneksi ke server MongoDB.
    - Pastikan hanya pengguna yang memiliki izin yang dapat membuat atau mengelola database.

## Technical Summary
Pembuatan database pada MongoDB menggunakan Python dilakukan melalui library PyMongo dengan membuat objek koneksi `MongoClient()` dan menentukan nama database yang ingin digunakan. Beberapa hal teknis yang perlu diketahui:
    - Bahasa pemrograman: Python.
    - Database: MongoDB.
    - Library: PyMongo.
    - Objek koneksi: `MongoClient()`.
    - Penentuan database: `myclient["nama_database"]`.
    - Pengecekan database: `list_database_names()`.
    - Pemeriksaan kondisi: `if` dan `in`.
    - Penyimpanan database: Dilakukan setelah database memiliki collection dan minimal satu dokumen.

Contoh dasar:

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")

mydb = myclient["mydatabase"]
```

Kode tersebut digunakan untuk menentukan database bernama `mydatabase` pada server MongoDB.

## Specifications
Spesifikasi penggunaan fitur Create Database:
    - Bahasa pemrograman: Python.
    - Sistem database: MongoDB.
    - Jenis database: NoSQL.
    - Library: PyMongo.
    - Fungsi utama: Menentukan dan mengakses database.
    - Metode koneksi: `MongoClient()`.
    - Metode pemeriksaan: `list_database_names()`.
    - Format penyimpanan: Dokumen menyerupai JSON.
    - Syarat pembuatan database: Memiliki collection dan minimal satu dokumen.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan sebagai bahasa pemrograman. |
| MongoDB | Sistem database untuk menyimpan data berbentuk dokumen. |
| PyMongo | Library untuk menghubungkan Python dengan MongoDB. |
| MongoClient() | Digunakan untuk membuat koneksi ke server MongoDB. |
| list_database_names() | Digunakan untuk menampilkan daftar database. |
| MongoDB Atlas | Layanan MongoDB berbasis cloud yang dapat diakses melalui PyMongo. |

## Reference
W3Schools. (n.d.). *Python MongoDB Create Database*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_create_db.asp
MongoDB, Inc. (n.d.). *MongoDB documentation*. https://www.mongodb.com/docs/