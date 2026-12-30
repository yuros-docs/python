---
date: 2026-12-27T14:57:00+07:00
title: "python mysql get started"
group: "python"
sorts: 108
terms: "programming"
owner: Berlin Ghea Yuliant
description: "Pengenalan penggunaan MySQL dengan Python untuk menghubungkan program Python ke database MySQL menggunakan MySQL Connector."
---

## General

Materi tentang pengenalan penggunaan MySQL dengan Python untuk menghubungkan program Python ke database MySQL. Dengan menggunakan MySQL Connector, Python dapat terhubung dan berkomunikasi dengan server MySQL sehingga pengguna bisa mengakses serta mengelola data dalam database.

## Attribute

| Attribute | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi dalam penggunaan MySQL dengan Python. | Menjaga username dan password database agar tidak diketahui pihak yang tidak berwenang. |
| Database Connection | Hubungan antara program Python dengan server MySQL. | Menghubungkan Python ke server MySQL agar dapat mengakses database. |
| MySQL Connector | Modul penghubung antara Python dan MySQL. | Memungkinkan Python berkomunikasi dengan database MySQL. |
| Database Access | Proses mengakses database melalui Python. | Memungkinkan pengguna mengambil dan mengelola data dalam database. |

## Example

### Instalasi MySQL Connector

Sebelum menggunakan MySQL dengan Python, pasang MySQL Connector terlebih dahulu. Buka terminal atau CMD, lalu jalankan:

```bash
pip install mysql-connector-python
```

Setelah instalasi selesai, MySQL Connector sudah bisa digunakan dalam program Python. Lima contoh berikut menguji apakah connector terpasang dan dapat terhubung. Contoh 3 sampai 5 memerlukan server MySQL yang sedang berjalan.

### Code snippet 1: Mengimpor MySQL Connector

```python
import mysql.connector

print("MySQL Connector berhasil diimpor")
```

### Code snippet 2: Memeriksa versi connector

```python
import mysql.connector

print("Versi Connector:", mysql.connector.__version__)
```

### Code snippet 3: Menguji koneksi ke MySQL

```python
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

print("Koneksi berhasil")
koneksi.close()
```

### Code snippet 4: Memeriksa status koneksi

```python
import mysql.connector

koneksi = mysql.connector.connect(
    host="localhost",
    user="root",
    password=""
)

if koneksi.is_connected():
    print("MySQL terhubung")

koneksi.close()
```

### Code snippet 5: Menguji koneksi dengan try-except

```python
import mysql.connector

try:
    koneksi = mysql.connector.connect(
        host="localhost",
        user="root",
        password=""
    )

    print("Koneksi berhasil")

except mysql.connector.Error as error:
    print("Koneksi gagal:", error)

finally:
    if 'koneksi' in locals() and koneksi.is_connected():
        koneksi.close()
```

## Security and Privacy

- Contoh memakai user `root` dengan password kosong hanya untuk latihan di komputer sendiri. Untuk penggunaan nyata, beri password kuat dan buat user dengan hak akses seperlunya.
- Jangan menyimpan password langsung di dalam kode yang dibagikan. Gunakan variabel lingkungan atau file konfigurasi terpisah.
- Tutup koneksi setelah selesai digunakan.

## Technical Summary

Python MySQL menggunakan modul mysql.connector untuk menghubungkan program Python dengan server MySQL. Modul ini dapat diinstal melalui perintah pip dan digunakan untuk membuat koneksi serta mengakses database.

## Spesifications

- Bahasa pemrograman: Python 3
- Pustaka: MySQL Connector/Python
- Database: MySQL Server
- Koneksi pada contoh: host `localhost`

## Compability

| Teknologi | Kompatibilitas | Keterangan |
|---|---|---|
| Python | Didukung | Bahasa pemrograman yang digunakan. |
| MySQL Server | Didukung | Tempat penyimpanan database. |
| MySQL Connector/Python | Didukung | Penghubung antara Python dan MySQL. |
| MySQL Workbench | Didukung | Membantu mengelola database. |

## Reference

- Oracle. (n.d.). *MySQL Connector/Python developer guide*. https://dev.mysql.com/doc/connector-python/en/
- Python Package Index. (n.d.). *mysql-connector-python*. https://pypi.org/project/mysql-connector-python/
- W3Schools. (n.d.). *Python MySQL*. https://www.w3schools.com/python/python_mysql_getstarted.asp
