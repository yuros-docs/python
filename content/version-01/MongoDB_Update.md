---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Update"
group: "Python"
sorts: 13
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi cara memperbarui dokumen dalam MongoDB menggunakan metode update_one() dan update_many() pada Python."
---

## General

Dalam MongoDB, data disimpan dalam bentuk dokumen (*document*) di dalam sebuah collection. Jika ingin mengubah data yang sudah tersimpan, kita bisa menggunakan metode `update_one()` dan `update_many()`.

Metode `update_one()` digunakan untuk memperbarui satu dokumen yang sesuai dengan kriteria pencarian. Jika query menemukan lebih dari satu dokumen, hanya dokumen pertama yang akan diperbarui.

Sementara itu, metode `update_many()` digunakan untuk memperbarui semua dokumen yang memenuhi kriteria query. Untuk menentukan bagian data yang ingin diubah, kita bisa menggunakan operator `$set`.

**Perlu diingat:** Parameter pertama pada kedua metode tersebut merupakan query untuk menentukan dokumen yang akan diperbarui. Parameter kedua merupakan objek yang berisi perubahan nilai pada dokumen.

## Attribute
| Metode / Operator | Keterangan |
|---|---|
| `MongoClient()` | Menghubungkan Python dengan server MongoDB. |
| `myclient` | Variabel untuk menyimpan koneksi MongoDB. |
| `mydb` | Variabel untuk memilih database yang digunakan. |
| `mycol` | Variabel untuk memilih collection yang digunakan. |
| `myquery` | Variabel untuk menyimpan kriteria pencarian dokumen. |
| `newvalues` | Variabel untuk menyimpan nilai baru yang akan diperbarui. |
| `update_one()` | Memperbarui satu dokumen pertama yang sesuai dengan query. |
| `update_many()` | Memperbarui semua dokumen yang sesuai dengan query. |
| `$set` | Operator untuk menentukan nilai baru pada field dokumen. |
| `$regex` | Operator untuk mencari data berdasarkan pola teks tertentu. |
| `^S` | Pola pencarian untuk menemukan teks yang diawali huruf S. |
| `find()` | Mengambil dokumen dari collection. |
| `modified_count` | Menampilkan jumlah dokumen yang berhasil diubah. |

## Example

### Code Snippet 1 - Memperbarui alamat satu pelanggan

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = { "address": "Valley 345" }
newvalues = { "$set": { "address": "Canyon 123" } }

mycol.update_one(myquery, newvalues)

# Menampilkan data customers setelah diperbarui:
for x in mycol.find():
    print(x)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk mengimpor library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `mydb` digunakan untuk memilih database bernama `mydatabase`.
- `mycol` digunakan untuk memilih collection `customers`.
- `myquery` digunakan untuk mencari pelanggan yang memiliki alamat `Valley 345`.
- `newvalues` digunakan untuk menentukan alamat baru, yaitu `Canyon 123`.
- `$set` digunakan untuk mengubah nilai pada field `address`.
- `update_one()` menjalankan proses pembaruan pada satu dokumen yang sesuai dengan query.
- `find()` digunakan untuk mengambil seluruh dokumen setelah proses pembaruan.
- `print(x)` digunakan untuk menampilkan hasil dokumen.

### Code Snippet 2 - Memperbarui nama satu pelanggan

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = { "name": "John" }
newvalues = { "$set": { "name": "Jonathan" } }

mycol.update_one(myquery, newvalues)
```

**Penjelasan kode:**
- `mydb` digunakan untuk memilih database `mydatabase`.
- `mycol` digunakan untuk memilih collection `customers`.
- `myquery` digunakan untuk mencari dokumen pelanggan dengan nama `John`.
- `newvalues` menentukan nama baru, yaitu `Jonathan`.
- `$set` digunakan untuk mengubah nilai pada field `name`.
- `update_one()` memperbarui satu dokumen pertama yang sesuai dengan kriteria pencarian.

### Code Snippet 3 - Memperbarui semua nama pelanggan berdasarkan alamat

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = { "address": { "$regex": "^S" } }
newvalues = { "$set": { "name": "Minnie" } }

x = mycol.update_many(myquery, newvalues)

print(x.modified_count, "documents updated.")
```

