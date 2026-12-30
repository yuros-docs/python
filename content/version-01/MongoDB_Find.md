---
date: 2026-12-27T16:00:00+07:00
title: "Python - MongoDB Create Database"
group: "Python"
sorts: 8
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan Find pada Python MongoDB untuk mencari dan menampilkan dokumen dari collection berdasarkan kriteria tertentu."
---

## General
Dalam MongoDB, kita menggunakan method `find()` dan `find_one()` untuk mencari atau mengambil data dari sebuah collection. Kedua method tersebut memiliki fungsi yang mirip dengan perintah `SELECT` pada SQL yang digunakan untuk mengambil data dari tabel database.

Method `find_one()` digunakan untuk mengambil satu document pertama yang ditemukan berdasarkan pencarian. Sementara itu, method `find()` digunakan untuk mengambil seluruh document yang sesuai dengan kriteria pencarian. Selain itu, method `find()` juga dapat digunakan untuk menampilkan field tertentu saja. Dengan begitu, kita bisa memilih data mana yang ingin ditampilkan dan menyembunyikan field yang tidak diperlukan.

## Attribute
Beberapa method dan parameter yang digunakan untuk mencari data dalam MongoDB adalah:
- `find_one()`: Mengambil satu document pertama yang ditemukan dalam collection.
- `find()`: Mengambil seluruh document yang sesuai dengan kriteria pencarian.
- `query`: Objek yang digunakan untuk menentukan kriteria data yang ingin dicari.
- `projection`: Parameter yang digunakan untuk menentukan field yang ingin ditampilkan atau disembunyikan.
- `1`: Digunakan untuk menampilkan field tertentu.
- `0`: Digunakan untuk menyembunyikan field tertentu.
- `_id`: Field identitas unik setiap document yang secara default ikut ditampilkan dalam hasil pencarian.

## Example

### Code Snippet 1 - Menampilkan satu document

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

x = mycol.find_one()

print(x)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk memanggil library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `myclient["mydatabase"]` digunakan untuk memilih database.
- `mydb["customers"]` digunakan untuk mengakses collection bernama `customers`.
- `find_one()` digunakan untuk mengambil satu document pertama dari collection.
- `print(x)` digunakan untuk menampilkan document yang ditemukan.

### Code Snippet 2 - Menampilkan semua document

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

for x in mycol.find():
    print(x)
```

**Penjelasan kode:**
- `find()` digunakan untuk mengambil seluruh document yang terdapat dalam collection.
- Jika tidak diberikan parameter, `find()` akan menampilkan semua document.
- `for x in mycol.find()` digunakan untuk melakukan perulangan pada setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan setiap document satu per satu.
- Penggunaan `find()` tanpa parameter memiliki fungsi yang mirip dengan `SELECT *` pada SQL.

### Code Snippet 3 - Menampilkan field tertentu

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

for x in mycol.find({}, {"_id": 0, "name": 1, "address": 1}):
    print(x)
```

**Penjelasan kode:**
- `find()` digunakan untuk mengambil document dari collection.
- `{}` merupakan query kosong yang berarti semua document akan dipilih.
- `{"_id": 0, "name": 1, "address": 1}` merupakan projection yang menentukan field yang ingin ditampilkan.
- `"name": 1` digunakan untuk menampilkan field nama.
- `"address": 1` digunakan untuk menampilkan field alamat.
- `"_id": 0` digunakan untuk menyembunyikan field ID.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

### Code Snippet 4 – Menyembunyikan Field Tertentu

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

for x in mycol.find({}, {"address": 0}):
    print(x)
```

**Penjelasan kode:**
- `find()` digunakan untuk mengambil document dari collection.
- `{}` berarti pencarian dilakukan terhadap seluruh document.
- `{"address": 0}` digunakan untuk menyembunyikan field `address` dari hasil pencarian.
- Field lainnya akan tetap ditampilkan, termasuk `_id`.
- `print(x)` digunakan untuk menampilkan document tanpa field alamat.

### Code Snippet 5 - Mencari document berdasarkan nama

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

query = {"name": "John"}

x = mycol.find_one(query)

print(x)
```

**Penjelasan kode:**
- `query` merupakan dictionary yang berisi kriteria pencarian.
- `"name": "John"` digunakan untuk mencari document yang memiliki nama John.
- `find_one(query)` digunakan untuk mengambil satu document pertama yang sesuai dengan kriteria tersebut.
- `print(x)` digunakan untuk menampilkan document yang ditemukan.
- Jika tidak ada document yang sesuai, hasilnya akan bernilai `None`.

## Security and Privacy
Dalam melakukan pencarian data di MongoDB, keamanan dan privasi tetap perlu diperhatikan. Beberapa hal yang dapat dilakukan yaitu:
- Batasi akses pengguna agar data hanya dapat dilihat oleh pihak yang memiliki izin.
- Hindari menampilkan informasi sensitif yang tidak diperlukan.
- Gunakan kriteria pencarian yang sesuai agar data yang diambil tidak berlebihan.
- Jangan membagikan informasi login database kepada orang lain.
- Gunakan projection untuk membatasi field yang ditampilkan sesuai kebutuhan.

## Technical Summary
Pencarian data dalam MongoDB dapat dilakukan menggunakan method `find_one()` dan `find()`. Method `find_one()` digunakan untuk mengambil satu document pertama yang ditemukan, sedangkan `find()` digunakan untuk mengambil seluruh document yang sesuai dengan kriteria pencarian.

Method `find()` juga dapat menggunakan parameter query untuk menentukan data yang ingin dicari dan projection untuk memilih field yang ingin ditampilkan atau disembunyikan.

Dalam projection, nilai `1` digunakan untuk menampilkan field tertentu, sedangkan nilai `0` digunakan untuk menyembunyikan field tertentu. Keduanya tidak boleh dicampur dalam satu projection, kecuali untuk field `_id`.

## Specifications
- **Database:** MongoDB
- **Programming Language:** Python
- **Library:** PyMongo
- **Default Port:** 27017
- **Collection:** Tempat menyimpan kumpulan document.
- **Document:** Data yang disimpan dalam collection dengan format BSON.
- **Query:** Kriteria yang digunakan untuk mencari document.
- **Projection:** Pengaturan untuk memilih field yang ingin ditampilkan atau disembunyikan.
- **Method utama:** `find()` dan `find_one()`.
- **Nilai Projection:** `1` untuk menampilkan field dan `0` untuk menyembunyikan field.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Bahasa pemrograman untuk menjalankan perintah MongoDB. |
| MongoDB | Database NoSQL untuk menyimpan dan mengambil data dalam bentuk document. |
| PyMongo | Library yang menghubungkan Python dengan MongoDB. |
| MongoDB Server | Harus aktif agar program dapat terhubung dan melakukan pencarian data. |
| BSON | Format penyimpanan document yang digunakan MongoDB. |

## Reference
W3Schools. (n.d.). *Python MongoDB Find*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_find.asp
