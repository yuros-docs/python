---
date: 2026-12-24T09:00:00+07:00
title: menghapus item set
group: python sets
sorts: 70
terms: programming
owner: tiara sasa sabilah
description: "membahas cara menghapus item set di python"
---
## General

### Remove Set Items
Buat hapus isi set bisa pakai `remove()`, `discard()`, atau `pop()`. Kalau mau ngosongin set pakai `clear()`, dan kalau mau hapus set-nya sekalian pakai `del`.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `remove()` | Menghapus item, error kalau tidak ada |
| `discard()` | Menghapus item, tidak error kalau tidak ada |
| `pop()` | Menghapus satu item sembarang |
| `clear()` | Mengosongkan set |
| `del` | Menghapus set sepenuhnya |

## Example
### Example 1: remove()
Dipakai buat hapus nilai tertentu. Kalau nilainya tidak ada, bakal muncul `KeyError`.

```python
thisset = {"apple", "banana", "cherry"}
thisset.remove("banana")
print(thisset)
```

**Example 1.1**

```python
a = {1, 2, 3}
a.remove(2)
print(a)
```

**Example 1.2**

```python
h = {"kucing", "ikan"}
h.remove("ikan")
print(h)
```

**Example 1.3**

```python
s = {"x"}
s.remove("x")
print(s)  # set()
```

**Example 1.4**

```python
s = {1}
if 5 in s:
    s.remove(5)
print(s)
```

**Example 1.5**

```python
s = {1}
try:
    s.remove(9)
except KeyError:
    print("Item tidak ada")
```

### Example 2: discard()
Sama buat hapus nilai tertentu, tapi tidak error walaupun nilainya tidak ada.

```python
thisset = {"apple", "banana", "cherry"}
thisset.discard("banana")
print(thisset)
```

**Example 2.1**

```python
a = {1, 2, 3}
a.discard(1)
print(a)
```

**Example 2.2**

```python
s = {"apel"}
s.discard("jeruk")
print(s)
```

**Example 2.3**

```python
s = set()
s.discard(1)
print(s)
```

**Example 2.4**

```python
nama = {"Andi", "Budi"}
nama.discard("Budi")
print(nama)
```

**Example 2.5**

```python
s = {1, 2, 3, 4}
for n in (2, 4, 6):
    s.discard(n)
print(s)
```

### Example 3: pop()
Hapus satu nilai secara acak, terus nilai yang dihapus itu dikembaliin.

```python
thisset = {"apple", "banana", "cherry"}
x = thisset.pop()
print(x)
print(thisset)
```

**Example 3.1**

```python
a = {10, 20}
print(a.pop())
print(a)
```

**Example 3.2**

```python
s = {"satu"}
item = s.pop()
print(item, s)
```

**Example 3.3**

```python
s = {1, 2, 3}
s.pop()
print(len(s))
```

**Example 3.4**

```python
s = {4, 5, 6}
while s:
    print(s.pop())
```

**Example 3.5**

```python
s = set()
try:
    s.pop()
except KeyError:
    print("Set kosong")
```

### Example 4: clear()
Dipakai buat ngosongin isi set.

```python
thisset = {"apple", "banana", "cherry"}
thisset.clear()
print(thisset)
```

**Example 4.1**

```python
a = {1, 2}
a.clear()
print(a)
```

**Example 4.2**

```python
h = {"ikan"}
h.clear()
print(len(h))
```

**Example 4.3**

```python
s = {True}
s.clear()
print(type(s))
```

**Example 4.4**

```python
s = {1}
s.clear()
s.add(2)
print(s)
```

**Example 4.5**

```python
a = {1, 2}
b = a
a.clear()
print(b)  # ikut kosong
```

### Example 5: del
Dipakai buat hapus set-nya sekalian. Baris `print` di contoh ini emang sengaja error.

```python
thisset = {"apple", "banana", "cherry"}
del thisset
print(thisset)  # NameError
```

**Example 5.1**

```python
a = {1}
del a
```

**Example 5.2**

```python
x = {1}
y = {2}
del x, y
```

**Example 5.3**

```python
s = set()
del s
```

**Example 5.4**

```python
a = {1, 2}
b = a
del a
print(b)  # set masih ada lewat b
```

**Example 5.5**

```python
s = {"z"}
del s
try:
    print(s)
except NameError:
    print("Set sudah dihapus")
```

## Security and Privacy
`del` sama `clear()` tidak menjamin datanya benar-benar hilang dari memori, jadi jangan diandalin buat hapus data rahasia.

## Technical Summary
`remove()`, `discard()`, sama `pop()` rata-rata waktunya O(1), kalau `clear()` O(n).

## Spesifications
`remove()`, `discard()`, `pop()`, sama `clear()` itu metode bawaan set.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Remove set items*. https://www.w3schools.com/python/python_sets_remove.asp