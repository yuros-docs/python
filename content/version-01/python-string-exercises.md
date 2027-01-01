---
date: 2026-12-30T15:05:00+07:00
title: "Python String Exercises"
group: "Python"
sorts: 30
terms: "programming"
owner: ZakiiH
description: "Latihan soal untuk menguji pemahaman pengolahan teks di Python"
---

## General
Halaman ini berisi kumpulan latihan soal interaktif di W3Schools buat mengetes sejauh mana kita paham semua materi tentang teks (strings) yang sudah dipelajari sebelumnya, mulai dari mengecek panjang teks, memotong huruf, mengubah huruf besar/kecil, menggabungkan teks, sampai memakai f-string.

## Attribute
- **Cakupan Latihan**: Strings, Slicing Strings, Modify Strings, Concatenate Strings, dan Format Strings
- **Tujuan**: Membiasakan diri menulis sintaks pengolahan teks tanpa melihat catatan

## Example

### code snippet 1
```python
x = "Hello World"
print(len(x))
```

### code snippet 2
```python
txt = "Hello World"
x = txt[0]
print(x)
```

### code snippet 3
```python
txt = "Hello World"
x = txt[2:5]
print(x)
```

### code snippet 4
```python
txt = " Hello World "
x = txt.strip()
print(x)
```

### code snippet 5
```python
age = 36
txt = f"My name is John, and I am {age}"
print(txt)
```

## Security and Privacy
- 

## Technical Summary
- Latihan-latihan ini menguji pemahaman indeks berbasis nol (zero-based indexing), pemanggilan metode objek `str`, dan penyisipan variabel pakai f-string

## Spesifications
- 

## Compability

| Konsep Latihan | Python 3.6+ | Python 3.0-3.5 | Python 2.7 |
| :--- | :--- | :--- | :--- |
| `len()` & Slicing `[2:5]` | Didukung | Didukung | Didukung |
| `.strip()` | Didukung | Didukung | Didukung |
| Format teks `f"..."` | Didukung | Tidak didukung | Tidak didukung |

## Reference
- W3Schools. (n.d.). Python - String exercises. https://www.w3schools.com/python/python_strings_exercises.asp
