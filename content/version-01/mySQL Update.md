---
date: 2026-12-27T16:00:00+07:00
title: "Python – MySQL Update Table"
group: ""
sorts: 1
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan perintah UPDATE pada Python MySQL untuk memperbarui data dalam tabel serta mencegah SQL Injection."
---

## General
MySQL menyediakan perintah `UPDATE` untuk memperbarui data atau record yang sudah tersimpan di dalam tabel. Perintah ini digunakan ketika pengguna ingin mengubah nilai pada kolom tertentu tanpa harus menghapus dan membuat data baru. Dalam Python, perintah `UPDATE` dapat dijalankan menggunakan library `mysql.connector` dengan bantuan metode `execute()`. Perintah `UPDATE` biasanya menggunakan klausa `WHERE` untuk menentukan record mana yang ingin diperbarui. Jika klausa `WHERE` tidak digunakan, seluruh record dalam tabel akan mengalami perubahan. Setelah melakukan perubahan, metode `commit()` harus dijalankan agar perubahan tersebut benar-benar tersimpan di dalam database.

## Attribute
Beberapa perintah dan metode yang digunakan dalam proses memperbarui data pada MySQL
- `UPDATE` : Digunakan untuk memperbarui data yang sudah ada dalam tabel.
- `SET` : Digunakan untuk menentukan kolom dan nilai baru yang ingin dimasukkan.
- `WHERE` : Digunakan untuk menentukan record yang akan diperbarui.
- `execute()` : Digunakan untuk menjalankan perintah SQL melalui Python.
- `commit()` : Digunakan untuk menyimpan perubahan ke dalam database.
- `rowcount` : Digunakan untuk mengetahui jumlah record yang mengalami perubahan.
- `%s` : Digunakan sebagai placeholder untuk memasukkan nilai ke dalam query dengan lebih aman.

## Example
Berikut adalah lima contoh penggunaan perintah `UPDATE` pada Python MySQL.

### Code Snippet 1 - Memperbarui alamat pelanggan
Contoh ini digunakan untuk mengubah alamat pelanggan dari `"Valley 345"` menjadi `"Canyon 123"`.

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = "UPDATE customers SET address = 'Canyon 123' WHERE address = 'Valley 345'"

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) affected")
```

**Penjelasan kode:**
- `mysql.connector.connect()` digunakan untuk menghubungkan Python dengan database MySQL.
- `mydb.cursor()` digunakan untuk membuat cursor yang menjalankan perintah SQL.
- `UPDATE customers` menentukan tabel yang akan diperbarui.
- `SET address` digunakan untuk mengubah nilai kolom alamat.
- `WHERE address` menentukan alamat pelanggan yang ingin diubah.
- `commit()` menyimpan perubahan ke dalam database.
- `rowcount` menampilkan jumlah record yang mengalami perubahan.

### Code Snippet 2 - Memperbarui nama pelanggan
Contoh ini digunakan untuk mengubah nama pelanggan berdasarkan alamat yang dimiliki.

```python
sql = "UPDATE customers SET name = 'Michael' WHERE address = 'Valley 345'"

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) affected")
```

**Penjelasan kode:**
- `UPDATE customers` menentukan tabel yang akan diperbarui.
- `SET name = 'Michael'` mengubah nama pelanggan menjadi Michael.
- `WHERE address = 'Valley 345'` menentukan pelanggan berdasarkan alamatnya.
- `commit()` menyimpan perubahan ke dalam database.

### Code Snippet 3 - Memperbarui kota pelanggan
Contoh ini digunakan untuk mengubah nama kota pelanggan berdasarkan nama pelanggan.

```python
sql = "UPDATE customers SET city = 'Jakarta' WHERE name = 'John'"

mycursor.execute(sql)

mydb.commit()

print(mycursor.rowcount, "record(s) affected")
```

**Penjelasan kode:**
- `SET city = 'Jakarta'` digunakan untuk mengubah kota menjadi Jakarta.
- `WHERE name = 'John'` menentukan pelanggan yang bernama John.
- `execute()` menjalankan perintah pembaruan data.
- `commit()` menyimpan perubahan ke dalam database.

### Code snippet 4 - Memperbarui alamat menggunakan placeholder
Contoh ini menggunakan placeholder `%s` untuk memasukkan nilai ke dalam query. Cara ini membantu mencegah SQL Injection.

```python
sql = "UPDATE customers SET address = %s WHERE address = %s"

