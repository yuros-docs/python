---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Limit"
group: "Python"
sorts: 14
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi cara membatasi jumlah dokumen yang ditampilkan dari collection MongoDB menggunakan metode limit() pada Python."
---

## General
Dalam MongoDB, metode `limit()` digunakan untuk membatasi jumlah dokumen (*document*) yang ditampilkan dari sebuah collection. Metode ini membantu kita mengambil data sesuai jumlah yang dibutuhkan tanpa harus menampilkan seluruh dokumen yang tersedia. Metode `limit()` menerima satu parameter berupa angka yang menentukan berapa banyak dokumen yang ingin ditampilkan. Misalnya, jika kita hanya ingin menampilkan 5 dokumen dari collection `customers`, kita bisa menggunakan `limit(5)`.

**Perlu diingat:** Metode `limit()` hanya membatasi jumlah dokumen yang ditampilkan dan tidak menghapus atau mengubah data yang tersimpan di dalam collection.

## Attribute
| Metode / Attribute | Keterangan |
|---|---|
| `MongoClient()` | Menghubungkan Python dengan server MongoDB. |
| `myclient` | Variabel untuk menyimpan koneksi MongoDB. |
| `mydb` | Variabel untuk memilih database yang digunakan. |
| `mycol` | Variabel untuk memilih collection yang digunakan. |
| `find()` | Mengambil dokumen dari collection. |
| `limit()` | Membatasi jumlah dokumen yang akan ditampilkan. |
| `myresult` | Variabel untuk menyimpan hasil pencarian dokumen. |
| `5` | Jumlah maksimal dokumen yang ingin ditampilkan. |
| `for` | Digunakan untuk melakukan perulangan pada setiap dokumen. |
| `print()` | Menampilkan hasil dokumen ke layar. |

## Example

### Code Snippet 1 - Membatasi hasil menjadi 5 dokumen

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myresult = mycol.find().limit(5)

# Menampilkan hasil:
for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk mengimpor library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `mydb` digunakan untuk memilih database bernama `mydatabase`.
- `mycol` digunakan untuk memilih collection `customers`.
- `find()` digunakan untuk mengambil dokumen dari collection.
- `limit(5)` digunakan untuk membatasi hasil pencarian agar hanya menampilkan maksimal 5 dokumen.
- `myresult` digunakan untuk menyimpan hasil pencarian.
- `for x in myresult` digunakan untuk melakukan perulangan pada setiap dokumen yang ditemukan.
- `print(x)` digunakan untuk menampilkan setiap dokumen.

### Code Snippet 2 - Membatasi hasil menjadi 3 dokumen

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myresult = mycol.find().limit(3)

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `customers`.
- `find()` digunakan untuk mengambil dokumen dari collection.
- `limit(3)` membatasi hasil pencarian agar hanya menampilkan maksimal 3 dokumen.
- `myresult` menyimpan hasil pencarian.
- `for` digunakan untuk membaca setiap dokumen yang ditemukan.
- `print(x)` menampilkan dokumen ke layar.

### Code Snippet 3 - Membatasi hasil menjadi 10 dokumen

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myresult = mycol.find().limit(10)

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `customers`.
- `find()` mengambil dokumen yang tersedia dalam collection.
- `limit(10)` membatasi hasil agar maksimal 10 dokumen yang ditampilkan.
- `myresult` menyimpan hasil pencarian.
- `for` melakukan perulangan untuk setiap dokumen.
- `print(x)` menampilkan dokumen yang ditemukan.

### Code Snippet 4 - Membatasi hasil pencarian berdasarkan nama pelanggan

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myresult = mycol.find({ "name": "John" }).limit(2)

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `customers`.
- `find({ "name": "John" })` digunakan untuk mencari dokumen pelanggan yang memiliki nama `John`.
- `limit(2)` membatasi hasil pencarian agar hanya menampilkan maksimal 2 dokumen yang sesuai.
- `myresult` menyimpan hasil pencarian.
- `for` digunakan untuk membaca setiap dokumen yang ditemukan.
- `print(x)` menampilkan hasil pencarian.

### Code Snippet 5 - Membatasi hasil berdasarkan alamat pelanggan

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myresult = mycol.find({ "address": { "$regex": "^S" } }).limit(4)

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `customers`.
- `find()` digunakan untuk mencari dokumen berdasarkan kriteria tertentu.
- `$regex` digunakan untuk mencari data berdasarkan pola teks.
- `^S` menunjukkan bahwa pencarian dilakukan pada alamat yang diawali huruf S.
- `limit(4)` membatasi hasil pencarian agar maksimal 4 dokumen ditampilkan.
- `myresult` menyimpan hasil pencarian.
- `for` digunakan untuk melakukan perulangan pada dokumen yang ditemukan.
- `print(x)` menampilkan hasil pencarian ke layar.

## Security and Privacy
Penggunaan metode `limit()` dapat membantu mengontrol jumlah data yang ditampilkan dari database. Hal-hal yang perlu diperhatikan:
- Tentukan jumlah dokumen yang ingin ditampilkan sesuai kebutuhan.
- Pastikan query pencarian sudah sesuai dengan data yang dibutuhkan.
- Gunakan `limit()` agar hasil pencarian tidak menampilkan terlalu banyak dokumen.
- Perhatikan bahwa `limit()` tidak menghapus dokumen dari database.
- Hindari menampilkan data pribadi yang tidak diperlukan.

## Technical Summary
Metode `limit()` pada MongoDB digunakan untuk membatasi jumlah dokumen yang dikembalikan dari sebuah collection. Metode ini menerima satu parameter berupa angka yang menentukan jumlah maksimal dokumen yang ingin ditampilkan. `limit()` dapat digunakan bersama metode `find()` untuk mengambil data sesuai kebutuhan. Selain itu, metode ini juga bisa digabungkan dengan query pencarian agar jumlah hasil yang ditampilkan lebih terarah.

## Specifications
- **Library:** PyMongo
- **Database:** MongoDB
- **Bahasa Pemrograman:** Python
- **Metode:** `limit()`
- **Metode Pendukung:** `find()`
- **Jenis Operasi:** Limit Query Results
- **Parameter:** Jumlah maksimal dokumen
- **Format Data:** BSON (Binary JSON)

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan untuk menjalankan perintah pembatasan hasil pencarian. |
| MongoDB | Database NoSQL tempat dokumen disimpan. |
| PyMongo | Library Python untuk berkomunikasi dengan MongoDB. |
| MongoDB Database | Tempat collection dan dokumen disimpan. |
| MongoDB Collection | Kumpulan dokumen yang dapat diambil menggunakan metode `find()` dan dibatasi dengan `limit()`. |

## Reference
W3Schools. (n.d.). *Python MongoDB Limit*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_limit.asp
