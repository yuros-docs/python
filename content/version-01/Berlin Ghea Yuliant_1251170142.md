---
date: 2026-12-27T23:17:00+07:00
title: "python sqlite update"
group: "python"
sorts: 1
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Cara memperbarui data dalam tabel SQLite menggunakan Python."
---

## General

Materi tentang penggunaan perintah UPDATE pada Python SQLite untuk mengubah atau memperbarui data yang sudah ada di dalam tabel database. Perintah ini dapat digunakan untuk mengubah isi data sesuai kebutuhan dengan menggunakan kondisi tertentu.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi yang berkaitan dengan perlindungan data dalam database SQLite. | Membantu melindungi data agar tidak diubah oleh pihak yang tidak memiliki izin. Penggunaan kondisi WHERE juga membantu membatasi data yang akan diperbarui. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Memastikan perubahan data dilakukan pada informasi yang tepat sehingga data tetap konsisten dan tidak terjadi perubahan yang tidak diinginkan. |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Mengurangi risiko SQL Injection dengan menggunakan parameter (?) saat memasukkan nilai ke dalam perintah UPDATE. |
| Update Control | Pengaturan terhadap proses pembaruan data dalam tabel. | Mengontrol data yang akan diperbarui menggunakan kondisi tertentu agar tidak semua baris berubah secara tidak sengaja. |

## Example

Setiap snippet berisi empat cara: mengubah data secara langsung, memakai variabel dengan tanda ? sebagai tempat nilai, menambahkan nilai, dan menghitung jumlah data yang berubah dengan `rowcount`.

### Code snippet 1: data siswa

#### Mengubah nilai siswa

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")
cur.execute("INSERT INTO siswa VALUES ('Dina', 90)")

cur.execute("UPDATE siswa SET nilai = 95 WHERE nama = 'Rani'")

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())
```

Output:

```text
[('Rani', 95), ('Dina', 90)]
```

#### Mengubah nilai siswa dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")

nama = "Rani"
nilai = 95

cur.execute("UPDATE siswa SET nilai = ? WHERE nama = ?", (nilai, nama))

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())
```

Output:

```text
[('Rani', 95)]
```

#### Menambahkan nilai siswa

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.execute("INSERT INTO siswa VALUES ('Rani', 80)")

cur.execute("UPDATE siswa SET nilai = nilai + 10 WHERE nama = 'Rani'")

cur.execute("SELECT * FROM siswa")
print(cur.fetchall())
```

Output:

```text
[('Rani', 90)]
```

#### Menghitung data berubah: nilai di bawah 80

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
cur.executemany("INSERT INTO siswa VALUES (?, ?)", [
    ("Rani", 70), ("Dina", 90), ("Budi", 75)
])

cur.execute("UPDATE siswa SET nilai = 80 WHERE nilai < 80")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 2: data buku

#### Mengubah harga buku

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 50000)")
cur.execute("INSERT INTO buku VALUES ('Komik', 20000)")

cur.execute("UPDATE buku SET harga = 60000 WHERE judul = 'Novel'")

cur.execute("SELECT * FROM buku")
print(cur.fetchall())
```

Output:

```text
[('Novel', 60000), ('Komik', 20000)]
```

#### Mengubah harga buku dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 50000)")

judul = "Novel"
harga = 60000

cur.execute("UPDATE buku SET harga = ? WHERE judul = ?", (harga, judul))

cur.execute("SELECT * FROM buku")
print(cur.fetchall())
```

Output:

```text
[('Novel', 60000)]
```

#### Menambahkan jumlah peminjaman buku

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, jumlah INTEGER)")
cur.execute("INSERT INTO buku VALUES ('Novel', 10)")

cur.execute("UPDATE buku SET jumlah = jumlah + 3 WHERE judul = 'Novel'")

cur.execute("SELECT * FROM buku")
print(cur.fetchall())
```

Output:

```text
[('Novel', 13)]
```

#### Menghitung data berubah: harga di bawah Rp30.000

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
cur.executemany("INSERT INTO buku VALUES (?, ?)", [
    ("Novel", 50000), ("Komik", 20000), ("Kamus", 25000)
])

cur.execute("UPDATE buku SET harga = 30000 WHERE harga < 30000")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 3: data barang

#### Mengubah stok barang

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")
cur.execute("INSERT INTO barang VALUES ('Buku', 50)")

cur.execute("UPDATE barang SET stok = 30 WHERE nama = 'Pensil'")

cur.execute("SELECT * FROM barang")
print(cur.fetchall())
```

Output:

```text
[('Pensil', 30), ('Buku', 50)]
```

#### Mengubah stok barang dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")

nama = "Pensil"
stok = 40

cur.execute("UPDATE barang SET stok = ? WHERE nama = ?", (stok, nama))

cur.execute("SELECT * FROM barang")
print(cur.fetchall())
```

Output:

```text
[('Pensil', 40)]
```

#### Menambahkan stok barang

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.execute("INSERT INTO barang VALUES ('Pensil', 20)")

cur.execute("UPDATE barang SET stok = stok + 5 WHERE nama = 'Pensil'")

