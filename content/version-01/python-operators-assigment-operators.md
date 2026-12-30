---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: assigment-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Assignment Operators yang membahas penggunaan operator penugasan untuk menetapkan dan memperbarui nilai variabel, termasuk penggunaan Walrus Operator (:=) melalui contoh kode.
---

## General 
Assignment Operators (Operator Penugasan)
Operator penugasan digunakan untuk menetapkan nilai ke variabel:
| Operator | Contoh         | Sama dengan       |
| :------- | :------------- | :---------------- |
| =        | x = 5          | x = 5             |
| +=       | x += 3         | x = x + 3         |
| -=       | x -= 3         | x = x - 3         |
| *=       | x *= 3         | x = x * 3         |
| /=       | x /= 3         | x = x / 3         |
| %=       | x %= 3         | x = x % 3         |
| //=      | x //= 3        | x = x // 3        |
| **=      | x **= 3        | x = x ** 3        |
| &=       | x &= 3         | x = x & 3         |
| \|=      | x \|= 3        | x = x \| 3        |
| ^=       | x ^= 3         | x = x ^ 3         |
| >>=      | x >>= 3        | x = x >> 3        |
| <<=      | x <<= 3        | x = x << 3        |
| :=       | print(x := 3)  | x = 3, print(x)   |

The Walrus Operator (Operator Walrus)
Python 3.8 memperkenalkan operator := , yang dikenal sebagai "operator walrus". Operator ini menetapkan nilai ke variabel sebagai bagian dari ekspresi yang lebih besar


## Attribute
Assignment Operators (`=`, `+=`, `-=`, `*=`, `/=`)
Arithmetic Assignment Operators (`%=`, `//=`, `**=`)
Bitwise Assignment Operators (`&=`, `|=`, `^=`, `>>=`, `<<=`)
Walrus Operator (`:=`)
Variable Assignment
Conditional Expression (`if`)
Built-in Functions (`len()` dan `print()`)

## Example
Contoh penggunaan Assignment Operators dalam Python meliputi penetapan nilai variabel, pembaruan nilai menggunakan operator penugasan, serta penggunaan Walrus Operator (`:=`) untuk menetapkan nilai variabel di dalam ekspresi.

### Code Snipet 1
```python
angka = [1, 2, 3, 4, 5]
if (jumlah := len(angka)) > 3:
    print(f"Daftar memiliki {jumlah} elemen")
hasil :
Daftar memiliki 5 elemen
```

### Code Snipet 2
```python
buah = ["apel", "mangga", "jeruk", "anggur"]
if (jumlah := len(buah)) > 3:
    print(f"Daftar memiliki {jumlah} buah")
hasil :
Daftar memiliki 4 buah
```

### Code Snipet 3
```python
hewan = ["kucing", "ayam", "bebek", "sapi", "kuda"]
if (jumlah := len(hewan)) > 3:
    print(f"Daftar memiliki {jumlah} hewan")
hasil :
Daftar memiliki 5 hewan
```
### Code Snipet 4
```python
warna = ["merah", "biru", "kuning", "hijau"]
if (jumlah := len(warna)) > 3:
    print(f"Daftar memiliki {jumlah} warna")
hasil :
Daftar memiliki 4 warna
```
### Code Snipet 5
```python
buku = ["novel", "komik", "dongeng", "cerpen", "puisi"]
if (jumlah := len(buku)) > 3:
    print(f"Daftar memiliki {jumlah} buku")
hasil :
Daftar memiliki 5 buku
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Assignment Operators digunakan untuk menetapkan atau memperbarui nilai variabel. Walrus Operator (`:=`) memungkinkan penetapan nilai variabel sekaligus penggunaannya dalam sebuah ekspresi.

## Spesifications
Menggunakan operator penugasan, operator aritmatika, operator bitwise, Walrus Operator (`:=`), variabel, fungsi `len()`, dan `print()`.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.8 atau lebih baru |
| Operator Penugasan | `=`, `+=`, `-=`, `*=`, `/=`, `%=`, `//=`, `**=`, `&=`, `\|=`, `^=`, `>>=`, `<<=` |
| Operator Walrus | `:=` |
| Fungsi | `len()` dan `print()` |
| Kondisi | `if` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python assignment operators*. https://www.w3schools.com/python/python_operators_assign.asp

