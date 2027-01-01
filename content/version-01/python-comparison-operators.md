---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: comparison-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Comparison Operators yang membahas penggunaan operator perbandingan untuk membandingkan dua nilai serta menentukan hubungan antarangka melalui hasil True atau False.
---

## General 
Comparison Operators (Operator Perbandingan)
Operator perbandingan digunakan untuk membandingkan dua nilai
| Operator | Nama                     | Contoh  |
| :------- | :----------------------- | :------ |
| ==       | Sama dengan              | x == y  |
| !=       | Tidak sama dengan        | x != y  |
| >        | Lebih besar dari         | x > y   |
| <        | Lebih kecil dari         | x < y   |
| >=       | Lebih besar atau sama dengan | x >= y |
| <=       | Lebih kecil atau sama dengan | x <= y |

## Attribute
Comparison Operators
Equal Operator (`==`)
Not Equal Operator (`!=`)
Greater Than Operator (`>`)
Less Than Operator (`<`)
Greater Than or Equal Operator (`>=`)
Less Than or Equal Operator (`<=`)
Chained Comparison
Logical Operator (`and`)
Boolean Values (`True` dan `False`)

## Example
Contoh penggunaan Comparison Operators dalam Python meliputi perbandingan dua nilai menggunakan operator sama dengan, tidak sama dengan, lebih besar dari, lebih kecil dari, serta operator perbandingan berantai (chained comparison) menggunakan kondisi `and`.

### Code Snipet 1
```python
x = 10
y = 5
print(x == y)
print(x != y)
print(x > y)
print(x < y)
print(x >= y)
print(x <= y)
hasil :
False
True
True
False
True
False
```

### Code Snipet 2
```python
x = 3
y = 7
print(x == y)
print(x != y)
print(x > y)
print(x < y)
print(x >= y)
print(x <= y)
hasil :
False
True
False
True
False
True
```
### Code Snipet 3
```python
x = 3
print(1 < x < 5)
print(1 < x and x < 5)
hasil :
True
True
```
### Code Snipet 4
```python
x = 12
print(5 < x < 10)
print(5 < x and x < 10)
hasil :
False
False
```
### Code Snipet 5
```python
x = 7
print(2 < x < 10)
print(2 < x and x < 10)
hasil :
True
True
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Comparison Operators digunakan untuk membandingkan dua nilai dan menghasilkan nilai Boolean berupa True atau False. Operator ini juga dapat digunakan dalam perbandingan berantai (chained comparison) untuk memeriksa beberapa kondisi sekaligus.

## Spesifications
Menggunakan enam operator perbandingan (`==`, `!=`, `>`, `<`, `>=`, dan `<=`), nilai numerik, variabel, chained comparison, operator logika `and`, serta fungsi `print()`.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Operator | Comparison Operators |
| Sama Dengan | `==` |
| Tidak Sama Dengan | `!=` |
| Lebih Besar Dari | `>` |
| Lebih Kecil Dari | `<` |
| Lebih Besar atau Sama Dengan | `>=` |
| Lebih Kecil atau Sama Dengan | `<=` |
| Perbandingan Berantai | Chained Comparison |
| Operator Logika | `and` |
| Hasil Perbandingan | `True` dan `False` |
| Fungsi | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python comparison operators*. https://www.w3schools.com/python/python_operators_comparison.asp


