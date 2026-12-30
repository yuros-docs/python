---
date: 2026-12-30T07:10:00+07:00
title: python-operator-predence
group: python-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Operator Precedence yang membahas urutan prioritas operator dalam menentukan pelaksanaan operasi pada ekspresi Python.
---

## General 

Operator Precedence (Prioritas Operator)
Prioritas operator menjelaskan urutan pelaksanaan operasi.
Precedence Order (Urutan Prioritas)
Urutan prioritas dijelaskan dalam tabel di bawah ini, dimulai dengan prioritas tertinggi di bagian atas
| Operator                                                | Deskripsi                                                    |
| :------------------------------------------------------ | :------------------------------------------------------------ |
| `()`                                                    | Tanda kurung                                                  |
| `**`                                                    | Perpangkatan                                                  |
| `+x` `-x` `~x`                                          | Plus unary, minus unary, dan NOT bitwise                      |
| `*` `/` `//` `%`                                        | Perkalian, pembagian, pembagian bulat, dan modulus             |
| `+` `-`                                                 | Penjumlahan dan pengurangan                                   |
| `<<` `>>`                                               | Pergeseran bit ke kiri dan ke kanan                           |
| `&`                                                     | AND bitwise                                                   |
| `^`                                                     | XOR bitwise                                                   |
| `\|`                                                    | OR bitwise                                                    |
| `==` `!=` `>` `>=` `<` `<=` `is` `is not` `in` `not in` | Operator perbandingan, identitas, dan keanggotaan             |
| `not`                                                   | NOT logika                                                    |
| `and`                                                   | AND logika                                                    |
| `or`                                                    | OR logika                                                     |

Left-to-Right Evaluation(Evaluasi Kiri-ke-Kanan)
Jika dua operator memiliki prioritas yang sama, ekspresi dievaluasi dari kiri ke kanan.


## Attribute
Operator Precedence  
Precedence Order  
Left-to-Right Evaluation  
Arithmetic Operators  
Comparison Operators  
Logical Operators  
Bitwise Operators  
Identity Operators  
Membership Operators

## Example
Contoh penggunaan Python Operator Precedence dalam Python meliputi operasi aritmetika dan penggunaan tanda kurung untuk menentukan urutan pelaksanaan operasi serta menghasilkan nilai akhir dari suatu ekspresi.
### Code Snipet 1
```python
print((6 + 3) - (6 + 3))
hasil : 0
```

### Code Snipet 2
```python
print(100 + 5 * 3)
hasil : 115
```
### Code Snipet 3
```python
print(200 + 9 * 2)
hasil : 218
```
### Code Snipet 4
```python
print(10 + 2 - 5 + 3)
hasil :
10
```
### Code Snipet 5
```python
print(9 + 4 - 8 + 2)
hasil :
7
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Python Operator Precedence menentukan urutan pelaksanaan operator dalam suatu ekspresi. Operator dengan prioritas lebih tinggi dikerjakan terlebih dahulu. Jika memiliki prioritas yang sama, evaluasi umumnya dilakukan dari kiri ke kanan, dengan beberapa pengecualian seperti operator perpangkatan (`**`).

## Spesifications
Menggunakan urutan prioritas operator Python, tanda kurung (`()`), operator aritmetika, operator perbandingan, operator logika, operator bitwise, operator identitas, dan operator keanggotaan untuk menentukan urutan pelaksanaan ekspresi.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Materi | Operator Precedence |
| Pengaturan Prioritas | Precedence Order |
| Evaluasi Ekspresi | Left-to-Right Evaluation |
| Operator Aritmetika | `+`, `-`, `*`, `/`, `//`, `%`, `**` |
| Operator Bitwise | `&`, `\|`, `^`, `~`, `<<`, `>>` |
| Operator Perbandingan | `==`, `!=`, `>`, `<`, `>=`, `<=` |
| Operator Logika | `not`, `and`, `or` |
| Fungsi Pendukung | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python operator precedence*. https://www.w3schools.com/python/python_operators_precedence.asp
