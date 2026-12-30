---
date: 2026-12-30T13:50:00+07:00
title: "Python Casting"
group: "Python"
sorts: 22
terms: "programming"
owner: ZakiiH
description: "Cara mengubah tipe data di Python secara manual pakai fungsi int(), float(), dan str()"
---

## General
Casting itu cara mengubah satu tipe data ke tipe data lain secara manual. Misalnya kita punya angka tapi bentuknya masih teks (`"3"`), nah supaya bisa dihitung matematika, kita ubah dulu jadi angka pakai `int()` atau `float()`.

Ada tiga fungsi utama yang dipakai:
- **`int()`**: Mengubah data jadi bilangan bulat. Kalau asalnya angka desimal (misal `2.8`), angka di belakang komanya langsung dibuang jadi `2` (nggak dibulatkan ke atas)
- **`float()`**: Mengubah angka bulat atau teks angka jadi bilangan desimal (ada `.0` di belakangnya)
- **`str()`**: Mengubah angka atau data lain jadi bentuk teks biasa supaya bisa digabung ke dalam kalimat

## Attribute
- **`int()`**: Ubah ke angka bulat
- **`float()`**: Ubah ke angka desimal
- **`str()`**: Ubah ke teks (string)

## Example

### code snippet 1
```python
x = int(1)
y = int(2.8)
z = int("3")

print(x)
print(y)
print(z)
```

### code snippet 2
```python
x = float(1)
y = float(2.8)
z = float("3")
w = float("4.2")

print(x)
print(y)
print(z)
print(w)
```

### code snippet 3
```python
x = str("s1")
y = str(2)
z = str(3.0)

print(x)
print(y)
print(z)
```

### code snippet 4
```python
harga = "25000"
total = int(harga) * 3
print(total)
```

### code snippet 5
```python
umur = 21
print("Umur saya " + str(umur) + " tahun")
```

## Security and Privacy
- Hati-hati kalau mengubah teks input pengguna pakai `int()`. Kalau pengguna malah mengetik huruf (misal `"halo"`), program bakal langsung crash (`ValueError`). Pastikan input dicek dulu sebelum diubah

## Technical Summary
- Fungsi `int("4.2")` bakal bikin error karena teksnya mengandung titik desimal; harus diubah ke `float("4.2")` dulu baru ke `int()`

## Spesifications
- 

## Compability

| Perintah Casting | Python 3.x | JavaScript | Java | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Teks ke Bulat | `int("3")` | `parseInt("3")` | `Integer.parseInt("3")` | Python langsung error kalau teksnya bukan angka |
| Angka ke Teks | `str(2)` | `String(2)` | `String.valueOf(2)` | Wajib dipakai kalau mau gabung teks dan angka pakai `+` |

## Reference
- W3Schools. (n.d.). Python casting. https://www.w3schools.com/python/python_casting.asp
