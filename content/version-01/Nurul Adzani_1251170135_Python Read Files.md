---
date: 2026-12-27T14:00:00+07:00
title: "Python Read Files"
group: "Python"
sorts: 159
terms: "Programing"
owner: Nurul Adzani
description: "Membaca file di Python: open(), read(), readline(), pernyataan with, dan menutup file."
---

## General

Untuk membuka file, pakai fungsi bawaan `open()`. Fungsi ini mengembalikan *file object* yang punya method `read()` untuk membaca isi file. Jika file berada di lokasi lain, tulis path lengkapnya.

- **`with`:** `with open(...) as f:` menutup file otomatis sehingga tidak perlu `close()`.
- **Menutup file:** tanpa `with`, file harus ditutup dengan `f.close()`. Karena buffering, perubahan pada file kadang baru terlihat setelah file ditutup.
- **Membaca sebagian:** `read(n)` membaca `n` karakter pertama.
- **Membaca baris:** `readline()` membaca satu baris, dan perulangan `for x in f` membaca semua baris satu per satu.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Jenis | Materi pemrograman file |
| Keyword/fungsi utama | `open()`, `read()`, `readline()`, `close()`, `with` |

## Example

### code snipet 1

**Membuka dan membaca file**

```python
f = open("catatan.txt")
print(f.read())
```

Output:

```
Halo, ini file latihan.
Belajar Python itu seru.
Semangat!
```

Contoh ini dan seterusnya memakai `catatan.txt` berisi tiga baris (`Halo, ini file latihan.`, `Belajar Python itu seru.`, `Semangat!`). `read()` membaca seluruh isi file.

### code snipet 2

**Memakai `with`**

```python
with open("catatan.txt") as f:
  print(f.read())
```

Output:

```
Halo, ini file latihan.
Belajar Python itu seru.
Semangat!
```

Hasilnya sama dengan contoh 1, tetapi file ditutup otomatis.

### code snipet 3

**Menutup file dengan `close()`**

```python
f = open("catatan.txt")
print(f.readline())
f.close()
```

Output:

```
Halo, ini file latihan.

```

Tanpa `with`, file harus ditutup manual. Ada baris kosong di bawah karena `readline()` membawa tanda baris baru dan `print()` menambah satu lagi.

### code snipet 4

**Membaca sebagian karakter**

```python
with open("catatan.txt") as f:
  print(f.read(5))
```

Output:

```
Halo,
```

Hanya 5 karakter pertama yang dibaca ("Halo," termasuk tanda koma).

### code snipet 5

**Membaca baris demi baris dengan loop**

```python
with open("catatan.txt") as f:
  for x in f:
    print(x)
```

Output:

```
Halo, ini file latihan.

Belajar Python itu seru.

Semangat!
```

Loop membaca satu baris tiap putaran. Baris kosong muncul karena tanda baris baru ikut tercetak. Untuk menghilangkannya, gunakan `print(x, end="")`.

## Security and Privacy

- **Path dari input pengguna:** validasi nama file dan folder agar tidak membuka file di luar lokasi yang dimaksud (*path traversal*).
- **Data sensitif:** file yang dibaca bisa berisi data pribadi. Jangan mencetak atau menyimpannya ke tempat yang tidak aman.
- **Ukuran file:** `read()` tanpa argumen memuat seluruh isi file ke memori. Untuk file besar, baca per baris dengan loop atau `readline()`.
- Pakai `with` agar file selalu tertutup, termasuk saat terjadi error.

## Technical Summary

- `read()` tanpa argumen mengembalikan seluruh isi sebagai satu string. `read(n)` mengambil `n` karakter.
- `readline()` mengembalikan satu baris termasuk tanda baris baru (`\n`) di akhirnya.
- Iterasi `for x in f` membaca file baris demi baris tanpa memuat seluruhnya ke memori.
- `with` menjamin `close()` dipanggil saat blok selesai.

## Spesifications

- Bahasa: Python 3, fungsi bawaan `open()`.
- File contoh `catatan.txt` berisi 3 baris tanpa baris kosong di akhir.
- Output contoh 3 dan 5 memuat baris kosong tambahan akibat `print()` yang menambah baris baru.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | `open()` adalah fungsi bawaan, tidak perlu `import` |
| Windows, Linux, macOS | Didukung | Pemisah path berbeda (`\` di Windows, `/` di Linux/macOS). Di Windows, tulis `\\` atau awalan `r"..."` |
| Encoding teks | Perlu diperhatikan | Encoding bawaan dapat berbeda antar sistem. Tulis `encoding="utf-8"` bila teks memuat karakter non-ASCII |
| Baris baru | Berbeda antar OS | Mode teks menerjemahkan `\n` ke `\r\n` di Windows saat menulis |
| Path Windows | Perlu perhatian | Tulis `"D:\\myfiles\\welcome.txt"` atau `r"D:\myfiles\welcome.txt"`. Garis miring terbalik tunggal seperti `\w` pada versi Python baru dapat memunculkan peringatan |

## Reference

- W3Schools. (2026). *Python file open*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_file_open.asp
- Python Software Foundation. (2001). *File and Directory Access*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/filesys.html
- Python Software Foundation. (2001). *Library and Extension FAQ*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3.11/faq/library.html
