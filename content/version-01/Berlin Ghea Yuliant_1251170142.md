---
Date: 2026-12-27 13:04:00 +0700
Title: Python 
Group: Proyek SQLite
Sorts: 1
Terms: programming
owner: Berlin Ghea Yuliant
Description:  Materi tentang pembuatan program daftar tugas (To-Do List) menggunakan Python. Program ini dapat digunakan untuk menambahkan tugas, menampilkan daftar tugas, menandai tugas yang sudah selesai, dan menghapus tugas. Data tugas disimpan dalam file database agar tetap tersedia saat program dijalankan kembali
---

# General
Materi tentang pembuatan proyek sederhana berupa daftar tugas (To-Do List) menggunakan Python. Proyek ini memungkinkan pengguna untuk menambahkan, menampilkan, memperbarui status, dan menghapus daftar tugas yang tersimpan dalam database.

# The Table
    Contoh 1 : Membuat tabel tugas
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

    Contoh 2 :  Membuat tabel kegiatan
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

    Contoh 3 : Membuat tabel dengan status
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

    Contoh 4 : Membuat tabel dan menambahkan data
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()

    Contoh 5 : Membuat tabel dan menambahkan beberapa data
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

# Tampilkan Tugas
    Contoh 1 : Menampilkan semua tugas
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")
kursor.execute("INSERT INTO tugas VALUES ('Membaca buku')")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()

    Contoh 2 : Menampilkan judul tugas
import sqlite3

koneksi = sqlite3.connect(":memory:")
kursor = koneksi.cursor()

kursor.execute("CREATE TABLE tugas (judul TEXT)")
kursor.execute("INSERT INTO tugas VALUES ('Belajar Python')")
kursor.execute("INSERT INTO tugas VALUES ('Membaca buku')")

kursor.execute("SELECT * FROM tugas")
print(kursor.fetchall())

koneksi.close()

    Contoh 3 : Menampilkan tugas berdasarkan ID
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

    Contoh 4 : Menampilkan tugas yang belum selesai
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

     Contoh 5 : Menampilkan daftar tugas dengan nomor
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

# Tandai Tugas sebagai Selesai
    Contoh 1 : Menandai tugas pertama selesai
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

    Contoh 2 : Menandai tugas berdasarkan ID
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

     Contoh 3 : Menyelesaikan beberapa tugas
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

    Contoh 4 : Mengubah status menjadi belum selesai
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

    Contoh 5 : Menampilkan tugas yang sudah selesai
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

# Hapus Tugas
    Contoh 1 : Menghapus tugas berdasarkan ID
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

    Contoh 2 : Menghapus tugas berdasarkan judul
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

    Contoh 3 : Menghapus tugas yang sudah selesai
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

    Contoh 4 : Menghapus beberapa tugas berdasarkan kondisi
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

    Contoh 5 : Menghapus semua tugas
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

# Tanyakan kepada Pengguna
    Contoh 1 : Meminta nama tugas dari pengguna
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

    Contoh 2 : Meminta pengguna melihat daftar tugas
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

    Contoh 3 : Meminta ID tugas yang ingin diselesaikan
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

    Contoh 4 : Meminta ID tugas yang ingin dihapus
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

    Contoh 5 : Membuat menu pilihan tugas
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

# Technical Summary
Materi ini menggunakan Python dan modul sqlite3 untuk membuat program daftar tugas. Database disimpan dalam file todo.db. Program menggunakan perintah SQL seperti CREATE TABLE, INSERT, SELECT, UPDATE, dan DELETE untuk mengelola data tugas.
# Compatibility
Program ini dapat dijalankan menggunakan Python yang mendukung modul sqlite3. Database todo.db juga dapat dibuka melalui aplikasi lain yang mendukung format SQLite. Program dijalankan melalui terminal atau command prompt karena menggunakan fungsi input() dan print().
# References
https://www.w3schools.com/python/python_sqlite_project.asp



