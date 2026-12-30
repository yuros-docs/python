---
date: 2026-12-27T13:04:00+07:00
title: "python sqlite save to file"
group: "python"
sorts: 108
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Materi tentang cara menyimpan database ke dalam sebuah file agar data yang telah dibuat tidak hilang ketika program ditutup dan dapat digunakan kembali saat dibutuhkan."
---

## General

Materi tentang cara menyimpan database SQLite ke dalam sebuah file menggunakan Python. Dengan memberikan nama file pada `sqlite3.connect()`, data tetap tersimpan setelah program ditutup dan dapat dibuka, ditambah, diubah, atau dihapus kembali.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi data yang disimpan dalam file database. | Melindungi file database agar tidak diakses, disalin, atau diubah oleh pihak yang tidak berwenang. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Memastikan data yang tersimpan tetap utuh dan sesuai, termasuk dengan menyimpan perubahan melalui commit(). |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Mengurangi risiko SQL Injection dengan menggunakan parameter (?) untuk nilai dari input pengguna. |

## Example

Jalankan snippet secara berurutan. Jika snippet 1 atau 2 dijalankan berulang, data yang sama akan tersimpan lebih dari sekali.

### Code snippet 1: menyimpan database ke file perpustakaan.db

```python
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE IF NOT EXISTS buku (judul TEXT)")
kursor.execute("INSERT INTO buku VALUES ('Katalogisasi')")

koneksi.commit()
koneksi.close()
```

### Code snippet 2: menyimpan beberapa data buku

```python
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE IF NOT EXISTS buku (judul TEXT)")
kursor.execute("INSERT INTO buku VALUES ('Kearsipan')")
kursor.execute("INSERT INTO buku VALUES ('Metadata')")

koneksi.commit()
koneksi.close()
```

### Code snippet 3: membuka database dan menampilkan data

```python
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("SELECT * FROM buku")
hasil = kursor.fetchall()

print(hasil)

koneksi.close()
```

Output (setelah snippet 1 dan 2 dijalankan sekali):

```text
[('Katalogisasi',), ('Kearsipan',), ('Metadata',)]
```

### Code snippet 4: mengubah data buku yang tersimpan

```python
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute(
    "UPDATE buku SET judul = ? WHERE judul = ?",
    ("Pengolahan Informasi", "Katalogisasi")
)

koneksi.commit()
koneksi.close()
```

### Code snippet 5: menghapus data buku tertentu

```python
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute(
    "DELETE FROM buku WHERE judul = ?",
    ("Metadata",)
)

koneksi.commit()
koneksi.close()
```

## Security and Privacy

- Simpan file database di folder yang aksesnya terbatas. SQLite bawaan tidak mengenkripsi file maupun menyediakan akun pengguna.
- Cadangkan file database secara berkala.
- Jangan mengunggah file database berisi data pribadi ke repositori publik.

## Technical Summary

Materi ini menggunakan modul sqlite3 pada Python untuk membuat dan mengakses database SQLite dalam bentuk file. Nama file ditentukan melalui fungsi `sqlite3.connect()`. Perintah `commit()` digunakan untuk menyimpan perubahan, sedangkan `close()` digunakan untuk menutup koneksi setelah selesai.

## Spesifications

- Bahasa pemrograman: Python 3
- Modul: sqlite3 (bagian dari pustaka standar Python)
- Database: SQLite, disimpan dalam file `perpustakaan.db`
- Lokasi file: path relatif dihitung dari folder kerja saat program dijalankan

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python 3 | Didukung | Menggunakan modul bawaan sqlite3. |
| DB Browser for SQLite | Didukung | Dapat membuka dan mengelola file database. |
| Windows, macOS, Linux | Didukung | Format file SQLite dapat dipindahkan antarsistem operasi. |
| Aplikasi lain yang mendukung SQLite | Didukung | File yang sama dapat digunakan kembali. |

## Reference

- Python Software Foundation. (n.d.). *sqlite3 — DB-API 2.0 interface for SQLite databases*. https://docs.python.org/3/library/sqlite3.html
- SQLite. (n.d.). *Database file format*. https://www.sqlite.org/fileformat.html
- W3Schools. (n.d.). *Python SQLite file*. https://www.w3schools.com/python/python_sqlite_file.asp
