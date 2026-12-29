---
date: 2026-12-27T14:00:00+07:00
title: "Python File Handling"
group: "Python"
sorts: 158
terms: "Programing"
owner: Nurul Adzani
description: "Dasar file handling di Python: fungsi open() dan mode r, a, w, x serta mode teks dan biner."
---

## General

File handling adalah bagian penting dari aplikasi web. Python punya beberapa fungsi untuk membuat, membaca, memperbarui, dan menghapus file.

Fungsi utamanya adalah `open(namafile, mode)`. Ada empat mode untuk membuka file:

- `"r"` (Read): default. Membuka file untuk dibaca, error jika file tidak ada.
- `"a"` (Append): menambah isi di akhir file, membuat file jika belum ada.
- `"w"` (Write): menulis ke file, membuat file jika belum ada.
- `"x"` (Create): membuat file baru, error jika file sudah ada.

File juga dapat ditangani dalam mode teks (`"t"`, default) atau biner (`"b"`, misalnya untuk gambar). `open("file.txt")` sama dengan `open("file.txt", "rt")`.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Jenis | Materi pemrograman file |
| Keyword/fungsi utama | `open()`, mode `r` `a` `w` `x` `t` `b` |
| Prasyarat | dasar Python, variabel, string |

## Example

### code snipet 1

**Mode `"r"` (baca, default)**

```python
f = open("catatan.txt")
print(f.read())
f.close()
```

Output:

```
Halo Python
```

Tanpa mode, file dibuka untuk dibaca. Anggap `catatan.txt` berisi `Halo Python`. Jika file tidak ada, muncul `FileNotFoundError`.

### code snipet 2

**Mode `"a"` (append)**

```python
f = open("catatan.txt", "a")
f.write("\nBelajar Python")
f.close()

f = open("catatan.txt")
print(f.read())
f.close()
```

Output:

```
Halo Python
Belajar Python
```

Isi lama tetap ada, teks baru ditambah di akhir. Jika dijalankan dua kali, teksnya bertambah dua kali.

### code snipet 3

**Mode `"w"` (write)**

```python
f = open("baru.txt", "w")
f.write("File baru")
f.close()

f = open("baru.txt")
print(f.read())
f.close()
```

Output:

```
File baru
```

File `baru.txt` dibuat otomatis jika belum ada. Jika sudah ada, isi lamanya ditimpa.

### code snipet 4

**Mode `"x"` (create)**

```python
f = open("unik.txt", "x")
f.close()
print("File dibuat")
```

Output:

```
File dibuat
```

Output (eksekusi kedua):

```
FileExistsError: [Errno 17] File exists: 'unik.txt'
```

Mode `"x"` menolak membuat file yang sudah ada. Pada eksekusi pertama muncul `File dibuat`, pada eksekusi kedua muncul `FileExistsError`.

### code snipet 5

**Mode teks `"t"` dan biner `"b"`**

```python
f = open("catatan.txt", "rt")
print(f.read())
f.close()

f = open("catatan.txt", "rb")
print(f.read())
f.close()
```

Output:

```
Halo Python
b'Halo Python'
```

Mode teks menghasilkan string biasa, mode biner menghasilkan data mentah (huruf `b` di depannya menandakan bytes). Anggap `catatan.txt` berisi `Halo Python`.

## Security and Privacy

- **Path dari input pengguna:** jangan langsung memakai input pengguna sebagai nama file. Input seperti `../../data-penting.txt` dapat mengarahkan program ke file di luar folder yang dimaksud (*path traversal*). Validasi nama file.
- **Mode `"w"` menimpa isi file tanpa peringatan**, sehingga data lama bisa hilang. Mode `"x"` dapat dipakai untuk menolak penimpaan file yang sudah ada.
- **Hak akses:** program hanya bisa membuka file yang diizinkan oleh sistem operasi. Jangan memberi izin lebih luas dari yang perlu.
- **Privasi:** file teks menyimpan data apa adanya (*plaintext*). Jangan menyimpan data pribadi atau rahasia di file tanpa perlindungan.
- Tutup file setelah dipakai (`close()` atau `with`) agar data benar-benar tertulis dan sumber daya dilepas.

## Technical Summary

- `open()` mengembalikan *file object* yang punya method seperti `read()`, `write()`, dan `close()`.
- Mode dapat digabung, misalnya `"rt"` (baca teks) dan `"rb"` (baca biner).
- Mode teks mengembalikan `str`, mode biner mengembalikan `bytes`.
- Mode `"r"` dan `"t"` adalah nilai default, sehingga `open("f.txt")` setara dengan `open("f.txt", "rt")`.

## Spesifications

- Bahasa: Python 3, memakai fungsi bawaan `open()` (tanpa pustaka tambahan).
- Contoh memakai file `catatan.txt`, `baru.txt`, dan `unik.txt` di folder yang sama dengan program.
- Contoh 2 dan contoh 4 mengubah isi/menambah file, jadi siapkan ulang `catatan.txt` sebelum menjalankan contoh lain.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | `open()` adalah fungsi bawaan, tidak perlu `import` |
| Windows, Linux, macOS | Didukung | Pemisah path berbeda (`\` di Windows, `/` di Linux/macOS). Di Windows, tulis `\\` atau awalan `r"..."` |
| Encoding teks | Perlu diperhatikan | Encoding bawaan dapat berbeda antar sistem. Tulis `encoding="utf-8"` bila teks memuat karakter non-ASCII |
| Baris baru | Berbeda antar OS | Mode teks menerjemahkan `\n` ke `\r\n` di Windows saat menulis |

## Reference

- W3Schools. (2026). *Python file handling*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_file_handling.asp
- Python Software Foundation. (2001). *File and Directory Access*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/filesys.html
- Python Software Foundation. (2001). *Library and Extension FAQ*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3.11/faq/library.html
