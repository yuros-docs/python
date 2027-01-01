---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Binary Trees"
group: "Python - DSA"
sorts: 11
terms: "programing"
owner: Nada Rajwa Insania
description: "Tree dengan maksimal dua anak per node"
---

## General
Binary tree adalah tree yang tiap node-nya maksimal punya dua anak, kiri dan kanan.

## Attribute
| Atribut | Keterangan |
|---|---|
| left | Anak kiri |
| right | Anak kanan |
| data | Nilai node |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Membuat tree

```python
class Node:
    def __init__(self, data, left=None, right=None):
        self.data, self.left, self.right = data, left, right
root = Node("R", Node("A", Node("C")), Node("B"))
print(root.left.data, root.right.data)
```

### code snipet 2: Pre-order

```python
def pre(n):
    if n: print(n.data, end=" "); pre(n.left); pre(n.right)
pre(root)
```

### code snipet 3: In-order

```python
def ino(n):
    if n: ino(n.left); print(n.data, end=" "); ino(n.right)
ino(root)
```

### code snipet 4: Post-order

```python
def post(n):
    if n: post(n.left); post(n.right); print(n.data, end=" ")
post(root)
```

### code snipet 5: Hitung leaf

```python
def leaf(n):
    if not n: return 0
    if not n.left and not n.right: return 1
    return leaf(n.left) + leaf(n.right)
print(leaf(root))
```

## Security and Privacy
Untuk data dari luar, lebih aman pakai traversal iteratif.

## Technical Summary
Traversal O(n), memori O(h) dengan h tinggi tree.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Binary Trees with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_binarytrees.asp
