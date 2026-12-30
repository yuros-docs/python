---
date: 2026-12-27T16:00:00+07:00
title: "Python - MongoDB Query"
group: "Python"
sorts: 9
terms: "Programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan Query pada Python MongoDB untuk memfilter dan mencari dokumen berdasarkan kriteria tertentu menggunakan operator perbandingan dan regular expression."
---

## General
Query dalam MongoDB digunakan untuk mencari dan memfilter document berdasarkan kriteria tertentu. Dengan menggunakan query, kita dapat menentukan data mana yang ingin ditampilkan dari sebuah collection. Untuk melakukan pencarian berdasarkan kondisi tertentu, kita menggunakan method `find()` dengan menambahkan query object sebagai parameter pertama. Query object biasanya berbentuk dictionary yang berisi nama field dan nilai yang ingin dicari. MongoDB juga menyediakan operator untuk melakukan pencarian yang lebih spesifik, seperti `$gt` untuk mencari nilai yang lebih besar dan `$regex` untuk mencari data berdasarkan pola teks tertentu. Selain itu, regular expression dapat digunakan untuk mencari document yang memiliki nilai string dengan pola tertentu, misalnya mencari alamat yang diawali huruf tertentu.

## Attribute
Beberapa method, operator, dan parameter yang digunakan dalam query MongoDB adalah:
- `find()`: Mengambil document berdasarkan kriteria pencarian yang ditentukan.
- `myquery`: Variabel yang digunakan untuk menyimpan query object.
- `mydoc`: Variabel yang digunakan untuk menyimpan hasil pencarian.
- `$gt`: Operator untuk mencari nilai yang lebih besar dari nilai yang ditentukan.
- `$regex`: Operator untuk mencari data string berdasarkan pola tertentu.
- `^`: Simbol regular expression yang digunakan untuk menunjukkan awal sebuah teks.
- `for`: Perulangan yang digunakan untuk menampilkan setiap document dari hasil pencarian.

## Example

### Code Snippet 1 - Memfilter data berdasarkan alamat

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"address": "Park Lane 38"}

mydoc = mycol.find(myquery)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk memanggil library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `myclient["mydatabase"]` digunakan untuk memilih database.
- `mydb["customers"]` digunakan untuk mengakses collection bernama `customers`.
- `myquery` berisi kriteria pencarian berdasarkan field `address` dengan nilai `Park Lane 38`.
- `find(myquery)` digunakan untuk mencari document yang sesuai dengan kriteria tersebut.
- `for x in mydoc` digunakan untuk melakukan perulangan pada setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

### Code Snippet 2 - Menggunakan Operator Greater Than ($gt)

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"address": {"$gt": "S"}}

mydoc = mycol.find(myquery)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `myquery` digunakan untuk menentukan kriteria pencarian berdasarkan field `address`.
- `$gt` merupakan operator yang berarti lebih besar dari nilai yang ditentukan.
- `{"$gt": "S"}` digunakan untuk mencari nilai alamat yang secara perbandingan string lebih besar dari huruf `S`.
- `find(myquery)` digunakan untuk mengambil document yang sesuai dengan kriteria.
- `for x in mydoc` digunakan untuk membaca setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

### Code Snippet 3 - Mencari alamat yang diawali huruf tertentu

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"address": {"$regex": "^S"}}

mydoc = mycol.find(myquery)

for x in mydoc:
    print(x)
