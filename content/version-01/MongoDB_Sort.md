---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Sort"
group: "Python"
sorts: 10
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan Sort pada Python MongoDB untuk mengurutkan dokumen dalam collection berdasarkan field tertentu secara ascending maupun descending."
---

## General
Sort dalam MongoDB digunakan untuk mengurutkan hasil pencarian document berdasarkan field atau kolom tertentu. Pengurutan dapat dilakukan secara ascending (menaik) maupun descending (menurun). Untuk mengurutkan data, kita menggunakan method `sort()`. Method ini memiliki dua parameter, yaitu nama field yang ingin diurutkan dan arah pengurutannya. Secara default, method `sort()` menggunakan urutan ascending. Jika ingin mengurutkan data secara descending, kita dapat menggunakan nilai `-1` sebagai parameter kedua. Sementara itu, nilai `1` digunakan untuk menentukan urutan ascending. Pengurutan data dapat diterapkan pada hasil pencarian menggunakan method `find()`, sehingga document yang ditampilkan sudah tersusun sesuai dengan urutan yang ditentukan.

## Attribute
Beberapa method dan parameter yang digunakan untuk mengurutkan data dalam MongoDB adalah:
- `sort()`: Mengurutkan hasil pencarian document berdasarkan field tertentu.
- `find()`: Mengambil document dari collection sebelum dilakukan pengurutan.
- `fieldname`: Nama field yang digunakan sebagai dasar pengurutan.
- `1`: Digunakan untuk mengurutkan data secara ascending atau menaik.
- `-1`: Digunakan untuk mengurutkan data secara descending atau menurun.
- `mydoc`: Variabel yang digunakan untuk menyimpan hasil pencarian yang sudah diurutkan.

## Example

### Code Snippet 1 - Mengurutkan data berdasarkan nama secara ascending

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

mydoc = mycol.find().sort("name")

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk memanggil library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `myclient["mydatabase"]` digunakan untuk memilih database.
- `mydb["customers"]` digunakan untuk mengakses collection bernama `customers`.
- `find()` digunakan untuk mengambil seluruh document dari collection.
- `sort("name")` digunakan untuk mengurutkan document berdasarkan field `name` secara ascending.
- `for x in mydoc` digunakan untuk melakukan perulangan pada setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pengurutan.

### Code Snippet 2 - Mengurutkan data berdasarkan nama secara descending

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

mydoc = mycol.find().sort("name", -1)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `find()` digunakan untuk mengambil seluruh document dari collection.
- `sort("name", -1)` digunakan untuk mengurutkan document berdasarkan field `name` secara descending.
- Nilai `-1` menunjukkan bahwa data diurutkan dari urutan terbesar ke terkecil secara alfabetis.
- `for x in mydoc` digunakan untuk membaca setiap document yang telah diurutkan.
- `print(x)` digunakan untuk menampilkan hasil pengurutan.

### Code Snippet 3 - Mengurutkan data berdasarkan umur secara ascending

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["students"]

mydoc = mycol.find().sort("age", 1)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `mydb["students"]` digunakan untuk mengakses collection bernama `students`.
- `find()` digunakan untuk mengambil seluruh document dalam collection.
- `sort("age", 1)` digunakan untuk mengurutkan data berdasarkan field `age` secara ascending.
- Nilai `1` menunjukkan bahwa data diurutkan dari umur terkecil ke terbesar.
- `for x in mydoc` digunakan untuk membaca setiap document.
- `print(x)` digunakan untuk menampilkan hasil pengurutan.

### Code Snippet 4 - Mengurutkan data berdasarkan harga secara descending

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["products"]

mydoc = mycol.find().sort("price", -1)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `mydb["products"]` digunakan untuk mengakses collection bernama `products`.
- `find()` digunakan untuk mengambil seluruh document dari collection.
- `sort("price", -1)` digunakan untuk mengurutkan data berdasarkan field `price` secara descending.
- Nilai `-1` menunjukkan bahwa data diurutkan dari harga terbesar ke terkecil.
- `for x in mydoc` digunakan untuk membaca setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pengurutan.

### Code Snippet 5 - Mengurutkand data buku berdasarkan tahun terbit

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["librarydb"]
mycol = mydb["books"]

mydoc = mycol.find().sort("year", -1)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `myclient["librarydb"]` digunakan untuk memilih database bernama `librarydb`.
- `mydb["books"]` digunakan untuk mengakses collection bernama `books`.
- `find()` digunakan untuk mengambil seluruh document dari collection.
- `sort("year", -1)` digunakan untuk mengurutkan data berdasarkan tahun terbit secara descending.
- Nilai `-1` membuat tahun terbaru ditampilkan terlebih dahulu.
- `for x in mydoc` digunakan untuk membaca setiap document yang telah diurutkan.
- `print(x)` digunakan untuk menampilkan hasil pengurutan.

## Security and Privacy
Dalam melakukan pengurutan data di MongoDB, keamanan dan privasi tetap perlu diperhatikan. Beberapa hal yang dapat dilakukan yaitu:
- Batasi akses pengguna agar hanya pihak tertentu yang dapat melihat data.
- Hindari menampilkan informasi pribadi yang tidak diperlukan.
- Pastikan field yang digunakan untuk pengurutan sesuai dengan kebutuhan.
- Gunakan hak akses database yang sesuai untuk melindungi data.
- Hindari membagikan informasi login database kepada orang lain.

## Technical Summary
Pengurutan data dalam MongoDB dilakukan menggunakan method `sort()`. Method ini digunakan bersama `find()` untuk mengurutkan document berdasarkan field tertentu. Secara default, pengurutan dilakukan secara ascending atau menaik. Untuk menentukan arah pengurutan secara manual, kita dapat menggunakan nilai `1` untuk ascending dan `-1` untuk descending. Pengurutan dapat diterapkan pada berbagai jenis data, seperti nama, umur, harga, dan tahun terbit, selama field tersebut tersedia dalam document.

## Specifications
- **Database:** MongoDB
- **Programming Language:** Python
- **Library:** PyMongo
- **Default Port:** 27017
- **Collection:** Tempat menyimpan kumpulan document.
- **Document:** Data yang disimpan dalam collection dengan format BSON.
- **Method utama:** `find()` dan `sort()`.
- **Fieldname:** Nama field yang digunakan sebagai dasar pengurutan.
- **Ascending:** Urutan menaik menggunakan nilai `1`.
- **Descending:** Urutan menurun menggunakan nilai `-1`.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Bahasa pemrograman untuk menjalankan perintah MongoDB. |
| MongoDB | Database NoSQL untuk menyimpan dan mengelola data dalam bentuk document. |
| PyMongo | Library yang menghubungkan Python dengan MongoDB. |
| MongoDB Server | Harus aktif agar program dapat terhubung dan melakukan pengurutan data. |
| BSON | Format penyimpanan document yang digunakan MongoDB. |

## Reference
W3Schools. (n.d.). *Python MongoDB Sort*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_sort.asp
