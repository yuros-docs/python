---
date: 2026-12-30T14:50:00+07:00
title: "Format Strings"
group: "Python"
sorts: 28
terms: "programming"
owner: ZakiiH
description: "Cara menyisipkan angka dan variabel ke dalam teks di Python menggunakan f-string dan modifier format angka"
---

## General
Python nggak bolehin kita menggabungkan teks dan angka secara langsung memakai tanda `+`. Solusi paling gampang di Python adalah memakai F-Strings (huruf `f` kecil ditaruh tepat sebelum tanda kutip pembuka teks).

Di dalam f-string, kita bisa langsung memasukkan variabel, operasi matematika, bahkan memanggil fungsi di dalam tanda kurung kurawal `{}`. Kita juga bisa menambahkan titik dua (`:`) di dalam kurung kurawal tersebut sebagai modifier untuk mengatur format tampilan angka, misalnya membatasi angka di belakang koma menjadi 2 digit desimal (`:.2f`).

## Attribute
- **Sintaks F-String**: `f"Teks {variabel}"`
- **Placeholder**: Tanda kurung kurawal `{}` sebagai tempat menaruh variabel atau hitungan
- **Format Desimal**: `{harga:.2f}` untuk menampilkan angka dengan 2 angka di belakang koma

## Example

### code snippet 1
```python
age = 36
txt = f"My name is John, I am {age}"
print(txt)
```

### code snippet 2
```python
price = 59
txt = f"The price is {price} dollars"
print(txt)
```

### code snippet 3
```python
price = 59
txt = f"The price is {price:.2f} dollars"
print(txt)
```

### code snippet 4
```python
txt = f"The price is {20 * 59} dollars"
print(txt)
```

### code snippet 5
```python
nama = "ZakiiH"
nilai = 92.567
print(f"Mahasiswa {nama} mendapat nilai akhir {nilai:.1f}")
```

## Security and Privacy
- Jangan memakai f-string untuk menyusun query database atau perintah terminal yang memuat data langsung dari input pengguna, karena berisiko disusupi perintah berbahaya. Sebaiknya selalu pakai fitur parameterized query

## Technical Summary
- Fitur f-string (PEP 498) mulai tersedia sejak Python 3.6 dan bekerja jauh lebih cepat serta ringkas dibandingkan metode lama seperti `.format()` atau tanda `%`

## Spesifications
- 

## Compability

| Format Teks | Python 3.0 - 3.5 | Python 3.6+ | JavaScript | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| F-String (`f"{x}"`) | Tidak didukung | Didukung penuh | Mirip Template Literal `` `\${x}` `` | Cara paling direkomendasikan di Python modern |
| Metode `.format()` | Didukung | Didukung | Tidak ada | Versi lama sebelum adanya f-string |

## Reference
- W3Schools. (n.d.). Python - Format - Strings.https://www.w3schools.com/python/python_strings_format.asp
