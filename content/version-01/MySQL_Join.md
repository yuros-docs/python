---
date: 2026-12-27T16:00:00+07:00
title: "Python - MySQL Join"
group: ""
sorts: 1
terms: "programing"
owner: Aulia Rahmawaty
description: "Dokumentasi penggunaan JOIN pada Python MySQL untuk menggabungkan data dari dua tabel atau lebih berdasarkan kolom yang saling berhubungan."
---

## General
MySQL menyediakan perintah `JOIN` untuk menggabungkan data dari dua tabel atau lebih berdasarkan kolom yang memiliki hubungan satu sama lain. Perintah ini digunakan ketika pengguna ingin mengambil informasi dari beberapa tabel sekaligus tanpa harus melakukan pencarian secara terpisah. Dalam MySQL, terdapat beberapa jenis JOIN, yaitu `INNER JOIN`, `LEFT JOIN`, dan `RIGHT JOIN`.
    - `INNER JOIN` digunakan untuk menampilkan record yang memiliki kecocokan pada kedua tabel.
    - `LEFT JOIN` digunakan untuk menampilkan seluruh record dari tabel sebelah kiri, termasuk data yang tidak memiliki pasangan pada tabel sebelah kanan.
    - `RIGHT JOIN` digunakan untuk menampilkan seluruh record dari tabel sebelah kanan, termasuk data yang tidak memiliki pasangan pada tabel sebelah kiri.
Contohnya, tabel `users` memiliki kolom `fav` yang berisi ID produk favorit pengguna, sedangkan tabel `products` memiliki kolom `id` sebagai identitas produk. Kedua tabel tersebut dapat digabungkan menggunakan kolom yang saling berhubungan.

## Attribute
Beberapa perintah dan metode yang digunakan dalam penggunaan JOIN pada MySQL:
- `SELECT` : Digunakan untuk mengambil data dari tabel.
- `JOIN` : Digunakan untuk menggabungkan data dari dua tabel atau lebih.
- `INNER JOIN` : Menampilkan data yang memiliki kecocokan pada kedua tabel.
- `LEFT JOIN` : Menampilkan seluruh data dari tabel sebelah kiri dan data yang cocok dari tabel sebelah kanan.
- `RIGHT JOIN` : Menampilkan seluruh data dari tabel sebelah kanan dan data yang cocok dari tabel sebelah kiri.
- `ON` : Digunakan untuk menentukan kondisi hubungan antara dua tabel.
- `AS` : Digunakan untuk memberikan nama alias pada kolom atau tabel.
- `execute()` : Digunakan untuk menjalankan perintah SQL melalui Python.
- `fetchall()` : Digunakan untuk mengambil seluruh hasil query.
- `print()` : Digunakan untuk menampilkan hasil query ke layar.

## Example
Berikut adalah lima contoh penggunaan JOIN pada Python MySQL.

### Code Snippet 1 - Menggabungkan tabel users dan products menggunakan INNER JOIN
Contoh ini digunakan untuk menampilkan nama pengguna beserta nama produk favoritnya. Hanya pengguna yang memiliki produk favorit yang sesuai dengan data pada tabel `products` yang akan ditampilkan.

```python
import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="yourusername",
    password="yourpassword",
    database="mydatabase"
)

mycursor = mydb.cursor()

sql = """
SELECT
    users.name AS user,
    products.name AS favorite
FROM users
INNER JOIN products ON users.fav = products.id
"""

mycursor.execute(sql)

myresult = mycursor.fetchall()

for x in myresult:
    print(x)
```

**Penjelasan kode:**
    - `SELECT` digunaan untuk mengambil kolom nama pengguna dan nama produk.
    - `users.name AS user` memberikan nama alias `user` pada kolom nama pengguna.
    - `products.name AS favorite` memberikan nama alias `favorite` pada kolom nama produk.
    - `FROM users` menentukan tabel utama yang digunakan.
    - `INNER JOIN products` menggabungkan tabel `users` dengan tabel `products`.
    - `ON users.fav = products.id` menentukan hubungan antara kedua tabel berdasarkan ID produk favorit.
    - `fetchall()` mengambil seluruh hasil penggabungan data.

### Code Snippet 2 - Menggabungkan tabel menggunakan JOIN
Contoh ini menggunakan `JOIN` untuk menggabungkan tabel `users` dan `products`. Perintah `JOIN` memiliki hasil yang sama dengan `INNER JOIN` jika tidak ditentukan jenis JOIN lainnya.

```python
sql = """
SELECT
    users.name AS user,
    products.name AS favorite
FROM users
JOIN products ON users.fav = products.id
"""

mycursor.execute(sql)

myresult = mycursor.fetchall()

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `JOIN products` digunakan untuk menggabungkan tabel `users` dengan tabel `products`.
- `ON users.fav = products.id` menentukan hubungan antara kedua tabel.
- Data yang ditampilkan hanya record yang memiliki kecocokan pada kedua tabel.
- `fetchall()` mengambil hasil query untuk ditampilkan.

### Code Snippet 3 - Menggabungkan tabel menggunakan LEFT JOIN
Contoh ini digunakan untuk menampilkan seluruh pengguna, termasuk pengguna yang tidak memiliki produk favorit.

```python
sql = """
SELECT
    users.name AS user,
    products.name AS favorite
FROM users
LEFT JOIN products ON users.fav = products.id
"""

