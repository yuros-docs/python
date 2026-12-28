---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Trees"
group: "Python - DSA"
sorts: 10
terms: "programing"
owner: Nada Rajwa Insania
description: "Struktur data hierarkis"
---

## General
Tree dipakai untuk data bertingkat, misalnya folder di komputer. Ada satu root di paling atas, lalu bercabang ke bawah tanpa pernah berputar balik.

## Attribute
| Atribut | Keterangan |
|---|---|
| root | Node teratas |
| child | Node turunan |
| leaf | Node tanpa anak |
| height | Jalur terpanjang dari root ke leaf |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Node tree

```python
class TreeNode:
    def __init__(self, data):
        self.data, self.children = data, []
    def add(self, data):
        c = TreeNode(data); self.children.append(c); return c
root = TreeNode("/"); home = root.add("home"); root.add("etc"); home.add("nada")
print([c.data for c in root.children])
```

### code snipet 2: Cetak hierarki

```python
def cetak(n, level=0):
    print("  " * level + n.data)
    for c in n.children: cetak(c, level + 1)
cetak(root)
```

### code snipet 3: Jumlah node

```python
def jumlah(n): return 1 + sum(map(jumlah, n.children))
print(jumlah(root))
```

### code snipet 4: Tinggi tree

```python
def tinggi(n): return 1 + max(map(tinggi, n.children), default=-1)
print(tinggi(root))
```

### code snipet 5: Level order

```python
from collections import deque
q = deque([root])
while q:
    n = q.popleft(); print(n.data); q.extend(n.children)
```

## Security and Privacy
Data bersarang yang terlalu dalam bisa memicu RecursionError. Kalau tree-nya mewakili file, validasi path-nya.

## Technical Summary
Menelusuri semua node O(n). Tinggi dihitung dari jumlah edge.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Trees with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_trees.asp
