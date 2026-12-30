---
date: 2026-12-27T13:04:00+07:00
title: "python sqlite delete"
group: "python"
sorts: 107
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Materi tentang penggunaan perintah DELETE pada Python SQLite untuk menghapus data di dalam tabel database."
---

## General

Materi tentang penggunaan perintah DELETE pada Python SQLite untuk menghapus data yang sudah tersimpan di dalam tabel database. Perintah ini dapat digunakan untuk menghapus satu, beberapa, atau seluruh data sesuai kebutuhan. Untuk memilih data tertentu, digunakan kondisi melalui klausa WHERE.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi dalam penggunaan perintah DELETE pada database SQLite. | Melindungi data dari penghapusan oleh pihak yang tidak berwenang serta memastikan penghapusan dilakukan dengan hati-hati menggunakan kondisi WHERE. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Menjaga agar data yang dihapus sesuai dengan data yang memang sudah tidak diperlukan. |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Mengurangi risiko SQL Injection dengan menggunakan parameter (?) saat memasukkan nilai ke dalam perintah DELETE. |
| Delete Control | Aspek pengendalian proses penghapusan data. | Membatasi baris yang akan dihapus agar tidak seluruh data dalam tabel terhapus secara tidak sengaja. |

## Example

### Code snippet 1

#### Menghapus satu data siswa

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 90)")
kursor.execute("INSERT INTO siswa VALUES ('Budi', 70)")

kursor.execute("DELETE FROM siswa WHERE nama = 'Rani'")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())
```

Output:

```text
[('Dina', 90), ('Budi', 70)]
```

#### Menghapus siswa dengan nilai di bawah 75

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 60)")
kursor.execute("INSERT INTO siswa VALUES ('Budi', 70)")

kursor.execute("DELETE FROM siswa WHERE nilai < 75")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())
```

Output:

```text
[('Rani', 80)]
```

#### Menghapus semua data siswa

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE siswa (nama TEXT, nilai INTEGER)")
kursor.execute("INSERT INTO siswa VALUES ('Rani', 80)")
kursor.execute("INSERT INTO siswa VALUES ('Dina', 90)")

kursor.execute("DELETE FROM siswa")

kursor.execute("SELECT * FROM siswa")
print(kursor.fetchall())
```

Output:

```text
[]
```

### Code snippet 2

#### Menghapus satu data buku

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Laskar Pelangi', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Bumi', 60000)")
kursor.execute("INSERT INTO buku VALUES ('Dilan', 45000)")

kursor.execute("DELETE FROM buku WHERE judul = 'Dilan'")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())
```

Output:

```text
[('Laskar Pelangi', 50000), ('Bumi', 60000)]
```

#### Menghapus buku dengan harga di bawah 30.000

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Novel A', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Novel B', 25000)")
kursor.execute("INSERT INTO buku VALUES ('Novel C', 20000)")

kursor.execute("DELETE FROM buku WHERE harga < 30000")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())
```

Output:

```text
[('Novel A', 50000)]
```

#### Menghapus semua data buku

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE buku (judul TEXT, harga INTEGER)")
kursor.execute("INSERT INTO buku VALUES ('Novel A', 50000)")
kursor.execute("INSERT INTO buku VALUES ('Novel B', 40000)")

kursor.execute("DELETE FROM buku")

kursor.execute("SELECT * FROM buku")
print(kursor.fetchall())
```

Output:

```text
[]
```

### Code snippet 3

#### Menghapus satu data barang

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 20)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 15)")
kursor.execute("INSERT INTO barang VALUES ('Penghapus', 10)")

kursor.execute("DELETE FROM barang WHERE nama = 'Penghapus'")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())
```

Output:

```text
[('Pensil', 20), ('Buku', 15)]
```

#### Menghapus barang yang stoknya habis

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 10)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 0)")
kursor.execute("INSERT INTO barang VALUES ('Pulpen', 0)")

kursor.execute("DELETE FROM barang WHERE stok = 0")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())
```

Output:

```text
[('Pensil', 10)]
```

#### Menghapus semua data barang

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE barang (nama TEXT, stok INTEGER)")
kursor.execute("INSERT INTO barang VALUES ('Pensil', 10)")
kursor.execute("INSERT INTO barang VALUES ('Buku', 20)")

kursor.execute("DELETE FROM barang")

kursor.execute("SELECT * FROM barang")
print(kursor.fetchall())
```

Output:

```text
[]
```

### Code snippet 4

#### Menghapus satu data anggota

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Andi', 19)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 20)")
kursor.execute("INSERT INTO anggota VALUES ('Dimas', 18)")

kursor.execute("DELETE FROM anggota WHERE umur = 18")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())
```

Output:

