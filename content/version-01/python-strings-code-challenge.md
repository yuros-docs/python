---
date: 2026-12-30T14:45:00+07:00
title: "Python Strings - Code Challenge"
group: "Python"
sorts: 31
terms: "programming"
owner: ZakiiH
description: "Tantangan menulis kode Python langsung untuk mempraktikkan materi String"
---

## General
Berbeda sama latihan isi bagian yang kosong (exercises), halaman Code Challenge di W3Schools ini buat nulis baris kode secara utuh dari nol di editor langsung. Tantangannya mencakup pembuatan variabel teks, mengambil karakter tertentu, memotong teks, mengubah huruf jadi kapital, dan menggabungkan teks pakai f-string.

## Attribute
- **Format Tantangan**: Menulis kode lengkap dan menjalankannya sampai output sesuai instruksi
- **Keterampilan yang Diuji**: Deklarasi variabel teks, indeks positif/negatif, slicing, `.upper()`, dan f-string

## Example

### code snippet 1
```python
txt = "Python"
print(txt)
```

### code snippet 2
```python
txt = "Python"
print(txt[0])
```

### code snippet 3
```python
txt = "Hello World"
print(txt[0:5])
```

### code snippet 4
```python
txt = "python"
print(txt.upper())
```

### code snippet 5
```python
name = "Alice"
print(f"Hello, {name}!")
```

## Security and Privacy
- Nggak ada dampak keamanan maupun privasi yang muncul karena tantangan kode berjalan secara lokal/terisolasi buat pemrosesan teks statis

## Technical Summary
- Setiap tantangan mengevaluasi ketepatan sintaks penulisan string literal, pemanggilan metode `.upper()`, dan penyisipan nilai di dalam kurung kurawal `{}` pada f-string

## Spesifications
- 

## Compability

| Fitur Tantangan | Python 3.6+ | Python 3.0-3.5 | Python 2.7 |
| :--- | :--- | :--- | :--- |
| Indeks & Slicing | Didukung | Didukung | Didukung |
| Metode `.upper()` | Didukung | Didukung | Didukung |
| Sintaks `f"..."` | Didukung | Tidak didukung | Tidak didukung |

## Reference
- W3Schools. (n.d.). Python strings. https://www.w3schools.com/python/python_strings.asp