```

**Penjelasan:**
- `myquery` berisi kriteria pencarian berdasarkan field `address`.
- `$regex` digunakan untuk mencari data berdasarkan pola teks tertentu.
- `^S` berarti mencari teks yang diawali dengan huruf `S`.
- `find(myquery)` digunakan untuk mengambil document yang sesuai dengan pola pencarian.
- `for x in mydoc` digunakan untuk melakukan perulangan pada setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

**Catatan penting:** Regular expression hanya dapat digunakan untuk mencari data bertipe string.

### Code Snippet 4 - Mencari data dengan Operator Less Than ($lt)

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"age": {"$lt": 25}}

mydoc = mycol.find(myquery)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `myquery` digunakan untuk menentukan kriteria pencarian berdasarkan field `age`.
- `$lt` merupakan operator yang berarti lebih kecil dari nilai yang ditentukan.
- `{"$lt": 25}` digunakan untuk mencari document yang memiliki nilai umur kurang dari 25.
- `find(myquery)` digunakan untuk mengambil document yang sesuai dengan kriteria.
- `for x in mydoc` digunakan untuk membaca setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

### Code Snippet 5 - Mencari data dengan operator Greater Than or Equal ($gte)

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"age": {"$gte": 20}}

mydoc = mycol.find(myquery)

for x in mydoc:
    print(x)
```

**Penjelasan kode:**
- `myquery` digunakan untuk menentukan kriteria pencarian berdasarkan field `age`.
- `$gte` merupakan operator yang berarti lebih besar dari atau sama dengan nilai yang ditentukan.
- `{"$gte": 20}` digunakan untuk mencari document yang memiliki nilai umur minimal 20.
- `find(myquery)` digunakan untuk mengambil document yang sesuai dengan kriteria.
- `for x in mydoc` digunakan untuk membaca setiap document yang ditemukan.
- `print(x)` digunakan untuk menampilkan hasil pencarian.

## Security and Privacy
Dalam melakukan pencarian data menggunakan query MongoDB, keamanan dan privasi tetap perlu diperhatikan. Beberapa hal yang dapat dilakukan yaitu:
- Gunakan kriteria pencarian yang sesuai agar data yang diambil tidak berlebihan.
- Batasi hak akses pengguna agar tidak semua orang dapat mengakses seluruh data.
- Hindari menampilkan informasi pribadi yang tidak diperlukan.
- Pastikan query dibuat dengan benar agar tidak menghasilkan pencarian yang tidak diinginkan.
- Gunakan validasi input apabila kriteria pencarian berasal dari pengguna.

## Technical Summary
Query dalam MongoDB digunakan untuk memfilter document berdasarkan kondisi tertentu. Pencarian dilakukan menggunakan method `find()` dengan query object sebagai parameter. MongoDB menyediakan berbagai operator untuk membantu proses pencarian, seperti `$gt` untuk mencari nilai yang lebih besar, `$lt` untuk mencari nilai yang lebih kecil, dan `$gte` untuk mencari nilai yang lebih besar atau sama dengan nilai tertentu. Selain itu, operator `$regex` dapat digunakan untuk mencari data string berdasarkan pola tertentu. Simbol `^` digunakan untuk menentukan bahwa pencarian dimulai dari awal teks.

## Specifications
- **Database:** MongoDB
- **Programming Language:** Python
- **Library:** PyMongo
- **Default Port:** 27017
- **Collection:** Tempat menyimpan kumpulan document.
- **Document:** Data yang disimpan dalam collection dengan format BSON.
- **Query:** Kriteria yang digunakan untuk mencari dan memfilter document.
- **Method utama:** `find()`.
- **Operator:** `$gt`, `$lt`, `$gte`, dan `$regex`.
- **Regular Expression:** Pola yang digunakan untuk mencari data string berdasarkan susunan karakter tertentu.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Bahasa pemrograman untuk menjalankan perintah MongoDB. |
| MongoDB | Database NoSQL untuk menyimpan dan mencari data dalam bentuk document. |
| PyMongo | Library yang menghubungkan Python dengan MongoDB. |
| MongoDB Server | Harus aktif agar program dapat terhubung dan melakukan pencarian data. |
| BSON | Format penyimpanan document yang digunakan MongoDB. |
| Regular Expression | Digunakan untuk mencari data string berdasarkan pola tertentu. |

## Reference
W3Schools. (n.d.). *Python MongoDB Query*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_query.asp
