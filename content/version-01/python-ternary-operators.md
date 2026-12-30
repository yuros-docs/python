---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: ternary-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Ternary Operators yang membahas penggunaan ekspresi kondisi untuk menentukan nilai berdasarkan hasil benar atau salah, termasuk penggunaan nested ternary melalui berbagai contoh kode.
---

## General 
The Ternary Operator (Operator Ternary)
Operator ternary memungkinkan Anda untuk menetapkan satu nilai jika suatu kondisi benar, dan nilai lain jika kondisi tersebut salah


## Attribute
Conditional Expression
If Condition
Else Condition
True Expression
False Expressio
Nested Ternary Operator

## Example
Contoh penggunaan Ternary Operator dalam Python meliputi penentuan hasil berdasarkan perbandingan angka, umur, nilai, suhu, hari, dan kondisi lainnya menggunakan ekspresi ternary.

### Code Snipet 1
```python
angka = 8
hasil = "Lulus!" if angka > 5 else "Tidak Lulus"
print(hasil)
hasil :
Lulus!
```

### Code Snipet 2
```python
umur = 17
hasil = "Dewasa" if umur >= 17 else "Anak-anak"
print(hasil)
hasil :
Dewasa
```
### Code Snipet 3
```python
nilai = 60
hasil = "Berhasil" if nilai >= 75 else "Belum Berhasil"
print(hasil)
hasil :
Belum Berhasil
```

### Code Snipet 4
```python
suhu = 30
hasil = "Panas" if suhu > 25 else "Dingin"
print(hasil)
hasil :
Panas
```

### Code Snipet 5
```python
angka = 1
hari = "Senin" if angka == 1 else "Selasa" if angka == 2 else "Rabu" if angka == 3 else "Hari lainnya"
print(hari)
hasil :
Senin
```

### Code Snipet 6
```python
angka = 4
hari = "Kamis" if angka == 4 else "Jumat" if angka == 5 else "Sabtu" if angka == 6 else "Hari lainnya"
print(hari)
hasil :
Kamis``
```

### Code Snipet 7
```python
nilai = 90
hasil = "A" if nilai >= 90 else "B" if nilai >= 80 else "C" if nilai >= 70 else "D"
print(hasil)
hasil :
A
```

### Code Snipet 8
```python
angka = 2
hasil = "Genap" if angka == 2 else "Ganjil" if angka == 3 else "Nol"
print(hasil)
hasil :
Genap
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Operator ternary digunakan untuk menentukan dan mengembalikan nilai berdasarkan kondisi benar atau salah dalam satu baris ekspresi.

## Spesifications
Menggunakan kondisi if dan else, operator perbandingan, serta nested ternary untuk menentukan beberapa kemungkinan hasil.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Operator | Ternary Operator |
| Kondisi | if dan else |
| Ekspresi | Conditional Expression |
| Operator Perbandingan | >, >=, == |
| Jenis Ekspresi | Ternary dan Nested Ternary |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python ternary operators*. 
https://www.w3schools.com/python/python_ternary_operator.asp
