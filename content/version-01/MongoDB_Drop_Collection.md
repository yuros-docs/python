---
date: 2026-12-27T16:00:00+07:00
title: "Python – MongoDB Drop Collection"
group: "Python"
sorts: 12
terms: "programing"
owner: Aulia Rahmawaty
description: "Mempelajari cara menghapus collection dalam MongoDB menggunakan metode drop() pada Python."
---

## General
Dalam MongoDB, collection merupakan tempat untuk menyimpan dokumen atau data. Collection ini bisa dihapus menggunakan metode `drop()`. Metode `drop()` digunakan untuk menghapus sebuah collection beserta seluruh dokumen yang ada di dalamnya. Contohnya, jika kita ingin menghapus collection bernama `customers`, kita cukup memilih collection tersebut lalu menjalankan `drop()`. Metode `drop()` akan mengembalikan nilai `True` jika collection berhasil dihapus dan `False` jika collection tidak ditemukan.

**Perlu diingat:** Menghapus collection berbeda dengan menghapus dokumen. Jika menggunakan `drop()`, seluruh collection akan dihapus, bukan hanya isi datanya.

## Attribute
| Metode | Keterangan |
|---|---|
| `MongoClient()` | Menghubungkan Python dengan server MongoDB. |
| `myclient` | Variabel untuk menyimpan koneksi MongoDB. |
| `mydb` | Variabel untuk memilih database yang digunakan. |
| `mycol` | Variabel untuk memilih collection yang akan dihapus. |
| `drop()` | Menghapus collection beserta seluruh dokumen di dalamnya. |
| `True` | Menandakan collection berhasil dihapus. |
| `False` | Menandakan collection tidak ditemukan sehingga tidak dihapus. |

## Example

### Code Snippet 1 - Menghapus collection customers

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

mycol.drop()
```

**Penjelasan kode:**
- `import pymongo` digunakan untuk mengimpor library PyMongo.
- `MongoClient()` digunakan untuk menghubungkan Python dengan MongoDB.
- `mydb` digunakan untuk memilih database bernama `mydatabase`.
- `mycol` digunakan untuk memilih collection `customers`.
- `drop()` digunakan untuk menghapus collection `customers` beserta seluruh dokumen di dalamnya.

### Code Snippet 2 - Menghapus collection products

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["products"]

mycol.drop()
```

**Penjelasan kode:**
- `mydb` memilih database `mydatabase`.
- `mycol` memilih collection bernama `products`.
- `drop()` menghapus collection `products` beserta seluruh datanya.

### Code Snippet 3 - Menghapus collection students

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["students"]

mycol.drop()
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `students`.
- `drop()` menghapus collection tersebut dari database.
- Seluruh dokumen yang tersimpan di dalam collection juga ikut terhapus.

### Code Snippet 4 – Menghapus Collection Orders

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["orders"]

mycol.drop()
```

**Penjelasan kode:**
- `mydb` memilih database yang digunakan.
- `mycol` memilih collection `orders`.
- `drop()` menghapus collection `orders` beserta seluruh dokumen di dalamnya.

### Code Snippet 5 - Menampilkan status penghapusan collection

```python
import pymongo

myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]

result = mycol.drop()

if result:
    print("Collection berhasil dihapus.")
else:
    print("Collection tidak ditemukan.")
```

**Penjelasan kode:**
- `mycol` digunakan untuk memilih collection `customers`.
- `drop()` menjalankan proses penghapusan collection.
- `result` menampung hasil dari operasi tersebut.
- `if result` digunakan untuk memeriksa apakah collection berhasil dihapus.
- `print()` menampilkan pesan sesuai hasil penghapusan.

**Catatan:** Contoh kelima merupakan ilustrasi pemeriksaan hasil. Pada PyMongo, `Collection.drop()` tidak mengembalikan nilai `True` atau `False` seperti yang disebutkan dalam materi W3Schools. Jika collection tidak ditemukan, operasi drop umumnya tetap tidak menghasilkan error.

## Security and Privacy
Penghapusan collection perlu dilakukan dengan hati-hati karena seluruh dokumen di dalamnya akan ikut terhapus.

Hal-hal yang perlu diperhatikan:
- Pastikan nama collection yang dipilih sudah benar.
- Periksa kembali isi collection sebelum menjalankan `drop()`.
- Jangan menghapus collection yang masih menyimpan data penting.
- Pastikan memiliki izin akses untuk menghapus collection.
- Buat cadangan data terlebih dahulu jika data masih dibutuhkan.

## Technical Summary
Metode `drop()` pada MongoDB digunakan untuk menghapus collection beserta seluruh dokumen yang tersimpan di dalamnya. Untuk menggunakannya, kita perlu menghubungkan Python dengan MongoDB, memilih database, memilih collection, lalu menjalankan `drop()`. Berbeda dengan `delete_many({})` yang hanya menghapus seluruh dokumen, `drop()` menghapus collection itu sendiri.

## Specifications
- **Library:** PyMongo
- **Database:** MongoDB
- **Bahasa Pemrograman:** Python
- **Metode:** `drop()`
- **Jenis Operasi:** Delete Collection
- **Format Data:** BSON (Binary JSON)

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan untuk menjalankan perintah penghapusan collection. |
| MongoDB | Database NoSQL tempat collection disimpan. |
| PyMongo | Library Python untuk berkomunikasi dengan MongoDB. |
| MongoDB Database | Tempat collection disimpan. |
| MongoDB Collection | Kumpulan dokumen yang dapat dihapus menggunakan `drop()`. |

## Reference
W3Schools. (n.d.). *Python MongoDB Drop Collection*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mongodb_drop_collection.asp
