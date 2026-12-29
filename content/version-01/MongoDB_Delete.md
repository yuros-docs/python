---
date: 2026-12-27T16:00:00+07:00
title: "Python - MongoDB Delete Document"
group: "Python"
sorts: 11
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi cara menghapus satu dokumen, beberapa dokumen, dan seluruh dokumen dalam collection MongoDB menggunakan Python."
---

## General
Dalam MongoDB, kita bisa menghapus dokumen atau data yang tersimpan di dalam sebuah collection menggunakan metode `delete_one()` dan `delete_many()`. Ada dua cara utama untuk menghapus dokumen:
1. **Menghapus satu dokumen:** menggunakan `delete_one()`. Metode ini menghapus satu dokumen yang sesuai dengan kondisi pencarian.
2. **Menghapus banyak dokumen:** menggunakan `delete_many()`. Metode ini menghapus semua dokumen yang sesuai dengan kondisi pencarian.

Jika kondisi pencarian menemukan lebih dari satu dokumen, `delete_one()` hanya akan menghapus satu dokumen pertama yang cocok.

Sementara itu, `delete_many()` akan menghapus semua dokumen yang sesuai dengan kondisi yang diberikan.

## Attribute
| Metode | Keterangan |
|---|---|
| `delete_one()` | Menghapus satu dokumen yang sesuai dengan kondisi pencarian. |
| `delete_many()` | Menghapus semua dokumen yang sesuai dengan kondisi pencarian. |
| `$regex` | Operator untuk mencari data berdasarkan pola teks tertentu. |
| `deleted_count` | Menampilkan jumlah dokumen yang berhasil dihapus. |

## Example

### Code Snippet 1 – Menghapus Satu Dokumen

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"address": "Mountain 21"}

mycol.delete_one(myquery)
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk mengimpor library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `mydb` digunakan untuk memilih database bernama `mydatabase`.
- `mycol` digunakan untuk memilih collection `customers`.
- `myquery` berisi kondisi bahwa dokumen yang ingin dihapus memiliki alamat `Mountain 21`.
- `delete_one(myquery)` digunakan untuk menghapus satu dokumen yang cocok dengan kondisi tersebut.

### Code Snippet 2 – Menghapus Dokumen Berdasarkan Nama

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"name": "Budi"}

mycol.delete_one(myquery)
```

**Penjelasan kode:**
- `myquery` menentukan dokumen yang memiliki nama `Budi`.
- `delete_one(myquery)` menghapus satu dokumen yang cocok dengan nama tersebut.
- Jika ada beberapa dokumen dengan nama yang sama, hanya satu dokumen yang akan dihapus.

### Code Snippet 3 - Menghapus banyak dokumen berdasarkan awalan alamat

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"address": {"$regex": "^S"}}

x = mycol.delete_many(myquery)

print(x.deleted_count, "documents deleted.")
```

**Penjelasan kode:**
- `$regex` digunakan untuk mencari alamat berdasarkan pola teks.
- `^S` berarti teks alamat harus diawali dengan huruf S.
- `delete_many(myquery)` menghapus semua dokumen yang alamatnya diawali huruf S.
- `x.deleted_count` digunakan untuk mengetahui jumlah dokumen yang berhasil dihapus.
- `print()` menampilkan jumlah dokumen yang telah dihapus.

### Code Snippet 4 - Menghapus banyak dokumen berdasarkan kota

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

myquery = {"city": "Jakarta"}

x = mycol.delete_many(myquery)

print(x.deleted_count, "documents deleted.")
```

**Penjelasa kode:**
- `myquery` menentukan dokumen yang memiliki kota `Jakarta`.
- `delete_many(myquery)` menghapus semua dokumen yang memiliki nilai kota tersebut.
- `x.deleted_count` digunakan untuk mengetahui jumlah dokumen yang berhasil dihapus.
- Contoh ini mengasumsikan collection memiliki field bernama `city`.

### Code Snippet 5 - Menghapus semua dokumen dalam collection

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

x = mycol.delete_many({})

print(x.deleted_count, "documents deleted.")
```

**Penjelasan:**
- `delete_many({})` menggunakan query kosong untuk memilih semua dokumen dalam collection.
- Karena tidak ada kondisi tertentu, seluruh dokumen dalam collection `customers` akan dihapus.
- `x.deleted_count` digunakan untuk mengetahui jumlah dokumen yang berhasil dihapus.
- Perlu diperhatikan bahwa metode ini hanya menghapus dokumennya, bukan collection-nya.

## Security and Privacy
Penghapusan dokumen harus dilakukan dengan hati-hati karena data yang sudah dihapus tidak selalu bisa dikembalikan.
Beberapa hal yang perlu diperhatikan:
- Pastikan kondisi pencarian sudah benar sebelum menjalankan perintah penghapusan.
- Gunakan `delete_one()` jika hanya ingin menghapus satu dokumen.
- Gunakan `delete_many()` jika memang ingin menghapus beberapa dokumen sekaligus.
- Hindari menggunakan query kosong `{}` jika tidak ingin menghapus seluruh dokumen.
- Pastikan memiliki izin akses yang sesuai untuk menghapus data dalam database.

## Technical Summary
MongoDB menyediakan dua metode utama untuk menghapus dokumen menggunakan Python, yaitu `delete_one()` dan `delete_many()`. `delete_one()` digunakan untuk menghapus satu dokumen yang sesuai dengan kondisi pencarian. Sementara itu, `delete_many()` digunakan untuk menghapus semua dokumen yang sesuai dengan kondisi tersebut. Jika ingin menghapus seluruh dokumen dalam collection, kita bisa menggunakan `delete_many({})`. Jumlah dokumen yang berhasil dihapus dapat diketahui melalui atribut `deleted_count`.

## Specifications
- **Library:** PyMongo
- **Database:** MongoDB
- **Bahasa Pemrograman:** Python
- **Metode Penghapusan:** `delete_one()` dan `delete_many()`
- **Format Data:** BSON (Binary JSON)
- **Jenis Operasi:** Delete

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan untuk menjalankan perintah penghapusan data. |
| MongoDB | Database NoSQL tempat dokumen disimpan. |
| PyMongo | Library Python untuk berkomunikasi dengan MongoDB. |
| MongoDB Collection | Tempat penyimpanan dokumen yang akan dihapus. |
| `$regex` | Operator untuk mencari dokumen berdasarkan pola teks. |

## Reference
W3Schools. (n.d.). *Python MongoDB Delete Document*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_delete.asp