mycursor.execute(sql)

myresult = mycursor.fetchall()

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `LEFT JOIN products` digunakan untuk menggabungkan tabel `users` dengan tabel `products`.
- Seluruh data dari tabel `users` akan tetap ditampilkan.
- Jika pengguna tidak memiliki produk favorit yang cocok, kolom `favorite` akan berisi `NULL`.
- `ON users.fav = products.id` menentukan hubungan antara kedua tabel.
- `fetchall()` mengambil seluruh hasil penggabungan data.

### Code Snippet 4 - Menggabungkan tabel menggunakan RIGHT JOIN
Contoh ini digunakan untuk menampilkan seluruh produk dari tabel `products`, termasuk produk yang tidak memiliki pengguna yang menjadikannya sebagai favorit.

```python
sql = """
SELECT
    users.name AS user,
    products.name AS favorite
FROM users
RIGHT JOIN products ON users.fav = products.id
"""

mycursor.execute(sql)

myresult = mycursor.fetchall()

for x in myresult:
    print(x)
```

**Penjelasan kode:**
    - `RIGHT JOIN products` digunakan untuk menggabungkan tabel `users` dengan tabel `products`.
    - Seluruh data dari tabel `products` akan tetap ditampilkan.
    - Produk yang tidak memiliki pengguna sebagai favorit tetap muncul dalam hasil.
    - Kolom `user` akan berisi `NULL` jika tidak ada pengguna yang cocok.
    - `fetchall()` mengambil seluruh hasil query.

### Code Snippet 5 - Menggabungkan tabel dan mengurutkan hasil
Contoh ini digunakan untuk menampilkan nama pengguna dan produk favoritnya menggunakan `INNER JOIN`, kemudian mengurutkan hasil berdasarkan nama pengguna.

```python
sql = """
SELECT
    users.name AS user,
    products.name AS favorite
FROM users
INNER JOIN products ON users.fav = products.id
ORDER BY users.name ASC
"""

mycursor.execute(sql)

myresult = mycursor.fetchall()

for x in myresult:
    print(x)
```

**Penjelasan kode:**
- `INNER JOIN` digunakan untuk menggabungkan tabel `users` dan `products`.
- `ON users.fav = products.id` menentukan hubungan kedua tabel.
- `ORDER BY users.name ASC` digunakan untuk mengurutkan nama pengguna berdasarkan abjad dari A sampai Z.
- `fetchall()` mengambil seluruh hasil query.
- `print(x)` menampilkan hasil penggabungan data yang sudah diurutkan.

## Security and Privacy
Penggunaan JOIN perlu memperhatikan keamanan dan perlindungan data yang terdapat dalam database. Beberapa hal yang perlu diperhatikan:
- Gunakan hanya kolom yang diperlukan agar informasi yang ditampilkan tidak berlebihan.
- Pastikan hubungan antar tabel menggunakan kolom yang sesuai agar data yang dihasilkan tidak keliru.
- Gunakan placeholder `%s` apabila query JOIN membutuhkan nilai dari input pengguna.
- Terapkan autentikasi dan pengaturan hak akses database untuk melindungi informasi yang tersimpan.

## Technical Summary
JOIN merupakan perintah SQL yang digunakan untuk menggabungkan data dari beberapa tabel berdasarkan hubungan antar kolom. Beberapa hal teknis yang perlu diketahui:
- Bahasa pemrograman: Python.
- Database: MySQL.
- Library: `mysql.connector`.
- Perintah SQL: `JOIN`.
- Kondisi penggabungan: `ON`.
- Jenis JOIN: `INNER JOIN`, `LEFT JOIN`, dan `RIGHT JOIN`.
- Eksekusi query: `execute()`.
- Pengambilan hasil: `fetchall()`.

Perbedaan jenis JOIN:
| Jenis JOIN | Fungsi |
|---|---|
| INNER JOIN | Menampilkan data yang cocok pada kedua tabel. |
| LEFT JOIN | Menampilkan seluruh data dari tabel kiri dan data yang cocok dari tabel kanan. |
| RIGHT JOIN | Menampilkan seluruh data dari tabel kanan dan data yang cocok dari tabel kiri. |

## Specification
Spesifikasi penggunaan JOIN:
- Bahasa pemrograman: Python.
- Sistem database: MySQL.
- Library: MySQL Connector/Python.
- Jenis operasi: Data Query.
- Fungsi utama: Menggabungkan data dari dua tabel atau lebih.
- Kondisi penggabungan: Kolom yang saling berhubungan.
- Metode eksekusi: `execute()`.
- Metode pengambilan hasil: `fetchall()`.

## Compatibility
| Teknologi | Keterangan |
|---|---|
| Python | Digunakan sebagai bahasa pemrograman. |
| MySQL | Digunakan sebagai sistem database. |
| MySQL Connector/Python | Library untuk menghubungkan Python dengan MySQL. |
| SQL | Bahasa untuk mengambil dan mengelola data database. |
| SELECT | Digunakan untuk mengambil data dari tabel. |
| INNER JOIN | Menggabungkan data yang memiliki kecocokan. |
| LEFT JOIN | Mempertahankan seluruh data dari tabel kiri. |
| RIGHT JOIN | Mempertahankan seluruh data dari tabel kanan. |

## Reference
W3Schools. (n.d.). *Python MySQL Join*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_mysql_join.asp
