---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Create Collection"
group: "Python"
sorts: 6
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi cara membuat collection dan memeriksa keberadaan collection dalam database MongoDB menggunakan Python."
---

## General
Collection dalam MongoDB memiliki fungsi yang mirip dengan tabel pada database SQL. Collection digunakan untuk menyimpan kumpulan dokumen atau data. Untuk membuat collection, kita dapat menggunakan objek database dan menentukan nama collection yang diinginkan. Caranya adalah dengan memanggil database, kemudian menuliskan nama collection menggunakan tanda kurung siku.

Contohnya:

```python
mycol = mydb["customers"]
```

**Catatan penting:** MongoDB tidak langsung menyimpan collection hanya karena kita sudah menuliskan perintah tersebut. Collection baru benar-benar dibuat setelah terdapat dokumen yang dimasukkan ke dalamnya.

## Attribute
Beberapa method yang digunakan untuk membuat dan memeriksa collection di MongoDB adalah:
- `mydb["nama_collection"]`: Memilih atau mengakses collection berdasarkan nama yang ditentukan.
- `list_collection_names()`: Menampilkan daftar nama collection yang sudah ada dalam database.
- `insert_one()`: Memasukkan satu dokumen ke dalam collection sehingga collection dapat dibuat secara otomatis.
- `insert_many()`: Memasukkan beberapa dokumen sekaligus ke dalam collection.

## Example
### Code Snippet 1 - Membuat collection

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]

mycol = mydb["customers"]
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk memanggil library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `myclient["mydatabase"]` digunakan untuk memilih database.
- `mydb["customers"]` digunakan untuk mengakses collection bernama `customers`.
- Collection belum benar-benar tersimpan sampai ada dokumen yang dimasukkan.

### Code Snippet 2 - Menampilkan semua collection

```python
collist = mydb.list_collection_names()

print(collist)
```

**Penjelasan kode:**
- `list_collection_names()` digunakan untuk mengambil daftar collection yang sudah tersimpan.
- Hasilnya disimpan dalam variabel `collist`.
- `print(collist)` digunakan untuk menampilkan daftar collection.

### Code Snippet 3 - Memeriksa collection tertentu

```python
collist = mydb.list_collection_names()

if "customers" in collist:
    print("The collection exists.")
else:
    print("The collection does not exist.")
```

**Penjelasan kode:**
- Program mengambil daftar collection yang tersedia.
- `if "customers" in collist` digunakan untuk memeriksa apakah collection `customers` ada.
- Jika ditemukan, program menampilkan pesan bahwa collection tersedia.
- Jika tidak ditemukan, program menampilkan pesan bahwa collection belum ada.

### Code Snippet 4 - Membuat collection dengan memasukkan dokumen

```python
mydb = myclient["schooldb"]
mycol = mydb["students"]

mycol.insert_one({
    "name": "Andi",
    "age": 20,
    "major": "Library Science"
})
```

**Penjelasan kode:**
- `myclient["schooldb"]` digunakan untuk memilih database `schooldb`.
- `mydb["students"]` digunakan untuk mengakses collection `students`.
- `insert_one()` digunakan untuk memasukkan satu dokumen.
- Setelah dokumen berhasil dimasukkan, database dan collection akan tersimpan jika sebelumnya belum ada.

### Code Snippet 5 - Memeriksa collection setelah dibuat

```python
mydb = myclient["schooldb"]

collist = mydb.list_collection_names()

if "students" in collist:
    print("The students collection exists.")
else:
    print("The students collection does not exist.")
```

**Penjelasan kode:**
- `list_collection_names()` digunakan untuk mengambil daftar collection dalam database `schooldb`.
- Program memeriksa apakah collection `students` terdapat dalam daftar.
- Jika ada, program menampilkan pesan bahwa collection berhasil tersedia.
- Contoh ini menggunakan database dan collection dari Code Snippet 4.

## Security and Privacy
Dalam membuat collection, keamanan data tetap perlu diperhatikan. Beberapa hal yang dapat dilakukan yaitu:
- Gunakan username dan password untuk mengatur akses ke database.
- Batasi hak akses pengguna sesuai kebutuhan.
- Jangan menyimpan informasi sensitif secara sembarangan.
- Hindari membagikan alamat koneksi database yang berisi informasi login.

## Technical Summary
Pembuatan collection di MongoDB menggunakan objek database dengan menentukan nama collection yang diinginkan. Collection akan dibuat secara otomatis ketika dokumen pertama berhasil dimasukkan. Untuk memeriksa collection yang tersedia, kita dapat menggunakan method `list_collection_names()`.

## Specifications
- **Database:** MongoDB
- **Programming Language:** Python
- **Library:** PyMongo
- **Default Port:** 27017
- **Collection:** Tempat menyimpan kumpulan dokumen.
- **Document:** Data yang disimpan dalam collection dengan format BSON.
- **Method utama:** `list_collection_names()`, `insert_one()`, dan `insert_many()`.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Bahasa pemrograman untuk menjalankan perintah MongoDB. |
| MongoDB | Database NoSQL untuk menyimpan dokumen. |
| PyMongo | Library yang menghubungkan Python dengan MongoDB. |
| MongoDB Server | Harus aktif agar program dapat terhubung dan mengelola data. |

## Reference
W3Schools. (n.d.). *Python MongoDB Create Collection*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_create_collection.asp
