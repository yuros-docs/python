---
date: 2026-12-27T14:00:00+07:00
title: "Python Delete Files"
group: "Python"
sorts: 161
terms: "Programing"
owner: Nurul Adzani
description: "Menghapus file dan folder di Python dengan os.remove(), os.path.exists(), dan os.rmdir()."
---

## General

**Menghapus file:** import modul `os`, lalu jalankan `os.remove("namafile")`.

**Mengecek file:** supaya tidak error, cek dulu apakah file ada dengan `os.path.exists()` sebelum menghapusnya.

**Menghapus folder:** pakai `os.rmdir("namafolder")`. Catatan: hanya folder yang **kosong** yang bisa dihapus.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Jenis | Materi pemrograman file |
| Keyword/fungsi utama | `import os`, `os.remove()`, `os.path.exists()`, `os.rmdir()` |

## Example

### code snipet 1

**Menghapus file**

```python
import os

os.remove("sampah.txt")
```

Tidak ada output (file `sampah.txt` hilang dari folder). Jika file tidak ada, muncul `FileNotFoundError`.

### code snipet 2

**Cek dulu, lalu hapus (file ada)**

```python
import os

if os.path.exists("lama.txt"):
  os.remove("lama.txt")
  print("lama.txt dihapus")
else:
  print("File tidak ditemukan")
```

Output:

```
lama.txt dihapus
```

File ditemukan, jadi dihapus. Jika dijalankan lagi, hasilnya "File tidak ditemukan".

### code snipet 3

**Cek dulu (file tidak ada)**

```python
import os

if os.path.exists("hantu.txt"):
  os.remove("hantu.txt")
else:
  print("File tidak ditemukan")
```

Output:

```
File tidak ditemukan
```

Karena dicek dulu, program tidak error walaupun filenya tidak ada.

### code snipet 4

**Menghapus folder kosong**

```python
import os

os.rmdir("folder_kosong")
print("Folder dihapus")
```

Output:

```
Folder dihapus
```

Folder `folder_kosong` harus sudah ada dan kosong.

### code snipet 5

**Menghapus folder yang tidak kosong**

```python
import os

os.rmdir("folder_isi")
```

Output:

```
OSError: [WinError 145] The directory is not empty: 'folder_isi'
```

Output di atas dari Windows. Di Linux: `OSError: [Errno 39] Directory not empty: 'folder_isi'`. `os.rmdir()` menolak folder yang masih ada isinya, hapus dulu semua file di dalamnya.

## Security and Privacy

- **Penghapusan bersifat permanen.** File yang dihapus dengan `os.remove()` tidak masuk Recycle Bin dan tidak bisa dipulihkan dengan mudah.
- **Validasi path:** jangan menghapus file berdasarkan input pengguna tanpa validasi. Nama file yang salah atau berbahaya dapat menghapus file penting.
- **Hati-hati dengan penghapusan massal.** Dokumentasi resmi Python memperingatkan bahwa menghapus seluruh pohon folder (misalnya lewat `shutil.rmtree()`) berbahaya jika path salah.
- Memeriksa `os.path.exists()` lalu menghapus punya celah waktu: file bisa hilang di antara dua langkah itu. Alternatifnya, langsung `os.remove()` di dalam `try`/`except FileNotFoundError`.
- Gunakan file dan folder percobaan saat berlatih.

## Technical Summary

- `os.remove(path)` menghapus file. Jika `path` adalah folder, terjadi error.
- `os.path.exists(path)` mengembalikan `True` jika path ada.
- `os.rmdir(path)` hanya menghapus folder kosong. Jika folder tidak kosong, terjadi `OSError`.
- Untuk menghapus folder beserta isinya, tersedia `shutil.rmtree()`.

## Spesifications

- Bahasa: Python 3, modul bawaan `os`.
- Contoh 1 sampai 5 memakai file dan folder percobaan di folder yang sama dengan program.
- Contoh 5 sengaja berakhir dengan error untuk menunjukkan aturan folder kosong.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Modul `os` termasuk pustaka standar |
| Windows, Linux, macOS | Didukung | `os.remove` dan `os.rmdir` tersedia di Unix dan Windows |
| Pesan error `os.rmdir` | Berbeda antar OS | Linux: `[Errno 39] Directory not empty`. Windows: `[WinError 145] The directory is not empty` |
| File yang sedang dipakai | Berbeda antar OS | Umumnya di Windows file yang sedang terbuka tidak bisa dihapus (muncul error), sedangkan di Unix entri file dihapus |

## Reference

- W3Schools. (2026). *Python delete file*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_file_remove.asp
- Python Software Foundation. (2001). *os — Miscellaneous operating system interfaces*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/os.html
- Python Software Foundation. (2001). *Library and Extension FAQ*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3.11/faq/library.html
