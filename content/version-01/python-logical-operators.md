---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: logical-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Logical Operators yang membahas penggunaan operator logika and, or, dan not untuk menggabungkan serta membalikkan hasil pernyataan bersyarat.
---

## General 
Logical Operators (Operator Logika)
Operator logika digunakan untuk menggabungkan pernyataan bersyarat:
| Operator | Deskripsi                                                   | Contoh                  |
| :------- | :----------------------------------------------------------- | :---------------------- |
| and      | Mengembalikan True jika kedua pernyataan bernilai benar      | x < 5 and x < 10        |
| or       | Mengembalikan True jika salah satu pernyataan bernilai benar | x < 5 or x < 4          |
| not      | Membalikkan hasil, mengembalikan False jika hasilnya benar   | not(x < 5 and x < 10)   |


## Attribute
Logical Operators
AND Operator (and)
OR Operator (or)
NOT Operator (not)
Conditional Statements
Boolean Values (True dan False)

## Example
Contoh penggunaan Python Logical Operators dalam Python meliputi penggabungan dan pembalikan hasil pernyataan bersyarat menggunakan operator `and`, `or`, dan `not`.

### Code Snipet 1
```python
x = 5
print(x > 0 and x < 10)
hasil :
True
```

### Code Snipet 2
```python
x = 5
print(x < 5 or x > 10)
hasil :
False
```
### Code Snipet 3
```python
x = 5
print(not(x > 3 and x < 10))
hasil :
False
```
### Code Snipet 4
```python
x = 8
print(x > 5 and x < 10)
hasil :
True
```
### Code Snipet 5
```python
x = 12
print(not(x < 5 or x > 10))
hasil :
False
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Python Logical Operators digunakan untuk menggabungkan atau membalikkan hasil pernyataan bersyarat menggunakan operator and, or, dan not. Hasil operasi logika berupa nilai Boolean, yaitu True atau False.

## Spesifications
Menggunakan operator logika and, or, dan not, pernyataan bersyarat, nilai Boolean (True dan False), variabel, serta fungsi print() untuk menampilkan hasil operasi logika.

## Compability

| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Operator | Logical Operators |
| Operator AND | `and` |
| Operator OR | `or` |
| Operator NOT | `not` |
| Fungsi AND | Menggabungkan dua kondisi yang harus bernilai benar |
| Fungsi OR | Menggabungkan dua kondisi dengan minimal satu kondisi bernilai benar |
| Fungsi NOT | Membalikkan hasil suatu kondisi |
| Tipe Hasil | Boolean (`True` dan `False`) |
| Fungsi Pendukung | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python logical operators*. https://www.w3schools.com/python/python_operators_logical.asp

