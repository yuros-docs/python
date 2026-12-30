---
date: 2026-12-28T21:00:00+07:00
title: Python Try Except - Code Challenge
group: Python
sorts: 14
terms: programing
owner: Arinil Haq Ahmad
description: Latihan menghadapi error yang sering muncul, dari salah tipe data sampai pembagian nol.
---

## General

Latihan ini menguji cara menangani berbagai jenis error dengan memakai `raise`. Penjelasan lebih lengkap merujuk pada materi Try Except.

## Attribute

| Nama | Fungsi |
|---|---|
| `try` | Kode yang diuji |
| `except` | Dijalankan jika ada error |
| `else` | Dijalankan jika tidak ada error |
| `finally` | Selalu dijalankan |
| `raise` | Memunculkan error sendiri |


## Example

### code snipet 1-Memunculkan TypeError
```python
x = "dua"

if not type(x) is int:
  raise TypeError("Hanya boleh angka bulat")
```

**Penjelasan:** `x` berisi teks, bukan angka bulat, jadi `TypeError` dimunculkan.

**Output:**
```text
TypeError: Hanya boleh angka bulat
```

### code snipet 2-Menangani error saat menulis file
```python
try:
  f = open("buah.txt")
  try:
    f.write("Anggur")
  except:
    print("Gagal menulis ke file")
  finally:
    f.close()
except:
  print("Gagal membuka file")
```

**Penjelasan:** Kalau `buah.txt` belum ada, file gagal dibuka. Kalau sudah ada, gagal ditulis karena dibuka dalam mode baca.

**Output:**
```text
Gagal membuka file
```

### code snipet 3-Menangani pembagian dengan nol
```python
try:
  print(10 / 0)
except ZeroDivisionError:
  print("Tidak bisa dibagi nol")
```

**Penjelasan:** Angka tidak bisa dibagi nol.

**Output:**
```text
Tidak bisa dibagi nol
```

### code snipet 4-Menangani ValueError
```python
try:
  x = int("anggur")
except ValueError:
  print("Harus angka")
```

**Penjelasan:** Teks "anggur" tidak bisa diubah menjadi angka.

**Output:**
```text
Harus angka
```

### code snipet 5-Menangani IndexError
```python
buah = ["anggur"]
try:
  print(buah[3])
except IndexError:
  print("Data tidak ada")
```

**Penjelasan:** List hanya punya satu data, jadi urutan ke-3 tidak ada.

**Output:**
```text
Data tidak ada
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