**Penjelasan kode:**
- `myquery` digunakan untuk mencari pelanggan yang alamatnya diawali huruf S.
- `$regex` digunakan untuk mencari data berdasarkan pola teks.
- `^S` menunjukkan bahwa pencarian dilakukan pada alamat yang dimulai dengan huruf S.
- `newvalues` menentukan nama baru, yaitu `Minnie`.
- `$set` digunakan untuk mengubah nilai pada field `name`.
- `update_many()` memperbarui semua dokumen yang sesuai dengan kriteria pencarian.
- `modified_count` digunakan untuk mengetahui jumlah dokumen yang berhasil diperbarui.
- `print()` menampilkan jumlah dokumen yang telah diubah.

### Code Snippet 4 - Memperbarui alamat semua pelanggan di kota tertentu

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = { "city": "Jakarta" }
newvalues = { "$set": { "address": "Jakarta Selatan" } }

x = mycol.update_many(myquery, newvalues)

print(x.modified_count, "documents updated.")
```

**Penjelasan kode:**
- `myquery` digunakan untuk mencari semua pelanggan yang memiliki nilai `city` berupa `Jakarta`.
- `newvalues` menentukan alamat baru, yaitu `Jakarta Selatan`.
- `$set` digunakan untuk memperbarui nilai pada field `address`.
- `update_many()` memperbarui seluruh dokumen yang memenuhi kriteria query.
- `modified_count` menampilkan jumlah dokumen yang berhasil diubah.

### Code Snippet 5 - Memperbarui status semua pelanggan

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {}
newvalues = { "$set": { "status": "Active" } }

x = mycol.update_many(myquery, newvalues)

print(x.modified_count, "documents updated.")
```

**Penjelasan kode:**
- `myquery = {}` merupakan query kosong yang digunakan untuk mencocokkan semua dokumen dalam collection.
- `newvalues` menentukan nilai baru pada field `status`, yaitu `Active`.
- `$set` digunakan untuk menambahkan atau memperbarui field `status` pada setiap dokumen.
- `update_many()` memperbarui seluruh dokumen yang ada dalam collection.
- `modified_count` digunakan untuk mengetahui jumlah dokumen yang berhasil mengalami perubahan.
- `print()` menampilkan jumlah dokumen yang telah diperbarui.

## Security and Privacy
Proses pembaruan data perlu dilakukan dengan hati-hati agar tidak mengubah dokumen yang salah. Hal-hal yang perlu diperhatikan:
- Pastikan query yang digunakan sudah sesuai dengan data yang ingin diperbarui.
- Periksa kembali nilai baru sebelum menjalankan perintah update.
- Gunakan `update_one()` jika hanya ingin memperbarui satu dokumen.
- Gunakan `update_many()` jika ingin memperbarui beberapa dokumen sekaligus.
- Hindari menggunakan query kosong pada `update_many()` jika tidak ingin mengubah seluruh dokumen dalam collection.
- Buat cadangan data terlebih dahulu jika data yang diperbarui merupakan data penting.

## Technical Summary
Metode `update_one()` dan `update_many()` pada MongoDB digunakan untuk memperbarui data yang tersimpan dalam collection. `update_one()` hanya mengubah satu dokumen pertama yang sesuai dengan query, sedangkan `update_many()` mengubah semua dokumen yang memenuhi kriteria pencarian. Operator `$set` digunakan untuk menentukan nilai baru pada field yang ingin diperbarui. Selain itu, operator `$regex` dapat digunakan untuk mencari dokumen berdasarkan pola teks tertentu.

## Specifications
- **Library:** PyMongo
- **Database:** MongoDB
- **Bahasa Pemrograman:** Python
- **Metode:** `update_one()` dan `update_many()`
- **Operator:** `$set` dan `$regex`
- **Jenis Operasi:** Update Document
- **Format Data:** BSON (Binary JSON)

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan untuk menjalankan perintah pembaruan data. |
| MongoDB | Database NoSQL tempat dokumen disimpan. |
| PyMongo | Library Python untuk berkomunikasi dengan MongoDB. |
| MongoDB Database | Tempat collection dan dokumen disimpan. |
| MongoDB Collection | Kumpulan dokumen yang dapat diperbarui menggunakan metode update. |

## Reference
W3Schools. (n.d.). *Python MongoDB Update*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_update.asp
