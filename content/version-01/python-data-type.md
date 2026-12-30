---
date: 2026-12-30T13:48:00+07:00
title: "Python Data Types - Code Challenge"
group: "Python Data Types"
sorts: 19
terms: "programming"
owner: ZakiiH
description: "A quick exercise on checking the data type of a variable in Python using the type() function.”

## General
Bagian ini isinya latihan praktik dari W3Schools buat ngetes apakah kita sudah bisa membedakan tipe data dasar di Python. Kita cuma diminta bikin beberapa variabel (kayak angka bulat, desimal, teks, daftar/list, sampai pasangan data/dict), lalu mengecek jenisnya pakai perintah `type()`.

## Attribute
- **Alat Cek**: Fungsi `type()` dan `print()`
- **Tipe Data yang Diuji**: `int` (angka bulat), `float` (desimal), `str` (teks), `list` (daftar), dan `dict` (kamus/pasangan data)

## Example

### code snippet 1
```python
x = 5
print(type(x))
```

### code snippet 2
```python
y = "Hello World"
print(type(y))
```

### code snippet 3
```python
z = 20.5
print(type(z))
```

### code snippet 4
```python
buah = ["apple", "banana", "cherry"]
print(type(buah))
```

### code snippet 5
```python
biodata = {"nama": "ZakiiH", "umur": 20}
print(type(biodata))
```

## Security and Privacy
- Mengecek tipe data sebelum diproses itu penting supaya program nggak tiba-tiba error gara-gara pengguna salah memasukkan teks di kolom yang harusnya diisi angka

## Technical Summary
- Python otomatis mengenali tipe data begitu kita mengisi nilai ke variabel, jadi kita nggak perlu repot menulis jenis datanya di awal

## Spesifications
- 

## Compability

| Pengecekan | Python 3.x | JavaScript | Java / C++ | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Cek Tipe Data | `type(x)` | `typeof x` | Ditulis manual di awal | Di Python tipe data ngikutin isinya |

## Reference

W3Schools. (n.d.). Python data types. w3schools.com
