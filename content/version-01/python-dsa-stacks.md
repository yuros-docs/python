---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Stacks"
group: "Python - DSA"
sorts: 6
terms: "programing"
owner: Nada Rajwa Insania
description: "Struktur data LIFO"
---

## General
Stack mengikuti aturan LIFO: yang terakhir masuk, pertama keluar. Bayangkan tumpukan piring. Fitur undo biasanya pakai cara ini.

## Attribute
| Atribut | Keterangan |
|---|---|
| push | Menambah ke puncak |
| pop | Mengambil dari puncak |
| peek | Melihat puncak |
| isEmpty | Cek kosong |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Stack dengan list

```python
s = []
s.append("A"); s.append("B")
print(s[-1], s.pop(), s)
```

### code snipet 2: Class Stack

```python
class Stack:
    def __init__(self): self.items = []
    def push(self, x): self.items.append(x)
    def pop(self): return self.items.pop() if self.items else None
    def peek(self): return self.items[-1] if self.items else None
st = Stack(); st.push(1); st.push(2)
print(st.pop(), st.peek())
```

### code snipet 3: Membalik teks

```python
t = list("Python")
print("".join(t.pop() for _ in range(len(t))))
```

### code snipet 4: Cek tanda kurung

```python
def seimbang(teks):
    st, pasangan = [], {")": "(", "]": "[", "}": "{"}
    for c in teks:
        if c in pasangan.values(): st.append(c)
        elif c in pasangan:
            if not st or st.pop() != pasangan[c]: return False
    return not st
print(seimbang("{[()]}"), seimbang("(]"))
```

### code snipet 5: Undo

```python
riwayat, teks = [], ""
for kata in ["Halo ", "dunia"]:
    riwayat.append(teks); teks += kata
teks = riwayat.pop()
print(teks)
```

## Security and Privacy
Batasi ukuran stack kalau isinya dari pengguna. Riwayat undo juga bisa menyimpan data sensitif.

## Technical Summary
push, pop, dan peek semuanya O(1).

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Stacks with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_stacks.asp
