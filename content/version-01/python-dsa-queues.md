---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Queues"
group: "Python - DSA"
sorts: 7
terms: "programing"
owner: Nada Rajwa Insania
description: "Struktur data FIFO"
---

## General
Queue kebalikannya stack, yaitu FIFO: siapa datang duluan, dilayani duluan. Persis antrean di loket.

## Attribute
| Atribut | Keterangan |
|---|---|
| enqueue | Masuk di belakang |
| dequeue | Keluar dari depan |
| front | Elemen terdepan |
| size | Jumlah elemen |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Deque

```python
from collections import deque
q = deque(["Ani", "Budi"])
q.append("Citra")
print(q.popleft(), q)
```

### code snipet 2: Class Queue

```python
class Queue:
    def __init__(self): self.items = deque()
    def enqueue(self, x): self.items.append(x)
    def dequeue(self): return self.items.popleft() if self.items else None
a = Queue(); a.enqueue(1); a.enqueue(2)
print(a.dequeue())
```

### code snipet 3: Thread-safe queue

```python
from queue import Queue as SafeQueue
sq = SafeQueue(maxsize=10)
sq.put("job")
print(sq.get())
```

### code snipet 4: Priority queue

```python
import heapq
pq = []
heapq.heappush(pq, (2, "biasa")); heapq.heappush(pq, (1, "darurat"))
print(heapq.heappop(pq))
```

### code snipet 5: Antrean terbatas

```python
log = deque(maxlen=3)
for i in range(5): log.append(i)
print(log)
```

## Security and Privacy
Antrean tanpa batas bisa menghabiskan memori kalau dibanjiri request.

## Technical Summary
Pakai deque, karena list.pop(0) itu O(n) sedangkan popleft() O(1). Operasi heap O(log n).

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Queues with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_queues.asp
