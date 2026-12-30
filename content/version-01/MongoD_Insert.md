---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Insert Document"
group: "Python"
sorts: 7
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan Insert Document pada Python MongoDB untuk memasukkan satu atau beberapa dokumen ke dalam collection."

---

## General
Document dalam MongoDB memiliki fungsi yang mirip dengan record pada database SQL. Document merupakan kumpulan data yang disimpan di dalam sebuah collection. Untuk memasukkan data atau document ke dalam collection, kita dapat menggunakan method `insert_one()`. Method ini digunakan untuk memasukkan satu document yang berbentuk dictionary ke dalam collection.

Selain itu, MongoDB juga menyediakan method `insert_many()` untuk memasukkan beberapa document sekaligus. Data yang dimasukkan menggunakan method ini harus berbentuk list yang berisi beberapa dictionary. MongoDB juga menyediakan field `_id` sebagai identitas unik setiap document. Jika kita tidak menentukan nilai `_id` sendiri, MongoDB akan membuatkannya secara otomatis.

## Attribute
Beberapa method dan properti yang digunakan untuk memasukkan document ke dalam MongoDB adalah:
- `insert_one()`: Memasukkan satu document ke dalam collection.
- `insert_many()`: Memasukkan beberapa document sekaligus ke dalam collection.
- `inserted_id`: Mengambil ID dari satu document yang berhasil dimasukkan.
- `inserted_ids`: Mengambil daftar ID dari beberapa document yang berhasil dimasukkan.
- `_id`: Field yang digunakan sebagai identitas unik setiap document.
- `mycol`: Objek yang digunakan untuk mengakses collection tempat document akan dimasukkan.

## Example

### Code Snippet 1 - Memasukkan satu document

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

mydict = {
    "name": "John",
    "address": "Highway 37"
}

x = mycol.insert_one(mydict)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk memanggil library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `myclient["mydatabase"]` digunakan untuk memilih database.
- `mydb["customers"]` digunakan untuk mengakses collection bernama `customers`.
- `mydict` merupakan dictionary yang berisi data nama dan alamat.
- `insert_one(mydict)` digunakan untuk memasukkan satu document ke dalam collection.

### Code Snippet 2 - Mengambil ID document yang dimasukkan

```python
mydict = {
    "name": "Peter",
    "address": "Lowstreet 27"
}

x = mycol.insert_one(mydict)

print(x.inserted_id)
```

**Penjelasan kode:**
- `mydict` berisi data yang akan dimasukkan ke dalam collection.
- `insert_one(mydict)` digunakan untuk memasukkan satu document.
- `inserted_id` digunakan untuk mengambil ID dari document yang berhasil dimasukkan.
- `print(x.inserted_id)` digunakan untuk menampilkan ID tersebut.
- Jika field `_id` tidak ditentukan, MongoDB akan membuat ID unik secara otomatis.

### Code Snippet 3 – Memasukkan Beberapa Document Sekaligus

```python
mylist = [
    {"name": "Amy", "address": "Apple st 652"},
    {"name": "Hannah", "address": "Mountain 21"},
    {"name": "Michael", "address": "Valley 345"},
    {"name": "Sandy", "address": "Ocean blvd 2"},
    {"name": "Betty", "address": "Green Grass 1"}
]

x = mycol.insert_many(mylist)

print(x.inserted_ids)
```

**Penjelasan:**
- `mylist` merupakan list yang berisi beberapa dictionary.
- Setiap dictionary mewakili satu document yang akan dimasukkan.
- `insert_many(mylist)` digunakan untuk memasukkan seluruh document sekaligus.
- `inserted_ids` digunakan untuk mengambil daftar ID dari seluruh document yang berhasil dimasukkan.
- `print(x.inserted_ids)` digunakan untuk menampilkan daftar ID tersebut.

### Code Snippet 4 - Memasukkan beberapa document dengan ID sendiri