```text
[('Andi', 19), ('Salsa', 20)]
```

#### Menghapus anggota yang usianya di bawah 18 tahun

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Rina', 20)")
kursor.execute("INSERT INTO anggota VALUES ('Doni', 17)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 16)")

kursor.execute("DELETE FROM anggota WHERE umur < 18")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())
```

Output:

```text
[('Rina', 20)]
```

#### Menghapus semua data anggota

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE anggota (nama TEXT, umur INTEGER)")
kursor.execute("INSERT INTO anggota VALUES ('Andi', 19)")
kursor.execute("INSERT INTO anggota VALUES ('Salsa', 20)")

kursor.execute("DELETE FROM anggota")

kursor.execute("SELECT * FROM anggota")
print(kursor.fetchall())
```

Output:

```text
[]
```

### Code snippet 5

#### Menghapus koleksi berdasarkan tahun terbit

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
kursor.execute("INSERT INTO koleksi VALUES ('Sejarah Indonesia', 2010)")
kursor.execute("INSERT INTO koleksi VALUES ('Ilmu Perpustakaan', 2020)")
kursor.execute("INSERT INTO koleksi VALUES ('Teknologi Informasi', 2015)")

kursor.execute("DELETE FROM koleksi WHERE tahun = 2010")

kursor.execute("SELECT * FROM koleksi")
print(kursor.fetchall())
```

Output:

```text
[('Ilmu Perpustakaan', 2020), ('Teknologi Informasi', 2015)]
```

#### Menghapus koleksi lama

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE koleksi (judul TEXT, tahun INTEGER)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku A', 2000)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku B', 2020)")
kursor.execute("INSERT INTO koleksi VALUES ('Buku C', 2005)")

kursor.execute("DELETE FROM koleksi WHERE tahun < 2010")

kursor.execute("SELECT * FROM koleksi")
print(kursor.fetchall())
```

Output:

```text
[('Buku B', 2020)]
```

#### Menghapus semua data peminjaman

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE peminjaman (nama TEXT, buku TEXT)")
kursor.execute("INSERT INTO peminjaman VALUES ('Rani', 'Katalogisasi')")
kursor.execute("INSERT INTO peminjaman VALUES ('Dimas', 'Kearsipan')")

kursor.execute("DELETE FROM peminjaman")

kursor.execute("SELECT * FROM peminjaman")
print(kursor.fetchall())
```

Output:

```text
[]
```

## Security and Privacy

- Periksa kondisi WHERE sebelum menjalankan DELETE. Tanpa WHERE, seluruh baris dalam tabel akan terhapus.
- Gunakan parameter (?) jika nilai berasal dari input pengguna untuk mencegah SQL Injection:

```python
kursor.execute("DELETE FROM siswa WHERE nama = ?", (nama,))
koneksi.commit()
```

- Pada database berbentuk file, panggil `koneksi.commit()` agar penghapusan tersimpan (pada pengaturan bawaan modul sqlite3).
- Cadangkan database sebelum menghapus data penting dan batasi akses ke file database.

## Technical Summary

Materi ini membahas penggunaan perintah DELETE pada Python SQLite. Alurnya: membuat koneksi, membuat cursor, menjalankan perintah DELETE dengan `execute()`, lalu memeriksa hasilnya dengan SELECT dan `fetchall()`. Contoh menggunakan database sementara (`:memory:`) sehingga data hilang ketika koneksi ditutup.

## Spesifications

- Bahasa pemrograman: Python 3
- Modul: sqlite3 (bagian dari pustaka standar Python)
- Database: SQLite
- Jenis perintah SQL: Data Manipulation Language (DML)
- Sintaks dasar: `DELETE FROM nama_tabel WHERE kondisi;`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python 3 | Didukung | Menggunakan modul bawaan sqlite3. |
| SQLite | Didukung | Database yang digunakan pada seluruh contoh. |
| Windows, macOS, Linux | Didukung | Dapat dijalankan selama Python beserta modul sqlite3 tersedia. |
| MySQL | Perlu penyesuaian | Sintaks DELETE dasar serupa, tetapi memerlukan driver lain dan penanda parameter umumnya %s. |
| PostgreSQL | Perlu penyesuaian | Sintaks DELETE dasar serupa, tetapi memerlukan driver lain dan penanda parameter umumnya %s. |

## Reference

- Python Software Foundation. (2001). *sqlite3 — DB-API 2.0 interface for SQLite databases*. https://docs.python.org/3/library/sqlite3.html
- SQLite. (2025). *DELETE*. https://www.sqlite.org/lang_delete.html
- W3Schools. (2026). *Python SQLite delete from*. https://www.w3schools.com/python/python_sqlite_delete.asp
