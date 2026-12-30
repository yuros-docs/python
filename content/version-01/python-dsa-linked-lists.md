---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Linked Lists"
group: "Python - DSA"
sorts: 8
terms: "programing"
owner: Nada Rajwa Insania
description: "Daftar node yang saling terhubung"
---

## General
Linked list adalah rangkaian node. Tiap node menyimpan data dan penunjuk ke node sesudahnya, jadi posisinya di memori tidak perlu berurutan.

## Attribute
| Atribut | Keterangan |
|---|---|
| data | Nilai node |
| next | Referensi node berikutnya |
| head | Node pertama |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Membuat node

```python
class Node:
    def __init__(self, data, next=None):
        self.data, self.next = data, next
head = Node(1, Node(2, Node(3)))
print(head.data, head.next.data)
```

### code snipet 2: Traversal

```python
def to_list(h):
    out = []
    while h:
        out.append(h.data); h = h.next
    return out
print(to_list(head))
```

### code snipet 3: Sisip di depan

```python
head = Node(0, head)
print(to_list(head))
```

### code snipet 4: Hapus nilai

```python
def hapus(h, x):
    if h is None: return None
    if h.data == x: return h.next
    h.next = hapus(h.next, x)  # rekursif, untuk list pendek
    return h
head = hapus(head, 2)
print(to_list(head))
```

### code snipet 5: Membalik list

```python
prev = None
while head:
    head.next, prev, head = prev, head, head.next
head = prev
print(to_list(head))
```

## Security and Privacy
Awas siklus tidak sengaja, traversal bisa berputar terus.

## Technical Summary
Cari elemen O(n). Sisip di depan O(1).

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Linked Lists with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_linkedlists.asp
