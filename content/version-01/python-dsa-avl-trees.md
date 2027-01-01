---
date: 2026-12-27T14:00:00+07:00
title: "DSA – AVL Trees"
group: "Python - DSA"
sorts: 13
terms: "programing"
owner: Nada Rajwa Insania
description: "BST yang menyeimbangkan diri"
---

## General
AVL tree itu BST yang menjaga dirinya tetap seimbang. Begitu selisih tinggi kiri dan kanan lebih dari 1, dilakukan rotasi.

## Attribute
| Atribut | Keterangan |
|---|---|
| height | Tinggi node |
| balance factor | Tinggi kiri dikurangi tinggi kanan |
| rotation | Rotasi LL, RR, LR, RL |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Node dan tinggi

```python
class Node:
    def __init__(self, data):
        self.data, self.left, self.right, self.h = data, None, None, 1
def h(n): return n.h if n else 0
def update(n): n.h = 1 + max(h(n.left), h(n.right))
def balance(n): return h(n.left) - h(n.right)
```

### code snipet 2: Rotasi kanan

```python
def right(y):
    x = y.left
    y.left, x.right = x.right, y
    update(y); update(x)
    return x
```

### code snipet 3: Rotasi kiri

```python
def left(x):
    y = x.right
    x.right, y.left = y.left, x
    update(x); update(y)
    return y
```

### code snipet 4: Insert seimbang

```python
def insert(n, x):
    if not n: return Node(x)
    if x < n.data: n.left = insert(n.left, x)
    elif x > n.data: n.right = insert(n.right, x)
    else: return n
    update(n)
    if balance(n) > 1:
        if x > n.left.data: n.left = left(n.left)
        return right(n)
    if balance(n) < -1:
        if x < n.right.data: n.right = right(n.right)
        return left(n)
    return n
```

### code snipet 5: Uji dengan data terurut

```python
root = None
for x in range(1, 8): root = insert(root, x)
print(root.data, root.h, balance(root))
```

## Security and Privacy
Rotasi otomatis mencegah tree jadi miring gara-gara urutan input. Jumlah data tetap perlu dibatasi.

## Technical Summary
Search, insert, delete O(log n). Contoh kode baru sampai insert.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *AVL Trees with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_avltrees.asp
