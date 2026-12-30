---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: identify-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Identity Operators yang membahas penggunaan operator is dan is not untuk membandingkan identitas objek serta membedakannya dengan operator kesamaan nilai (==).
---

## General 
Identity Operators (Operator Identitas)
Operator identitas digunakan untuk membandingkan objek, bukan apakah objek tersebut sama, tetapi apakah objek tersebut benar-benar objek yang sama, dengan lokasi memori yang sama
| Operator | Deskripsi                                                | Contoh    |
| :------- | :------------------------------------------------------- | :-------- |
| is       | Mengembalikan True jika kedua variabel merupakan objek yang sama | x is y     |
| is not   | Mengembalikan True jika kedua variabel bukan objek yang sama    | x is not y |
Difference Between is and == (Perbedaan Antara is dan==)
is - Memeriksa apakah kedua variabel menunjuk ke objek yang sama di memori.
== - Memeriksa apakah nilai kedua variabel sama

## Attribute
Identity Operators
IS Operator (is)
IS NOT Operator (is not)
Object Identity
Object Comparison
Equality Operator (==)
Boolean Values (True dan False)

## Example
Contoh penggunaan Python Identity Operators dalam Python meliputi perbandingan identitas objek menggunakan operator is dan is not, serta perbandingan kesamaan nilai menggunakan operator ==.

### Code Snipet 1
```python
x = ["apel", "mangga"]
y = ["apel", "mangga"]
z = x
print(x is z)
print(x is y)
print(x == y)
hasil :
True
False
True
```

### Code Snipet 2
```python
x = [1, 2, 3]
y = [1, 2, 3]
z = x
print(x is z)
print(x is y)
print(x == y)
hasil :
True
False
True
```

### Code Snipet 3
```python
x = ["apel", "mangga"]
         y = ["apel", "mangga"]
         print(x == y)
         print(x is y)
         hasil :
         True
         False
```
### Code Snipet 4
```python
x = ["kucing", "kelinci"]
         y = ["kucing", "kelinci"]
         print(x == y)
         print(x is y)
         hasil :
         True
         False
```
### Code Snipet 5
```python
x = ["merah", "biru"]
         y = ["hijau", "kuning"]
         print(x == y)
         print(x is y)
         hasil :
         False
         False
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Python Identity Operators digunakan untuk memeriksa apakah dua variabel merujuk pada objek yang sama atau berbeda di memori. Operator yang digunakan adalah is dan is not. Berbeda dengan operator == yang membandingkan kesamaan nilai, operator identitas membandingkan identitas objek. Hasil perbandingan berupa Boolean, yaitu True atau False.

## Spesifications
Menggunakan operator identitas is dan is not, objek list, variabel, operator kesamaan ==, serta fungsi print() untuk menampilkan hasil perbandingan identitas dan nilai objek.

## Compability

| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Operator | Identity Operators |
| Operator Identitas | `is` dan `is not` |
| Operator Perbandingan | `==` |
| Fungsi Identitas | Memeriksa kesamaan atau perbedaan identitas objek |
| Fungsi Perbandingan | Memeriksa kesamaan nilai objek |
| Tipe Hasil | Boolean (`True` dan `False`) |
| Tipe Objek | List |
| Fungsi Pendukung | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python identity operators*. https://www.w3schools.com/python/python_operators_identity.asp
