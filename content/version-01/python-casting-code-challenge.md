---
date: 2026-12-30T13:50:00+07:00
title: "Python Casting - Code Challenge"
group: "Python"
sorts: 23
terms: "programming"
owner: ZakiiH
description: "Latihan praktik mengubah tipe data angka dan teks menggunakan int(), float(), dan str()"
---

## General
 berisi latihan singkat dari W3Schools buat mempraktikkan cara kerja casting. Kita diminta mengubah angka desimal `35.88` jadi bilangan bulat pakai `int()`, mengubah angka bulat `35` jadi desimal pakai `float()`, dan mengubah `35.82` jadi teks pakai `str()`.

## Attribute
- **Perintah yang Dilatih**: `int(35.88)`, `float(35)`, dan `str(35.82)`

## Example

### code snippet 1
```python
x = int(35.88)
print(x)
```

### code snippet 2
```python
y = float(35)
print(y)
```

### code snippet 3
```python
z = str(35.82)
print(z)
```

### code snippet 4
```python
teks_angka = "100"
print(int(teks_angka) + 50)
```

### code snippet 5
```python
skor = 95
print("Skor akhir: " + str(skor))
```

## Security and Privacy
- Pastikan data teks yang mau diubah jadi angka bersih dari spasi aneh atau simbol mata uang supaya program nggak gagal jalan

## Technical Summary
- Fungsi casting bikin nilai baru yang tipe datanya sudah berubah, tanpa merusak variabel aslinya

## Spesifications
- 

## Compability

| Kode Uji | Python 3.x | JavaScript | C++ | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| `int(35.88)` | `35` | `Math.trunc(35.88)` | `(int) 35.88` | Angka `.88` langsung dipotong, hasil jadi `35` |
| `float(35)` | `35.0` | `35` | `(float) 35` | Otomatis ditambah `.0` di belakangnya |

## Reference
- W3Schools. (n.d.). Python casting. https://www.w3schools.com/python/python_casting.asp
