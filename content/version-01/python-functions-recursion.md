# Functions – Recursion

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
