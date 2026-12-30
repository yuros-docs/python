---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Binary Search Trees"
group: "Python - DSA"
sorts: 12
terms: "programing"
owner: Nada Rajwa Insania
description: "Binary tree terurut untuk pencarian"
---

## General
BST punya aturan tambahan: nilai yang lebih kecil ditaruh di kiri, yang lebih besar di kanan. Karena itu pencarian bisa langsung membuang separuh cabang di tiap langkah, selama tree-nya seimbang.

## Attribute
| Atribut | Keterangan |
|---|---|
| key | Nilai pembanding |
| left | Subtree nilai lebih kecil |
| right | Subtree nilai lebih besar |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Insert

```python
class Node:
    def __init__(self, data, left=None, right=None):
        self.data, self.left, self.right = data, left, right
def insert(n, x):
    if not n: return Node(x)
    if x < n.data: n.left = insert(n.left, x)
    elif x > n.data: n.right = insert(n.right, x)
    return n
root = None
for x in [13, 7, 15, 3, 8]: root = insert(root, x)
print(root.data)
```

### code snipet 2: Search

```python
def search(n, x):
    while n and n.data != x:
        n = n.left if x < n.data else n.right
    return n is not None
print(search(root, 8), search(root, 9))
```

### code snipet 3: Nilai terkecil

```python
def minimum(n):
    while n.left: n = n.left
    return n.data
print(minimum(root))
```

### code snipet 4: Hasil terurut

```python
def ino(n):
    return ino(n.left) + [n.data] + ino(n.right) if n else []
print(ino(root))
```

### code snipet 5: Delete

```python
def delete(n, x):
    if not n: return None
    if x < n.data: n.left = delete(n.left, x)
    elif x > n.data: n.right = delete(n.right, x)
    else:
        if not n.left: return n.right
        if not n.right: return n.left
        n.data = minimum(n.right)
        n.right = delete(n.right, n.data)
    return n
root = delete(root, 7)
print(ino(root))
```

## Security and Privacy
Kalau input masuk dalam keadaan urut, BST jadi miring dan lambat. Ini bisa dimanfaatkan orang iseng.

## Technical Summary
Sekitar O(log n) kalau seimbang, O(n) kalau miring.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Binary Search Trees with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_binarysearchtrees.asp