val = ("Canyon 123", "Valley 345")

mycursor.execute(sql, val)

mydb.commit()

print(mycursor.rowcount, "record(s) affected")
```

**Penjelasan kode:**
- `%s` diguunakan sebagai placeholder untuk nilai yang akan dimasukkan ke dalam query.
- `val` berisi dua nilai, yaitu alamat baru dan alamat lama.
- `execute(sql, val)` menjalankan query dengan nilai yang sudah disediakan.
- `commit()` menyimpan perubahan ke dalam database.

### Code Snippet 5 - Memperbarui nomor telepon menggunakan placeholder

Contoh ini digunakan untuk mengubah nomor telepon pelanggan dengan menggunakan placeholder `%s`.

```python
sql = "UPDATE customers SET phone = %s WHERE name = %s"

val = ("081234567890", "Peter")

mycursor.execute(sql, val)

mydb.commit()

print(mycursor.rowcount, "record(s) affected")
```

**Penjelasan kode:**
- `SET phone = %s` menentukan kolom nomor telepon yang akan diperbarui.
- `WHERE name = %s` menentukan pelanggan berdasarkan namanya.
- `val` berisi nomor telepon baru dan nama pelanggan.
- `execute()` menjalankan query menggunakan nilai dari `val`.
- `commit()` menyimpan perubahan ke dalam database.

## Security and Privacy
Dalam penggunaan perintah `UPDATE`, keamanan database perlu diperhatikan agar data tidak berubah secara tidak sengaja atau disalahgunakan. Salah satu hal penting adalah penggunaan klausa `WHERE`. Jika klausa ini tidak dicantumkan, seluruh record dalam tabel dapat mengalami perubahan. Selain itu, penggunaan placeholder `%s` sangat disarankan untuk mencegah SQL Injection. SQL Injection merupakan teknik serangan yang memanfaatkan input berbahaya untuk memanipulasi perintah SQL.

Dengan menggunakan placeholder dan parameter terpisah, nilai yang dimasukkan akan diproses sebagai data, bukan sebagai bagian dari perintah SQL.

## Technical Summary
Perintah `UPDATE` pada Python MySQL digunakan untuk memperbarui record yang sudah tersimpan dalam tabel.

Beberapa hal teknis yang perlu diketahui:
- Library: `mysql.connector`.
- Perintah SQL: `UPDATE`.
- Klausa: `SET` dan `WHERE`.
- Eksekusi query: `execute()`.
- Penyimpanan perubahan: `commit()`.
- Pemeriksaan perubahan: `rowcount`.
- Pencegahan SQL Injection: Placeholder `%s`.

Contoh struktur dasar query:

```python
sql = "UPDATE nama_tabel SET nama_kolom = %s WHERE kondisi = %s"
mycursor.execute(sql, val)
mydb.commit()
```

## Specifications
Spesifikasi penggunaan perintah `UPDATE`:
- Bahasa pemrograman: Python.
- Database: MySQL.
- Library: MySQL Connector/Python.
- Jenis operasi: Data Manipulation Language (DML).
- Fungsi: Memperbarui record dalam tabel.
    - Parameter: Nama kolom, nilai baru, dan kondisi pencarian.
- Metode penyimpanan: `commit()`.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan sebagai bahasa pemrograman. |
| MySQL | Digunakan sebagai sistem database. |
| MySQL Connector/Python | Library untuk menghubungkan Python dengan MySQL. |
| SQL | Bahasa yang digunakan untuk mengelola data database. |
| `UPDATE` | Perintah untuk memperbarui record. |
| `WHERE` | Klausa untuk menentukan record yang diperbarui. |
| `%s` | Placeholder untuk memasukkan nilai secara aman. |

## Reference
W3Schools. (n.d.). *Python MySQL Update Table*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mysql_update.asp