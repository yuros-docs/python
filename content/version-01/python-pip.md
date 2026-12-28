---
date: 2026-12-28 16:00:00 +0700
title: Python PIP
group: Python
sorts: 12
terms: programing
owner: Arinil Haq Ahmad
description:  Cara memasang, melihat, dan menghapus package Python lewat terminal.
---

## General

PIP adalah alat untuk memasang dan mengatur package Python. Package berisi semua file yang dibutuhkan sebuah module. Perintah PIP ditulis di command line / terminal, bukan di dalam kode Python.

## Attribute

| Nama | Fungsi |
|---|---|
| `pip --version` | Cek versi PIP |
| `pip install` | Memasang package |
| `pip uninstall` | Menghapus package |
| `pip list` | Melihat package terpasang |

## Example

### code snipet 1-Mengecek versi PIP
```bash
pip --version
```

**Penjelasan:** Menampilkan versi PIP yang terpasang.

**Contoh output:**
```text
pip 24.0 from .../site-packages/pip (python 3.12)
```

### code snipet 2-Memasang package
```bash
pip install camelcase
```

**Penjelasan:** Mengunduh dan memasang package `camelcase`.

**Contoh tampilan (belum dijalankan):**
```text
Successfully installed camelcase-0.2
```

### code snipet 3-Memakai package
```python
import camelcase

c = camelcase.CamelCase()

txt = "halo dunia"

print(c.hump(txt))
```

**Penjelasan:** `hump()` membuat huruf pertama tiap kata menjadi besar.

**Contoh tampilan (belum dijalankan):**
```text
Halo Dunia
```

### code snipet 4-Menghapus package
```bash
pip uninstall camelcase
```

**Penjelasan:** Menghapus package. PIP akan meminta konfirmasi `y`.

**Contoh tampilan (belum dijalankan):**
```text
Proceed (Y/n)? y
Successfully uninstalled camelcase-0.2
```

### code snipet 5-Melihat daftar package
```bash
pip list
```

**Penjelasan:** Menampilkan semua package yang sudah terpasang.

**Contoh output:**
```text
Package Version
------- -------
pip     24.0
```

## Security and Privacy

Package dari sumber yang tidak jelas bisa berisi kode berbahaya. Selalu double check nama package sebelum memasang, karena salah ketik bisa memasang package yang berbeda.

## Technical Summary

Python 3.4 ke atas sudah menyertakan PIP. Package dapat dicari di pypi.org.

## Spesifications

Kalau perintah `pip` tidak dikenali, coba `python -m pip`. 

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3.4 ke atas | Didukung, PIP sudah disertakan |
| Virtual environment | Package bisa dipasang terpisah per proyek |
| Windows, macOS, Linux | Sebagian, nama perintahnya bisa `pip`, `pip3`, atau `python -m pip` |
| Editor online W3Schools | Perlu pengecekan | Tidak semua package bisa dipasang atau dipakai |
| Editor online W3Schools | Perlu pengecekan | Tidak semua package bisa dipasang atau dipakai |
| Editor online W3Schools | Perlu pengecekan, tidak semua package bisa dipasang atau dipakai |

## Reference

- W3Schools. (n.d.). *Python PIP*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_pip.asp
