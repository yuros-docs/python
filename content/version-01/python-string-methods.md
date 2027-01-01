---
date: 2026-12-30T15:10:00+07:00
title: "Python String Methods"
group: "Python"
sorts: 29
terms: "programming"
owner: ZakiiH
description: "Kumpulan fungsi bawaan Python untuk mengolah dan mengecek isi teks"
---

## General
Python sudah menyiapkan puluhan alat bantu bawaan (built-in methods) khusus buat mengolah data teks, mulai dari mengubah huruf kapital, menghitung kemunculan kata, sampai mengecek apakah isi teks berupa angka semua. Satu hal penting yang perlu diingat: semua metode ini menghasilkan teks baru, bukan mengubah variabel teks aslinya.

## Attribute
- **Sifat Immutability**: Teks asli tetap utuh; hasil perubahan perlu disimpan ke variabel baru atau langsung dicetak
- **Kategori Utama**: Pengubah huruf (`capitalize()`, `casefold()`, `title()`), pencarian (`find()`, `index()`, `count()`), dan pengecekan (`isalnum()`, `isalpha()`, `isdigit()`)

## Example

### code snippet 1
```python
txt = "hello, and welcome to my world."
x = txt.capitalize()
print(x)
```

### code snippet 2
```python
txt = "I love apples, apple are my favorite fruit"
x = txt.count("apple")
print(x)
```

### code snippet 3
```python
txt = "Hello, welcome to my world."
x = txt.find("welcome")
print(x)
```

### code snippet 4
```python
txt = "50800"
x = txt.isdigit()
print(x)
```

### code snippet 5
```python
myTuple = ("John", "Peter", "Vicky")
x = "#".join(myTuple)
print(x)
```

## Security and Privacy
- Metode pengecekan seperti `.isdigit()` atau `.isalnum()` sering dipakai buat menyaring input formulir sederhana, tapi jangan dijadikan satu-satunya pelindung keamanan untuk validasi password atau query database

## Technical Summary
- Setiap objek `str` di Python mewarisi puluhan metode bawaan yang dipanggil pakai tanda titik (`.nama_metode()`) dengan waktu eksekusi cepat di level CPython

## Spesifications
- 

## Compability

| Metode String | Python 3.x | Python 2.7 | JavaScript (Setara) |
| :--- | :--- | :--- | :--- |
| `.capitalize()` | Didukung | Didukung | Tidak ada bawaan |
| `.find()` / `.count()` | Didukung | Didukung | `.indexOf()` |
| `.join()` | Didukung | Didukung | `array.join()` |

## Reference
- W3Schools. (n.d.). Python - String methods. https://www.w3schools.com/python/python_strings_methods.asp

