---
date: 2026-12-30T13:48:00+07:00
title: "Python Numbers"
group: "Python"
sorts: 20
terms: "programming"
owner: ZakiiH
description: "Mengenal 3 jenis angka di Python (int, float, complex), cara mengubahnya, dan bikin angka acak"
---

## General
Di Python, angka dibagi jadi tiga jenis utama yang otomatis dikenali waktu kita nulis nilainya:
- **`int` (Integer)**: Angka bulat biasa tanpa koma, mau positif atau negatif dan panjang digitnya bebas
- **`float`**: Angka desimal yang pakai titik koma, atau angka ilmiah yang ada huruf `e` (pangkat 10)
- **`complex`**: Angka imajiner yang belakangnya dikasih huruf `j`

Kita juga bisa mengubah jenis angka ini satu sama lain pakai `int()`, `float()`, dan `complex()` (khusus `complex` nggak bisa diubah ke jenis lain). Selain itu, Python punya modul bawaan bernama `random` buat bikin angka acak.

## Attribute
- **Jenis Angka**: `int`, `float`, `complex`
- **Pengubah Jenis Angka**: `int()`, `float()`, `complex()`
- **Modul Acak**: `import random` lalu pakai `random.randrange()`

## Example

### code snippet 1
```python
x = 1
y = 2.8
z = 1j

print(type(x))
print(type(y))
print(type(z))
```

### code snippet 2
```python
x = 1
y = 35656222554887711
z = -3255522

print(type(x))
print(type(y))
print(type(z))
```

### code snippet 3
```python
x = 35e3
y = 12E4
z = -87.7e100

print(type(x))
print(type(y))
print(type(z))
```

### code snippet 4
```python
x = 1
y = 2.8
z = 1j

a = float(x)
b = int(y)
c = complex(x)

print(a)
print(b)
print(c)
```

### code snippet 5
```python
import random

print(random.randrange(1, 10))
```

## Security and Privacy
- Modul `random` cocok buat game atau undian biasa, tapi jangan dipakai buat bikin kode OTP atau password karena polanya masih bisa ditebak. Kalau buat keamanan, pakainya modul `secrets`

## Technical Summary
- Angka bulat (`int`) di Python nggak punya batas maksimal digit selama memori RAM komputer masih muat

## Spesifications
- Pakai Python versi 3.x dan modul bawaan `random`

## Compability

| Jenis Angka | Python 3.x | JavaScript | Java / C++ | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Bulat & Desimal | Dipisah (`int` & `float`) | Dijadikan satu (`Number`) | Dipisah (`int` & `double`) | Python otomatis bedain angka bertitik sebagai `float` |
| Angka Kompleks | Ada (`1j`) | Nggak ada bawaan | Nggak ada bawaan | Pakai huruf `j`, bukan `i` |

## Reference
W3Schools. (n.d.). Python numbers. https://www.w3schools.com/python/python_numbers.asp
