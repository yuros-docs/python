---
date: 2026-12-30T14:45:00+07:00
title: "Concatenate Strings"
group: "Python"
sorts: 27
terms: "programming"
owner: ZakiiH
description: "Cara menggabungkan dua atau lebih variabel teks (string concatenation) menggunakan tanda tambah (+) di Python"
---

## General
Concatenate Strings artinya menggabungkan dua atau lebih potongan teks menjadi satu kalimat utuh. Di Python, caranya simpel banget: kita cukup memakai simbol tambah (`+`) di antara variabel-variabel teks tersebut.

Satu hal yang sering bikin pemula keliru: simbol `+` cuma menempelkan teks apa adanya tanpa otomatis memberi jarak. Jadi kalau mau ada spasi di antara dua kata yang digabung, kita harus menambahkan tanda kutip berisi spasi `" "` di tengah-tengahnya.

## Attribute
- **Operator Penggabung**: Simbol tambah (`+`)
- **Pemisah Spasi**: Menambahkan `" "` di antara dua variabel teks (`a + " " + b`)

## Example

### code snippet 1
```python
a = "Hello"
b = "World"
c = a + b
print(c)
```

### code snippet 2
```python
a = "Hello"
b = "World"
c = a + " " + b
print(c)
```

### code snippet 3
```python
depan = "Zakii"
belakang = "Haekal"
nama_lengkap = depan + " " + belakang
print(nama_lengkap)
```

### code snippet 4
```python
salam = "Halo"
nama = "Teman"
kalimat = salam + ", " + nama + "!"
print(kalimat)
```

### code snippet 5
```python
pesan = "Belajar "
pesan += "Python"
print(pesan)
```

## Security and Privacy
- Hindari menggabungkan teks perintah database (SQL) secara langsung memakai tanda `+` dengan input dari pengguna, karena cara ini rawan terkena serangan SQL Injection

## Technical Summary
- Di Python, operator `+` hanya bisa menggabungkan sesama teks (`str`). Kalau salah satunya berupa angka (`int` atau `float`), Python bakal memunculkan pesan error `TypeError`

## Spesifications
- 

## Compability

| Penggabungan Teks | Python 3.x | JavaScript | Java | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Teks + Teks | `"A" + "B"` -> `"AB"` | `"A" + "B"` -> `"AB"` | `"A" + "B"` -> `"AB"` | Sama di semua bahasa |
| Teks + Angka | Error (`TypeError`) | Otomatis jadi teks (`"A5"`) | Otomatis jadi teks (`"A5"`) | Di Python angka harus diubah ke `str()` dulu atau pakai f-string |

## Reference
- W3Schools. (n.d.). Python - String concatenation. https://www.w3schools.com/python/python_strings_concatenate.asp
