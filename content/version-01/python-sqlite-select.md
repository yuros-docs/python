---
date: 2026-12-29T09:00:00+07:00
title: "python-sqlite-select"
group: "DSA"
sorts: 256
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python SQLite-select-Translation"
---

## General
    Memilih Seluruh Barisan
Gunakan Pernyataan "Select" Untuk Membaca Data Dari Sebuah Tabel, SELECT* Memilih Seluruh Kolom.
Sebuah Contoh Di Halaman Ini Menggunakan Tabel 'Player' 
|Nama| Skor|
|:--- | :--- |
|Emil|120|
|Tobias|95|
|Linus|150| 
|Lene|80|
Agar Contoh Tetap Pendek, Mereka Hanya Menunjukkan Kode Untuk Pernyataan SELECT. Klik "Try it Yourself" Untuk Melihat Kode Lengkap, Yang Juga Membuat Sebuah Tabel Dan Menambahkan Barisan-Barisan. 
Contoh: Pilih Seluruh Baris Dari Tabel Player:
```python
    cur.execute("SELECT * FROM players")
    print(cur.fetchall())
Fetchall()
```
 Mengembalikan Sebuah Daftar Dengan Seluruh Barisnya. Setiap Barisan Adalah Tuple, Dengan Sebuah Nilai Di Urutan Sama Dengan Kolom.
### Perulangan Melewati Barisan
Gunakan Sebuah "For Loop" Untuk Mencetak Satu Barisan Sekali Jalan:
Contoh: Mencetak Setiap Baris Di Garisnya Sendiri:
```python
    cur.execute("SELECT * FROM players")
    for row in cur.fetchall():
  print(row)
```
### Menggunakan Nilai-Nilai DI Sebuah Baris
Setiap Baris Punya Dua Nilai, Jadi Kamu Dapat Unpack Barisan tersebut Menjadi Dua Variabel:
Contoh: Mendapatkan Nama Dan Skor Dari Tiap Baris:
```python
    cur.execute("SELECT * FROM players")
    for name, score in cur.fetchall():
  print(name, "has", score, "points")
```
  ### Memilih Beberapa Kolom
Daripada Memakai *, Tulis Nama Kolom Yang Kamu Inginkan:
Contoh: Hanya Pilih Nama Kolom:
```python
    cur.execute("SELECT name FROM players")
    for row in cur.fetchall():
  print(row[0])
```
Setiap Baris Maih Merupakan Tuple, Tapi Sekarang Hanya Dengan Satu Nilai, Nama. Row[0] Mendapatkan Nilai.

### Mendapatkan Satu Baris
Gunakan Fetchone() Untuk Hanya Mendapatkan Baris Pertama Dari Hasil:
Contoh: Mendapatkan Baris Pertama:
cur.execute("SELECT * FROM players")
print(cur.fetchone())
Jika Tidak Ada Barisan, Fetchone() Tidak Mengembalikan Apa Pun.
#### Catatan: Tanpa ORDER BY, Sqlite Biasanya Menampilkan Baris-Baris Data Sesuai Urutan Penyisipannya, Namun Hal Ini Tidak Dijamin. Anda Akan Mempelajari Cara Mengurutkan Baris-Baris Tersebut Pada Bab ORDER BY Di Sqlite.
### Menghitung Barisan
Gunakan COUNT(*) Untuk Menghitung Barisan. Hasilnya Di Satu Baris Dengan Satu Nilai, Jadi Gunakan fetchone()[0] Untuk Mendapatkan Nomor:
Contoh: Hitung 'Players'
```python
    cur.execute("SELECT COUNT(*) FROM players")
    count = cur.fetchone()[0]
    print(count)
```
## Attribute
|Komponen | Keterangan |
|:--- |:--- |
|cur.fetchall() | menarik semua baris data menjadi sebuah list berisi tuple | 
|Tuple | menyimpan sekumpulan item dalam satu variabel, dengan sifat berurutan (ordered) dan tidak dapat diubah (immutable) setelah dibuat | 

## Example
###  code snippet 1
Pencarian Dasar Nama Pemain Dan Skornya
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE pemain (id INTEGER, nama TEXT, skor INTEGER)")
con.executemany("INSERT INTO pemain VALUES (?, ?, ?)", [
    (1, "Emil", 120),
    (2, "Sari", 350),
    (3, "Budi", 280)
])

cur = con.cursor()
cur.execute("SELECT nama, skor FROM pemain ORDER BY skor DESC LIMIT 2")
print(cur.fetchall())
# Output: [('Sari', 350), ('Budi', 280)]
```
###  code snippet 2

```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE pelanggan (nama TEXT, kota TEXT)")
con.executemany("INSERT INTO pelanggan VALUES (?, ?)", [
    ("Andi", "Jakarta"),
    ("Rina", "Bandung"),
    ("Tono", "Jakarta"),
    ("Wati", "Surabaya")
])

cur = con.cursor()
cur.execute("SELECT DISTINCT kota FROM pelanggan")
print(cur.fetchall())
# Output: [('Jakarta',), ('Bandung',), ('Surabaya',)]

```
###  code snippet 3
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE transaksi (kategori TEXT, nominal INTEGER)")
con.executemany("INSERT INTO transaksi VALUES (?, ?)", [
    ("Makanan", 25000),
    ("Minuman", 10000),
    ("Makanan", 35000),
    ("Minuman", 15000)
])

cur = con.cursor()
cur.execute("""
    SELECT kategori, COUNT(*) AS jumlah_transaksi, SUM(nominal) AS total_uang
    FROM transaksi
    GROUP BY kategori
""")
print(cur.fetchall())
# Output: [('Makanan', 2, 60000), ('Minuman', 2, 25000)]

```
###  code snippet 4

```Python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE users (id INTEGER, nama TEXT)")
con.execute("CREATE TABLE orders (user_id INTEGER, barang TEXT)")

con.executemany("INSERT INTO users VALUES (?, ?)", [(1, "Dina"), (2, "Joko")])
con.executemany("INSERT INTO orders VALUES (?, ?)", [(1, "Laptop"), (1, "Mouse"), (2, "Monitor")])

cur = con.cursor()
cur.execute("""
    SELECT users.nama, orders.barang
    FROM orders
    INNER JOIN users ON orders.user_id = users.id
""")
print(cur.fetchall())
# Output: [('Dina', 'Laptop'), ('Dina', 'Mouse'), ('Joko', 'Monitor')]


```
###  code snippet 5
```python
import sqlite3

con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE log (id INTEGER, pesan TEXT)")
con.executemany("INSERT INTO log VALUES (?, ?)", [(i, f"Aktivitas ke-{i}") for i in range(1, 6)])

cur = con.cursor()
cur.execute("SELECT * FROM log")

# Mengambil 2 baris per batch
while True:
    batch = cur.fetchmany(2)
    if not batch:
        break
    print("Batch:", batch)
# Output:
# Batch: [(1, 'Aktivitas ke-1'), (2, 'Aktivitas ke-2')]
# Batch: [(3, 'Aktivitas ke-3'), (4, 'Aktivitas ke-4')]
# Batch: [(5, 'Aktivitas ke-5')]
```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
|Komponen|Keterangan|
|---|---|
|perangkat|Basic Desktop Computer|
|Runtime|Python 3.x |

## Reference
- W3Schools. (n.d.). Python -SQLite Create Table.  https://www.w3schools.com/python/python_sqlite_select.asp (Diakses pada 29 Desember 2026).
