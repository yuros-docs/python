---
date: 2026-12-27T13:04:00+07:00
title: "python sqlite project"
group: "python"
sorts: 1
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Materi tentang pembuatan program daftar tugas (To-Do List) menggunakan Python dan SQLite untuk menambahkan tugas, menampilkan daftar tugas, menandai tugas yang sudah selesai, dan menghapus tugas."
---

## General

Materi tentang pembuatan proyek sederhana berupa daftar tugas (To-Do List) menggunakan Python. Proyek ini memungkinkan pengguna untuk menambahkan, menampilkan, memperbarui status, dan menghapus daftar tugas yang tersimpan dalam database.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| CREATE TABLE | Perintah SQL untuk membuat tabel. | Menyiapkan tempat penyimpanan tugas. |
| INSERT | Perintah SQL untuk menambahkan data. | Menambahkan tugas baru. |
| SELECT | Perintah SQL untuk mengambil data. | Menampilkan daftar tugas. |
| UPDATE | Perintah SQL untuk mengubah data. | Menandai status tugas. |
| DELETE | Perintah SQL untuk menghapus data. | Menghapus tugas. |
| input() | Fungsi Python untuk menerima masukan. | Meminta data dari pengguna. |

## Example

Setiap contoh memakai database sementara (`:memory:`), sehingga dapat dijalankan sendiri-sendiri. Data akan hilang setelah koneksi ditutup.

### Code snippet 1: membuat tabel