cur.execute("SELECT * FROM barang")
print(cur.fetchall())
```

Output:

```text
[('Pensil', 25)]
```

#### Menghitung data berubah: stok di bawah 15

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
cur.executemany("INSERT INTO barang VALUES (?, ?)", [
    ("Pensil", 10), ("Buku", 50), ("Pulpen", 12)
])

cur.execute("UPDATE barang SET stok = 20 WHERE stok < 15")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 4: data anggota dan tabungan

#### Mengubah umur anggota

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Andi', 18)")
cur.execute("INSERT INTO anggota VALUES ('Rina', 20)")

cur.execute("UPDATE anggota SET umur = 19 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())
```

Output:

```text
[('Andi', 19), ('Rina', 20)]
```

#### Mengubah umur anggota dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.execute("INSERT INTO anggota VALUES ('Dina', 18)")

nama = "Dina"
umur = 19

cur.execute("UPDATE anggota SET umur = ? WHERE nama = ?", (umur, nama))

cur.execute("SELECT * FROM anggota")
print(cur.fetchall())
```

Output:

```text
[('Dina', 19)]
```

#### Menambahkan saldo tabungan

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE tabungan (nama TEXT, saldo INTEGER)")
cur.execute("INSERT INTO tabungan VALUES ('Dina', 100000)")

cur.execute("UPDATE tabungan SET saldo = saldo + 50000 WHERE nama = 'Dina'")

cur.execute("SELECT * FROM tabungan")
print(cur.fetchall())
```

Output:

```text
[('Dina', 150000)]
```

#### Menghitung data berubah: umur di bawah 20 tahun

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
cur.executemany("INSERT INTO anggota VALUES (?, ?)", [
    ("Andi", 18), ("Rina", 22), ("Doni", 19)
])

cur.execute("UPDATE anggota SET umur = 20 WHERE umur < 20")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

### Code snippet 5: data koleksi dan pemain

#### Mengubah tahun terbit buku

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")
cur.execute("INSERT INTO koleksi VALUES ('Hujan', 2016)")

cur.execute("UPDATE koleksi SET tahun = 2015 WHERE judul = 'Bumi'")

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())
```

Output:

```text
[('Bumi', 2015), ('Hujan', 2016)]
```

#### Mengubah tahun terbit dengan variabel

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
cur.execute("INSERT INTO koleksi VALUES ('Bumi', 2014)")

judul = "Bumi"
tahun = 2018

cur.execute("UPDATE koleksi SET tahun = ? WHERE judul = ?", (tahun, judul))

cur.execute("SELECT * FROM koleksi")
print(cur.fetchall())
```

Output:

```text
[('Bumi', 2018)]
```

#### Menambahkan poin permainan

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.execute("INSERT INTO pemain VALUES ('Andi', 50)")

cur.execute("UPDATE pemain SET skor = skor + 20 WHERE nama = 'Andi'")

cur.execute("SELECT * FROM pemain")
print(cur.fetchall())
```

Output:

```text
[('Andi', 70)]
```

#### Menghitung data berubah: skor di bawah 100

```python
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("CREATE TABLE pemain (nama TEXT, skor INTEGER)")
cur.executemany("INSERT INTO pemain VALUES (?, ?)", [
    ("Andi", 80), ("Rani", 120), ("Doni", 90)
])

cur.execute("UPDATE pemain SET skor = skor + 10 WHERE skor < 100")

print(cur.rowcount, "data berhasil diubah")
```

Output:

```text
2 data berhasil diubah
```

## Security and Privacy

- Periksa kondisi WHERE sebelum menjalankan UPDATE. Tanpa WHERE, seluruh baris dalam tabel akan berubah.
- Gunakan parameter (?) untuk nilai yang berasal dari input pengguna guna mencegah SQL Injection.
- Pada database berbentuk file, panggil `con.commit()` agar perubahan tersimpan (pada pengaturan bawaan modul sqlite3).
- Cadangkan database sebelum memperbarui data penting dan batasi akses ke file database.

## Technical Summary

Materi ini membahas penggunaan perintah UPDATE pada Python SQLite untuk memperbarui data yang sudah tersimpan di dalam tabel database. Pembaruan dapat dilakukan pada kolom tertentu maupun berdasarkan kondisi yang ditentukan menggunakan WHERE.

## Spesifications

- Bahasa pemrograman: Python 3
- Modul: sqlite3 (bagian dari pustaka standar Python)
- Database: SQLite
- Jenis perintah SQL: Data Manipulation Language (DML)
- Sintaks dasar: `UPDATE nama_tabel SET kolom = nilai WHERE kondisi;`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python 3 | Didukung | Menggunakan modul bawaan sqlite3. |
| SQLite | Didukung | Database yang digunakan pada seluruh contoh. |
| Windows, macOS, Linux | Didukung | Dapat dijalankan selama Python beserta modul sqlite3 tersedia. |
| MySQL | Perlu penyesuaian | Sintaks UPDATE dasar serupa, tetapi memerlukan driver lain dan penanda parameter umumnya %s. |
| PostgreSQL | Perlu penyesuaian | Sintaks UPDATE dasar serupa, tetapi memerlukan driver lain dan penanda parameter umumnya %s. |

## Reference

- Python Software Foundation. (n.d.). *sqlite3 — DB-API 2.0 interface for SQLite databases*. https://docs.python.org/3/library/sqlite3.html
- SQLite. (n.d.). *UPDATE*. https://www.sqlite.org/lang_update.html
- W3Schools. (n.d.). *Python SQLite update table*. https://www.w3schools.com/python/python_sqlite_update.asp
