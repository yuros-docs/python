---
date: 2026-12-27 13:04:00 +0700
title: python sqlite save to file
group: python
sorts: 108
terms: programming
owner: Berlin Ghea Yuliant
description:  materi tentang cara menyimpan database ke dalam sebuah file agar data yang telah dibuat tidak hilang ketika program ditutup dan dapat digunakan kembali saat dibutuhkan.
---

## General
Materi tentang penggunaan SQLite Project pada Python untuk membuat aplikasi sederhana yang dapat menyimpan dan mengelola daftar tugas (To-Do List) dalam database. Program ini memungkinkan pengguna untuk menambahkan, menampilkan, memperbarui, dan menghapus data tugas sesuai kebutuhan.

## Attributes

| Attributes | Pengertian | Fungsi |
|---|---|---|
| Security and Privacy | Aspek keamanan dan privasi yang berkaitan dengan penggunaan perintah ORDER BY pada database SQLite. | Mengurutkan data tanpa mengubah isi data asli. Informasi sensitif yang ditampilkan tetap perlu dilindungi melalui pengaturan hak akses database. |
| Data Integrity | Aspek yang berkaitan dengan keutuhan dan ketepatan data dalam database. | Memastikan proses pengurutan tidak mengubah atau merusak data yang tersimpan di dalam tabel. |
| Query Safety | Aspek keamanan dalam penulisan dan penggunaan perintah SQL. | Membantu menghindari kesalahan dalam penyusunan query, termasuk menggunakan parameter dengan tepat saat nilai pengurutan ditentukan dari input pengguna. |

## Simpan dalam sebuah file
    Contoh 1 : Menyimpan database SQLite ke dalam file bernama perpustakaan
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE IF NOT EXISTS buku (judul TEXT)")
kursor.execute("INSERT INTO buku VALUES ('Katalogisasi')")

koneksi.commit()
koneksi.close()

    Contoh 2 : Menyimpan beberapa data buku ke dalam database.
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE IF NOT EXISTS buku (judul TEXT)")
kursor.execute("INSERT INTO buku VALUES ('Kearsipan')")
kursor.execute("INSERT INTO buku VALUES ('Metadata')")

koneksi.commit()
koneksi.close()

    Contoh 3 : Membuka database yang sudah disimpan dan menampilkan datanya.
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute("SELECT * FROM buku")
hasil = kursor.fetchall()

print(hasil)

koneksi.close()

     Contoh 4 : Mengubah data buku yang sudah tersimpan di dalam database.
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute(
    "UPDATE buku SET judul = ? WHERE judul = ?",
    ("Pengolahan Informasi", "Katalogisasi")
)

koneksi.commit()
koneksi.close()

    Contoh 5 : Menghapus data buku tertentu dari database.
import sqlite3

koneksi = sqlite3.connect("perpustakaan.db")
kursor = koneksi.cursor()

kursor.execute(
    "DELETE FROM buku WHERE judul = ?",
    ("Metadata",)
)

koneksi.commit()
koneksi.close()

## Technical Summary
Materi ini menggunakan modul sqlite3 pada Python untuk membuat dan mengakses database SQLite dalam bentuk file. Nama file database ditentukan melalui fungsi sqlite3.connect(). Perintah commit() digunakan untuk menyimpan perubahan, sedangkan close() digunakan untuk menutup koneksi database setelah selesai digunakan.

## Compatibility
SQLite dapat digunakan bersama Python melalui modul bawaan sqlite3. File database SQLite juga dapat dibuka dan dikelola menggunakan aplikasi atau teknologi lain yang mendukung format SQLite, seperti DB Browser for SQLite. Dengan begitu, database yang dibuat melalui Python dapat digunakan kembali di lingkungan lain yang kompatibel.

## References
https://www.w3schools.com/python/python_sqlite_file.asp