```python
mylist = [
    {"_id": 1, "name": "John", "address": "Highway 37"},
    {"_id": 2, "name": "Peter", "address": "Lowstreet 27"},
    {"_id": 3, "name": "Amy", "address": "Apple st 652"},
    {"_id": 4, "name": "Hannah", "address": "Mountain 21"},
    {"_id": 5, "name": "Michael", "address": "Valley 345"}
]

x = mycol.insert_many(mylist)

print(x.inserted_ids)
```

**Penjelasan:**
- `mylist` berisi beberapa document yang masing-masing memiliki field `_id`.
- Nilai `_id` ditentukan secara manual mulai dari 1 sampai 5.
- `insert_many(mylist)` digunakan untuk memasukkan seluruh document ke dalam collection.
- `inserted_ids` digunakan untuk mengambil daftar ID document yang berhasil dimasukkan.
- Setiap document harus memiliki nilai `_id` yang berbeda karena MongoDB tidak mengizinkan dua document dalam collection yang sama memiliki ID identik.

### Code Snippet 5 – Memasukkan Data Buku dengan insert_one()

```python
mydb = myclient["librarydb"]
mycol = mydb["books"]

mydict = {
    "title": "Introduction to Library Science",
    "author": "Andi",
    "year": 2024
}

x = mycol.insert_one(mydict)

print(x.inserted_id)
```

**Penjelasan kode:**
- `myclient["librarydb"]` digunakan untuk memilih database bernama `librarydb`.
- `mydb["books"]` digunakan untuk mengakses collection bernama `books`.
- `mydict` berisi informasi buku, yaitu judul, penulis, dan tahun terbit.
- `insert_one(mydict)` digunakan untuk memasukkan satu document ke dalam collection `books`.
- `print(x.inserted_id)` digunakan untuk menampilkan ID dari document yang berhasil dimasukkan.

## Security and Privacy
Dalam memasukkan document ke MongoDB, keamanan data tetap perlu diperhatikan. Beberapa hal yang dapat dilakukan yaitu:
- Pastikan data yang dimasukkan sesuai dengan kebutuhan database.
- Gunakan username dan password untuk mengatur akses ke database.
- Batasi hak akses pengguna agar tidak semua orang dapat mengubah atau memasukkan data.
- Hindari menyimpan informasi sensitif secara sembarangan.
- Pastikan nilai `_id` yang ditentukan secara manual tidak sama dengan ID document lain dalam collection yang sama.

## Technical Summary
Memasukkan document ke MongoDB dapat dilakukan menggunakan method `insert_one()` untuk satu document dan `insert_many()` untuk beberapa document sekaligus. Data yang dimasukkan harus menggunakan format dictionary atau list yang berisi dictionary.

Setiap document memiliki field `_id` sebagai identitas unik. Jika ID tidak ditentukan secara manual, MongoDB akan membuatkannya secara otomatis. Untuk mengambil ID document yang berhasil dimasukkan, kita dapat menggunakan properti `inserted_id` atau `inserted_ids`.

## Specifications
- **Database:** MongoDB
- **Programming Language:** Python
- **Library:** PyMongo
- **Default Port:** 27017
- **Collection:** Tempat menyimpan kumpulan document.
- **Document:** Data yang disimpan dalam collection dengan format BSON.
- **Dictionary:** Struktur data Python yang digunakan untuk menyimpan field dan nilai document.
- **List:** Struktur data Python yang digunakan untuk menampung beberapa document.
- **Method utama:** `insert_one()` dan `insert_many()`.
- **Property:** `inserted_id`, `inserted_ids`, dan `_id`.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Bahasa pemrograman untuk menjalankan perintah MongoDB. |
| MongoDB | Database NoSQL untuk menyimpan data dalam bentuk document. |
| PyMongo | Library yang menghubungkan Python dengan MongoDB. |
| MongoDB Server | Harus aktif agar program dapat terhubung dan memasukkan data. |
| BSON | Format penyimpanan document yang digunakan MongoDB. |

## Reference
W3Schools. (n.d.). *Python MongoDB Insert Document*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_insert.asp
