---
date: 2026-12-27T14:00:00+07:00
title: "Python Write/Create Files"
group: "Python"
sorts: 160
terms: "Programing"
owner: Nurul Adzani
description: "Menulis dan membuat file di Python: mode append, write, dan create dengan open()."
---

## General

**Menulis ke file yang sudah ada:** tambahkan parameter pada `open()`:

- `"a"` (Append): menambah teks di akhir file, isi lama tetap ada.
- `"w"` (Write): menimpa seluruh isi file.

**Membuat file baru:** pakai `open()` dengan salah satu parameter:

- `"x"` (Create): membuat file, error jika file sudah ada.
- `"a"` dan `"w"`: membuat file jika belum ada.

Setelah menulis, buka file lagi dan baca untuk melihat hasilnya.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Jenis | Materi pemrograman file |
| Keyword/fungsi utama | `open()`, `write()`, mode `a` `w` `x` |

## Example

### code snipet 1

**Menambah isi file (append)**

```python
with open("jurnal.txt", "a") as f:
  f.write(" Besok lanjut lagi.")

with open("jurnal.txt") as f:
  print(f.read())
```

Output:

```
Hari ini belajar Python. Besok lanjut lagi.
```

Anggap `jurnal.txt` berisi `Hari ini belajar Python.`. Mode `"a"` menambah teks di akhir, isi lama tetap ada.

### code snipet 2

**Menimpa isi file (overwrite)**

```python
with open("jurnal.txt", "w") as f:
  f.write("Isi lama sudah terhapus!")

with open("jurnal.txt") as f:
  print(f.read())
```

Output:

```
Isi lama sudah terhapus!
```

Mode `"w"` menghapus seluruh isi lama, lalu menulis yang baru.

### code snipet 3

**Membuat file dengan `"x"`**

```python
f = open("tugas.txt", "x")
f.close()
print("tugas.txt dibuat")
```

Output:

```
tugas.txt dibuat
```

Output (eksekusi kedua):

```
FileExistsError: [Errno 17] File exists: 'tugas.txt'
```

File kosong dibuat, tetapi error jika namanya sudah ada. Pada eksekusi kedua muncul `FileExistsError`.

### code snipet 4

**Membuat file dengan `"a"`**

```python
with open("harian.txt", "a") as f:
  f.write("Catatan pertama")

with open("harian.txt") as f:
  print(f.read())
```

Output:

```
Catatan pertama
```

`harian.txt` belum ada, jadi dibuat otomatis. Jika sudah ada, isinya tidak ditimpa, hanya ditambah.

### code snipet 5

**Membuat file dengan `"w"`**

```python
with open("laporan.txt", "w") as f:
  f.write("Laporan baru")

with open("laporan.txt") as f:
  print(f.read())
```

Output:

```
Laporan baru
```

File dibuat jika belum ada. Jika sudah ada, isinya ditimpa.

## Security and Privacy

- **Mode `"w"` menimpa seluruh isi file tanpa peringatan.** Salah menulis nama file dapat menghapus data penting. Pakai `"x"` jika file tidak boleh ditimpa.
- **Path dari input pengguna:** jangan menulis ke nama file yang dikontrol langsung oleh pengguna tanpa validasi.
- **Hak akses:** penulisan gagal jika program tidak punya izin menulis di folder tujuan.
- **Privasi:** file teks menyimpan isi apa adanya (*plaintext*). Jangan menulis kata sandi atau data pribadi tanpa perlindungan.
- Tutup file (`close()` atau `with`) agar data benar-benar tersimpan.

## Technical Summary

- `write()` menulis string ke file, dan tidak menambahkan baris baru otomatis (tulis `\n` bila perlu).
- Mode `"a"` menempatkan posisi tulis di akhir file, mode `"w"` mengosongkan file saat dibuka.
- Mode `"x"` memakai pemeriksaan keberadaan file saat membuat, sehingga aman dari penimpaan tidak sengaja.
- Perubahan bisa tertahan di *buffer* sampai file ditutup.

## Spesifications

- Bahasa: Python 3, fungsi bawaan `open()` dan `write()`.
- Contoh 1 dan 2 mengubah `jurnal.txt`, jadi siapkan ulang isinya sebelum mengulang.
- Contoh 3 hanya berhasil sekali: eksekusi kedua menghasilkan `FileExistsError` kecuali file dihapus.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | `open()` adalah fungsi bawaan, tidak perlu `import` |
| Windows, Linux, macOS | Didukung | Pemisah path berbeda (`\` di Windows, `/` di Linux/macOS). Di Windows, tulis `\\` atau awalan `r"..."` |
| Encoding teks | Perlu diperhatikan | Encoding bawaan dapat berbeda antar sistem. Tulis `encoding="utf-8"` bila teks memuat karakter non-ASCII |
| Baris baru | Berbeda antar OS | Mode teks menerjemahkan `\n` ke `\r\n` di Windows saat menulis |

## Reference

- W3Schools. (2026). *Python file write*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_file_write.asp
- Python Software Foundation. (2001). *File and Directory Access*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/filesys.html
- Python Software Foundation. (2001). *Library and Extension FAQ*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3.11/faq/library.html
