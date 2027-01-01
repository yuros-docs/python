---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Python DSA"
group: "Python - DSA"
sorts: 4
terms: "programing"
owner: Nada Rajwa Insania
description: "Pengantar struktur data dan algoritma di Python"
---

## General
DSA itu dua hal yang saling terkait: cara menyimpan data dan cara mengolahnya. Python sudah punya list, tuple, set, dan dict. Struktur lain seperti linked list, tree, atau graph biasanya kita buat sendiri dengan class.

## Attribute
| Atribut | Keterangan |
|---|---|
| list | Berurutan dan dapat diubah |
| tuple | Berurutan dan tidak dapat diubah |
| set | Elemen unik |
| dict | Pasangan key-value |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Struktur bawaan

```python
data = [3, 1, 2]; point = (4, 5); unik = {1, 1, 2}; umur = {"Ani": 20}
print(data, point, unik, umur)
```

### code snipet 2: Linear search

```python
def linear_search(a, x):
    for i, v in enumerate(a):
        if v == x:
            return i
    return -1
print(linear_search(data, 2))
```

### code snipet 3: Binary search

```python
from bisect import bisect_left
a = [1, 3, 5, 7, 9]
i = bisect_left(a, 7)
print(i if i < len(a) and a[i] == 7 else -1)
```

### code snipet 4: Sorting

```python
print(sorted(data), sorted(data, reverse=True))
```

### code snipet 5: Bubble sort

```python
def bubble_sort(a):
    a = a.copy()
    for end in range(len(a) - 1, 0, -1):
        for i in range(end):
            if a[i] > a[i + 1]:
                a[i], a[i + 1] = a[i + 1], a[i]
    return a
print(bubble_sort([5, 2, 4, 1]))
```

## Security and Privacy
Algoritma yang lambat bisa jadi celah kalau ukuran inputnya tidak dibatasi.

## Technical Summary
Linear search O(n), binary search O(log n) asalkan data sudah urut, bubble sort O(n²), sorted() O(n log n).

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Python DSA*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa.asp
