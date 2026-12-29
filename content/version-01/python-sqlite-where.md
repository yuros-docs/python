---
date: 2026-12-29
title: "python-sqlite-where"
group: "DSA"
sorts: 
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python SQLite-where-Translation"
---

## General
## Menyaring Barisan/ Filter Rows
Gunakan WHERE Untuk Memilih Barisan Yang Hanya Coock Dengan Suatu Kondisi.
Salah Satu Contoh Di Halaman Ini Menggunakan Tabel Player: 
|Nama| Skor|
|:--- |:--- |
|Emil|120|
|Tobias|95|
|Linus|150| 
|Lene|80|
Untuk Mempertahankan Contohnya Agar Tetap Pendek, Mereka Hanya Menampilkan Kode Untuk Pernyataan SELECT. Klik " Try it Yourself" Untuk Melihat Kode Lengkap, yang Juga Membuat Tabel Dan Menambahkan Barisan.
Contoh: Pilih Para Pemain Dengan Skor Lebih Dari 100: 
```Python
cur.execute("""
  SELECT * FROM players
  WHERE score > 100
""")
for row in cur.fetchall():
  print(row)
  ```
### Operators
  Kamu Dapat Menggunakan Operator Berikut Di Kondisi WHERE:
OPerator|Deskripsi
=|Sebanding|
!=|Tidak Sebanding|
>|Lebih Besar Dari|
<|Lebih Kecil Dari|
>=|Lebih Besar Atau Sebanding|
<=|Kurang Daripada Atau Sebanding|
Catatan: Di SQL, Sebanding Ditulis Dengan Satu =. Di Python, Ditulis Dengan dua:==.

### Menemukan Text
Nilai Teks Ditulis Di Tanda Petik tunggal:
Contoh: Memilih Pemain Bernama Linus:
```python 
cur.execute("""
  SELECT * FROM players
  WHERE name = 'Linus'
""")
print(cur.fetchall())
```
### Menggunakan Sebuah Nilai Dari Sebuah Variabel
Gunakan Sebuah ? Penampung, Seperti Yang Kmau Pelajari Di SQLite Insert Chapter:
 Contoh: Pilih Pemain Dengan NAMA Di Variabel Nama:
 ```python
name = "Linus"

cur.execute(
  "SELECT * FROM players WHERE name = ?",
  (name,)
)
print(cur.fetchall())
```python 
#### Catatan: 
Nilai-Nilainya Harus Berupa *Tuple*, Meskipun Hanya Terdapat Satu Nilai. *Tuple* Dengan Satu Nilai Memerlukan Tanda Koma: `(Name,)`. Tanpa Tanda Koma Tersebut, `(Name)` Hanyalah Sebuah *String* Di Dalam Tanda Kurung, Yang Akan Menyebabkan Munculnya *Error*.
### AND and OR
Gunakan AND Saat Kedau Kondisi Harus Benar, Dan OR Saat Salah Satunya Cukup:
Contoh: Pilih Pemain Dengan Skor Between AND 130:
```python 
cur.execute("""
  SELECT * FROM players
  WHERE score > 90 AND score < 130
""")
for row in cur.fetchall():
  print(row)
### Cari Dengan LIKE
Gunakan LIKE Untuk Mencari Sebuah pola Di Teks. Simbol % Berarti Nomor Apapun Di Karakter 
Contoh: Pilih Satu Players Yang Namanya Mulai Dari L:
```python 
cur.execute("""
  SELECT * FROM players
  WHERE name LIKE 'L%'
""")
for row in cur.fetchall():
  print(row)
```
  Variabel 'L%' Mencocokkan Teks Yang Muai Dari Huruf L, Dan '%s' Mencocokkan teks Yang Berakhir Dengan s.
  Di SQLite, LIKE Tidak Peduli Dengan Huruf Besar Dan Huruf kecil Untuk Huruf Huruf Bahasa Inggris, Jadi '1%' Memeberikan Hasil Yang Sama
## Attribute
Komponen | Keterangan |
|:--- |:--- |
|cur.Fetchall | mengambil semua sisa baris data hasil eksekusi perintah SQL |

## Example
###  code snipet 1
Pencarian Basic
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
con.executemany("INSERT INTO pemain VALUES (?, ?)", [("Emil", 120), ("Sari", 250), ("Budi", 180)])

cur = con.cursor()
cur.execute("SELECT * FROM pemain WHERE nama = ?", ("Sari",))
print(cur.fetchall())
# Output: [('Sari', 250)]

```
###  code snipet 2

```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE produk (nama TEXT, kategori TEXT, harga INTEGER)")
con.executemany("INSERT INTO produk VALUES (?, ?, ?)", [
    ("Kopi", "Minuman", 15000),
    ("Teh", "Minuman", 8000),
    ("Roti", "Makanan", 12000)
])

cur = con.cursor()
cur.execute("SELECT * FROM produk WHERE kategori = ? AND harga >= ?", ("Minuman", 10000))
print(cur.fetchall())
# Output: [('Kopi', 'Minuman', 15000)]

```
###  code snipet 3
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE buku (judul TEXT, penulis TEXT)")
con.executemany("INSERT INTO buku VALUES (?, ?)", [
    ("Belajar Python Dasar", "Andi"),
    ("Mahir SQLite dan Python", "Budi"),
    ("Desain Web Modern", "Citra")
])

kata_kunci = "Python"
cur = con.cursor()
cur.execute("SELECT * FROM buku WHERE judul LIKE ?", (f"%{kata_kunci}%",))
print(cur.fetchall())
# Output: [('Belajar Python Dasar', 'Andi'), ('Mahir SQLite dan Python', 'Budi')]

```
###  code snipet 4

```Python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE buku (judul TEXT, penulis TEXT)")
con.executemany("INSERT INTO buku VALUES (?, ?)", [
    ("Belajar Python Dasar", "Andi"),
    ("Mahir SQLite dan Python", "Budi"),
    ("Desain Web Modern", "Citra")
])

kata_kunci = "Python"
cur = con.cursor()
cur.execute("SELECT * FROM buku WHERE judul LIKE ?", (f"%{kata_kunci}%",))
print(cur.fetchall())
# Output: [('Belajar Python Dasar', 'Andi'), ('Mahir SQLite dan Python', 'Budi')]


```
###  code snipet 5
```Python

import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE karyawan (nama TEXT, kota TEXT)")
con.executemany("INSERT INTO karyawan VALUES (?, ?)", [
    ("Rina", "Jakarta"),
    ("Tono", "Bandung"),
    ("Wati", "Surabaya"),
    ("Joko", "Tangerang")
])

daftar_kota = ["Jakarta", "Tangerang"]
placeholders = ", ".join(["?"] * len(daftar_kota))

cur = con.cursor()
cur.execute(f"SELECT * FROM karyawan WHERE kota IN ({placeholders})", daftar_kota)
print(cur.fetchall())
# Output: [('Rina', 'Jakarta'), ('Joko', 'Tangerang')]

```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
Basic Desktop Computer

## Reference
- W3Schools. (n.d.). Python -SQLite Where part. https://www.w3schools.com/python/python_sqlite_where.asp (Diakses pada 29 Desember 2026).