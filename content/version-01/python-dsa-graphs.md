---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Graphs"
group: "Python - DSA"
sorts: 14
terms: "programing"
owner: Nada Rajwa Insania
description: "Vertex dan edge untuk memodelkan relasi"
---

## General
Graph berisi titik (vertex) dan garis penghubung (edge). Cocok untuk memodelkan pertemanan, rute jalan, atau jaringan. Bisa berarah, bisa berbobot.

## Attribute
| Atribut | Keterangan |
|---|---|
| vertex | Simpul |
| edge | Hubungan antar simpul |
| weight | Bobot sisi |
| directed | Arah hubungan |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Adjacency list

```python
graph = {"A": ["B", "C"], "B": ["A", "D"], "C": ["A"], "D": ["B"]}
print(graph["A"])
```

### code snipet 2: Adjacency matrix

```python
v = list(graph)
m = [[int(b in graph[a]) for b in v] for a in v]
print(m)
```

### code snipet 3: DFS

```python
def dfs(a, seen=None):
    seen = seen if seen is not None else []
    seen.append(a)
    for b in graph[a]:
        if b not in seen: dfs(b, seen)
    return seen
print(dfs("A"))
```

### code snipet 4: BFS

```python
from collections import deque
seen, q = {"A"}, deque(["A"])
while q:
    a = q.popleft(); print(a)
    for b in graph[a]:
        if b not in seen: seen.add(b); q.append(b)
```

### code snipet 5: Jalur berbobot (Dijkstra)

```python
import heapq
w = {"A": {"B": 4, "C": 1}, "B": {}, "C": {"B": 2}}
dist, pq = {"A": 0}, [(0, "A")]
while pq:
    d, a = heapq.heappop(pq)
    if d > dist[a]: continue
    for b, c in w[a].items():
        if d + c < dist.get(b, float("inf")):
            dist[b] = d + c; heapq.heappush(pq, (d + c, b))
print(dist)
```

## Security and Privacy
Data relasi bisa membocorkan identitas walaupun nama sudah dihapus, jadi batasi siapa yang boleh mengaksesnya.

## Technical Summary
BFS dan DFS O(V+E). Matrix butuh memori O(V²). Dijkstra tidak bisa dipakai kalau ada bobot negatif.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Graphs with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_graphs.asp
