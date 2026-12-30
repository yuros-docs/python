---
date: 2026-12-29T09:00:00+07:00
title: "Functions–Recursion"
group: "Python"
sorts: 7
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Fungsi yang memanggil dirinya sendiri"
---

---

# Functions – Recursion

## General
*Recursion* (rekursi) artinya fungsi memanggil dirinya sendiri. Harus ada **base case** (kapan berhenti) dan **recursive case** (memanggil lagi dengan masalah lebih kecil).

## Contoh 1: Hitung mundur
```python
def mundur(n):
    if n <= 0:
        print("Selesai")
    else:
        print(n)
        mundur(n - 1)

mundur(3)
```

## Contoh 2: Faktorial
```python
def faktorial(n):
    if n <= 1:
        return 1
    return n * faktorial(n - 1)

print(faktorial(5))  # 120
```

## Contoh 3: Fibonacci
```python
def fib(n):
    if n <= 1:
        return n
    return fib(n - 1) + fib(n - 2)

print(fib(7))  # 13
```

## Contoh 4: Menjumlahkan list
```python
def jumlah(data):
    if not data:
        return 0
    return data[0] + jumlah(data[1:])

print(jumlah([1, 2, 3]))  # 6
```

## Contoh 5: Batas kedalaman rekursi
```python
import sys
print(sys.getrecursionlimit())  # biasanya 1000
```
Rekursi tanpa base case akan berakhir dengan `RecursionError`. Batasnya bisa diubah dengan `sys.setrecursionlimit()`, tetapi perlu hati-hati.

## Attribute
| Atribut | Keterangan |
|---|---|
| `Base case` | Kondisi berhenti |
| `Recursive case` | Pemanggilan diri dengan masalah lebih kecil |
| `Recursion limit` | Batas kedalaman pemanggilan |

## Example

### code snipet 1

Hitung mundur

Fungsi terus memanggil dirinya dengan angka lebih kecil sampai 0.

```python
def mundur(n):
    if n <= 0:
        print("Selesai")
    else:
        print(n)
        mundur(n - 1)

mundur(3)
```

### code snipet 2

Faktorial

Faktorial adalah hasil kali semua bilangan dari 1 sampai `n`.

```python
def faktorial(n):
    if n <= 1:
        return 1
    return n * faktorial(n - 1)

print(faktorial(5))  # 120
```

### code snipet 3

Fibonacci

Setiap angka Fibonacci adalah jumlah dua angka sebelumnya.

```python
def fib(n):
    if n <= 1:
        return n
    return fib(n - 1) + fib(n - 2)

print(fib(7))  # 13
```

### code snipet 4

Menjumlahkan list

Elemen pertama ditambahkan dengan jumlah sisa list.

```python
def jumlah(data):
    if not data:
        return 0
    return data[0] + jumlah(data[1:])

print(jumlah([1, 2, 3]))  # 6
```

### code snipet 5

Batas kedalaman rekursi

`sys.getrecursionlimit()` menampilkan batas kedalaman yang berlaku.

```python
import sys
print(sys.getrecursionlimit())  # biasanya 1000
```

## Security and Privacy
Batasi ukuran input dari pengguna. Rekursi yang terlalu dalam dapat menghentikan program atau dimanfaatkan untuk mengganggu layanan.

## Technical Summary
Setiap pemanggilan memakai satu frame pada call stack. CPython tidak mengoptimalkan tail recursion.

## Spesifications
Batas bawaan CPython umumnya 1000 dan dapat dibaca dengan `sys.getrecursionlimit()`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| Rekursi | Semua versi | Didukung |
| RecursionError | 3.5 | Sebelumnya RuntimeError |

## Reference
https://www.w3schools.com/python/default.asp
rsi tanpa base case akan berakhir dengan `RecursionError`. Batasnya bisa diubah dengan `sys.setrecursionlimit()`, tetapi perlu hati-hati.