#### Membuat tabel tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("""
CREATE TABLE tugas (
    id INTEGER PRIMARY KEY,
    judul TEXT,
    selesai INTEGER
)
""")

print("Tabel berhasil dibuat")

koneksi.close()
```

Output:

```text
Tabel berhasil dibuat
```

#### Membuat tabel kegiatan

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("""
CREATE TABLE kegiatan (
    id INTEGER PRIMARY KEY,
    nama TEXT
)
""")

print("Tabel kegiatan berhasil dibuat")

koneksi.close()
```

Output:

```text
Tabel kegiatan berhasil dibuat
```

#### Membuat tabel dengan status

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("""
CREATE TABLE tugas (
    id INTEGER PRIMARY KEY,
    judul TEXT,
    status TEXT
)
""")

print("Tabel berhasil dibuat")

koneksi.close()
```

Output:

```text
Tabel berhasil dibuat
```

#### Membuat tabel dan menambahkan data

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar Python',)]
```

#### Membuat tabel dan menambahkan beberapa data

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")

data = [
    ("Membaca buku",),
    ("Mengerjakan tugas",),
    ("Belajar SQL",)
]

kursor.executemany("INSERT INTO tugas VALUES (?)", data)

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Membaca buku',), ('Mengerjakan tugas',), ('Belajar SQL',)]
```

### Code snippet 2: menampilkan tugas

#### Menampilkan semua tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")
kursor.execute("INSERT INTO tugas VALUES ('Membaca buku')")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar Python',), ('Membaca buku',)]
```

#### Menampilkan judul tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")
kursor.execute("INSERT INTO tugas VALUES ('Membaca buku')")

kursor.execute("SELECT judul FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar Python',), ('Membaca buku',)]
```

#### Menampilkan tugas berdasarkan ID

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (id INTEGER, judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?, ?)",
    [(1, "Belajar Python"), (2, "Mengerjakan tugas")]
)

kursor.execute("SELECT * FROM tugas WHERE id = 1")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[(1, 'Belajar Python')]
```

#### Menampilkan tugas yang belum selesai

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("""
CREATE TABLE tugas (
    judul TEXT,
    selesai INTEGER
)
""")

kursor.executemany(
    "INSERT INTO tugas VALUES (?, ?)",
    [("Belajar SQL", 0), ("Membaca buku", 1)]
)

kursor.execute("SELECT * FROM tugas WHERE selesai = 0")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar SQL', 0)]
```

#### Menampilkan daftar tugas dengan nomor

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?)",
    [("Belajar Python",), ("Membaca buku",), ("Mengerjakan tugas",)]
)

kursor.execute("SELECT * FROM tugas")

for nomor, data in enumerate(kursor.fetchall(), 1):
    print(nomor, data[0])

koneksi.close()
```

Output:

```text
1 Belajar Python
2 Membaca buku
3 Mengerjakan tugas
```

### Code snippet 3: menandai tugas selesai

#### Menandai tugas pertama selesai

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT, selesai INTEGER)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python', 0)")

kursor.execute("UPDATE tugas SET selesai = 1 WHERE judul = 'Belajar Python'")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar Python', 1)]
```

#### Menandai tugas berdasarkan ID

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (id INTEGER, judul TEXT, selesai INTEGER)")
kursor.execute("INSERT INTO tugas VALUES (1, 'Membaca buku', 0)")

kursor.execute("UPDATE tugas SET selesai = 1 WHERE id = 1")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[(1, 'Membaca buku', 1)]
```

#### Menyelesaikan beberapa tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT, selesai INTEGER)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?, ?)",
    [("Belajar SQL", 0), ("Mengerjakan tugas", 0)]
)

kursor.execute("UPDATE tugas SET selesai = 1")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar SQL', 1), ('Mengerjakan tugas', 1)]
```

#### Mengubah status menjadi belum selesai

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT, selesai INTEGER)")
kursor.execute("INSERT INTO tugas VALUES ('Membaca buku', 1)")

kursor.execute("UPDATE tugas SET selesai = 0 WHERE judul = 'Membaca buku'")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Membaca buku', 0)]
```

#### Menampilkan tugas yang sudah selesai

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT, selesai INTEGER)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?, ?)",
    [("Belajar Python", 1), ("Membaca buku", 0)]
)

kursor.execute("SELECT * FROM tugas WHERE selesai = 1")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar Python', 1)]
```

### Code snippet 4: menghapus tugas

#### Menghapus tugas berdasarkan ID

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (id INTEGER, judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES (1, 'Belajar Python')")

kursor.execute("DELETE FROM tugas WHERE id = 1")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[]
```

#### Menghapus tugas berdasarkan judul

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?)",
    [("Membaca buku",), ("Belajar SQL",)]
)

kursor.execute("DELETE FROM tugas WHERE judul = 'Membaca buku'")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Belajar SQL',)]
```

#### Menghapus tugas yang sudah selesai

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT, selesai INTEGER)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?, ?)",
    [("Belajar Python", 1), ("Membaca buku", 0)]
)

kursor.execute("DELETE FROM tugas WHERE selesai = 1")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Membaca buku', 0)]
```

#### Menghapus beberapa tugas berdasarkan kondisi

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?)",
    [("Belajar Python",), ("Belajar SQL",), ("Membaca buku",)]
)

kursor.execute("DELETE FROM tugas WHERE judul LIKE 'Belajar%'")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[('Membaca buku',)]
```

#### Menghapus semua tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?)",
    [("Belajar Python",), ("Membaca buku",)]
)

kursor.execute("DELETE FROM tugas")

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

Output:

```text
[]
```

### Code snippet 5: input dari pengguna

#### Meminta nama tugas dari pengguna

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")

judul = input("Masukkan nama tugas: ")

kursor.execute("INSERT INTO tugas VALUES (?)", (judul,))

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

#### Meminta pengguna melihat daftar tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.executemany(
    "INSERT INTO tugas VALUES (?)",
    [("Belajar Python",), ("Membaca buku",)]
)

input("Tekan Enter untuk melihat tugas: ")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

#### Meminta ID tugas yang ingin diselesaikan

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (id INTEGER, judul TEXT, selesai INTEGER)")
kursor.execute("INSERT INTO tugas VALUES (1, 'Belajar Python', 0)")

nomor = int(input("Masukkan ID tugas: "))

kursor.execute(
    "UPDATE tugas SET selesai = 1 WHERE id = ?", (nomor,)
)

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

#### Meminta ID tugas yang ingin dihapus

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (id INTEGER, judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES (1, 'Membaca buku')")

nomor = int(input("Masukkan ID tugas: "))

kursor.execute("DELETE FROM tugas WHERE id = ?", (nomor,))

koneksi.commit()
kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()
```

#### Membuat menu pilihan tugas

```python
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")

while True:
    print("\n1. Tambah tugas")
    print("2. Lihat tugas")
    print("3. Keluar")

    pilihan = input("Pilih menu: ")

    if pilihan == "1":
        judul = input("Nama tugas: ")
        kursor.execute("INSERT INTO tugas VALUES (?)", (judul,))
        koneksi.commit()

    elif pilihan == "2":
        kursor.execute("SELECT * FROM tugas")
        print(kursor.fetchall())

    elif pilihan == "3":
        break

    else:
        print("Pilihan tidak tersedia.")

koneksi.close()
```

## Security and Privacy

- Gunakan parameter (?) untuk setiap nilai dari input pengguna guna mencegah SQL Injection.
- Validasi input, misalnya pastikan ID berupa angka. Pada contoh, `int()` akan memunculkan error jika pengguna mengetik huruf.
- Periksa kondisi WHERE sebelum menjalankan UPDATE atau DELETE.
- Jika database disimpan ke file, batasi akses ke file tersebut dan cadangkan secara berkala.

## Technical Summary

Materi ini menggunakan Python dan modul sqlite3 untuk membuat program daftar tugas. Program menggunakan perintah SQL CREATE TABLE, INSERT, SELECT, UPDATE, dan DELETE untuk mengelola data tugas. Untuk menyimpan data secara permanen, ganti `":memory:"` dengan nama file seperti `"todo.db"`, gunakan `CREATE TABLE IF NOT EXISTS` dengan satu struktur tabel yang sama, dan panggil `commit()` setelah mengubah data.

## Spesifications

- Bahasa pemrograman: Python 3
- Modul: sqlite3 (bagian dari pustaka standar Python)
- Database: SQLite
- Antarmuka: terminal atau command prompt, menggunakan input() dan print()

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python 3 | Didukung | Menggunakan modul bawaan sqlite3. |
| SQLite | Didukung | Database yang digunakan pada seluruh contoh. |
| Terminal / command prompt | Didukung | Untuk menjalankan input() dan print(). |
| Aplikasi pengelola SQLite | Didukung jika memakai file | Database `:memory:` tidak menghasilkan file yang bisa dibuka. |

## Reference

- Python Software Foundation. (n.d.). *sqlite3 — DB-API 2.0 interface for SQLite databases*. https://docs.python.org/3/library/sqlite3.html
- SQLite. (n.d.). *SQL as understood by SQLite*. https://www.sqlite.org/lang.html
- W3Schools. (n.d.). *Python SQLite project*. https://www.w3schools.com/python/python_sqlite_project.asp
