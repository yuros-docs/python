---
date: 2026-12-28 16:00:00 +0700
title: Python Try Except
group: Python
sorts: 13
terms: programing
owner: Arinil Haq Ahmad
description: Penjelasan tentang penanganan error di Python supaya program tidak langsung berhenti.
---

## General

Cara menangani error supaya program tidak langsung berhenti. Dengan `try...except`, error bisa ditangani.

## Attribute

| Nama | Fungsi |
|---|---|
| `try` | Kode yang diuji |
| `except` | Dijalankan jika ada error |
| `else` | Dijalankan jika tidak ada error |
| `finally` | Selalu dijalankan |
| `raise` | Memunculkan error sendiri |

## Example

### code snipet 1-Menangani error
```python
try:
  print(buah)
except:
  print("Terjadi error")
```

**Penjelasan:** Variabel `buah` belum dibuat, jadi bagian `except` yang jalan.

**Output:**
```text
Terjadi error
```

### code snipet 2-Menangani NameError
```python
try:
  print(anggur)
except NameError:
  print("Variabel anggur belum dibuat")
except:
  print("Ada error lain")
```

**Penjelasan:** Error jenis `NameError` ditangkap oleh `except` yang pertama.

**Output:**
```text
Variabel anggur belum dibuat
```

### code snipet 3-Memakai else
```python
try:
  print("Halo")
except:
  print("Ada yang salah")
else:
  print("Tidak ada yang salah")
```

**Penjelasan:** Tidak ada error, jadi bagian `else` ikut dijalankan.

**Output:**
```text
Halo
Tidak ada yang salah
```

### code snipet 4-Memakai finally
```python
try:
  print(mangga)
except:
  print("Ada yang salah")
finally:
  print("try except selesai")
```

**Penjelasan:** `finally` tetap jalan walaupun ada error.

**Output:**
```text
Ada yang salah
try except selesai
```

### code snipet 5-Memunculkan error dengan raise
```python
stok = -3

if stok < 0:
  raise Exception("Stok tidak boleh di bawah nol")
```

**Penjelasan:** Stok bernilai minus, jadi program sengaja dibuat error.

**Output:**
```text
Exception: Stok tidak boleh di bawah nol
```

## Security and Privacy

Jangan menampilkan pesan error yang berisi data rahasia kepada pengguna. Hindari `except` yang diam saja karena masalah jadi tersembunyi.

## Technical Summary

Tidak ada ringkasan teknis khusus untuk materi ini.

## Spesifications

Tidak ada spesifikasi teknis khusus untuk materi ini.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung |
| Python 2 | Didukung, sebagian jenis error berbeda |
| JavaScript | Konsepnya mirip, memakai `try...catch` |
| Windows, macOS, Linux | Didukung, cara pakainya sama, pesan error file bisa berbeda |

## Reference

- W3Schools. (n.d.). *Python Try Except*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_try_except.asp
