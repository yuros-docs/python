---
date: 2026-12-24T09:00:00+07:00
title: frozenset
group: python sets
sorts: 73
terms: programming
owner: tiara sasa sabilah
description: "membahas frozenset, yaitu set yang tidak bisa diubah di python"
---
## General

### Frozenset
Frozenset itu versi set yang *immutable*, isinya sama-sama tidak boleh ganda dan tidak berurutan kayak set, tapi kalau udah dibuat tidak bisa ditambah atau dihapus.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `frozenset()` | Membuat frozenset |
| `union()` | Menggabungkan item |
| `issubset()` | Mengecek apakah semua item ada di set lain |
| `issuperset()` | Mengecek apakah berisi semua item set lain |
| `isdisjoint()` | Mengecek apakah tidak ada item yang sama |

## Example
### Example 1: Membuat Frozenset
Frozenset dibuat pakai `frozenset()`, isinya bisa diambil dari *iterable*.

```python
x = frozenset({"apple", "banana", "cherry"})
print(x)
print(type(x))
```

**Example 1.1**

```python
print(frozenset([1, 2, 2]))
```

**Example 1.2**

```python
print(frozenset(("a", "b")))
```

**Example 1.3**

```python
print(frozenset("halo"))
```

**Example 1.4**

```python
print(frozenset(range(4)))
```

**Example 1.5**

```python
kosong = frozenset()
print(len(kosong))
```

### Example 2: Tidak Bisa Diubah
Frozenset tidak punya `add()` sama `remove()`.

```python
x = frozenset({1, 2})
try:
    x.add(3)
except AttributeError:
    print("Tidak bisa ditambah")
```

**Example 2.1**

```python
x = frozenset({1})
print(hasattr(x, "add"))
```

**Example 2.2**

```python
x = frozenset({1})
print(hasattr(x, "remove"))
```

**Example 2.3**

```python
x = frozenset({1})
y = x | {2}  # objek baru
print(x, y)
```

**Example 2.4**

```python
kunci = {frozenset({"a", "b"}): 10}
print(kunci[frozenset({"b", "a"})])
```

**Example 2.5**

```python
dalam = frozenset({1})
luar = {dalam, frozenset({2})}
print(len(luar))
```

### Example 3: Operasi Himpunan
Walaupun tidak bisa diubah, frozenset masih bisa digabung sama dibandingin.

```python
a = frozenset({1, 2, 3})
b = frozenset({3, 4})
print(a.union(b))
```

**Example 3.1**

```python
a = frozenset({1, 2})
print(a & {2, 3})
```

**Example 3.2**

```python
a = frozenset({1, 2})
print(a - {2})
```

**Example 3.3**

```python
a = frozenset({1, 2})
print(a ^ {2, 3})
```

**Example 3.4**

```python
a = frozenset({1, 2})
print(a.copy())
```

**Example 3.5**

```python
a = frozenset({"x"})
print(a.union(["y", "z"]))
```

### Example 4: Method Pengecekan
`issubset()`, `issuperset()`, dan `isdisjoint()` hasilnya `True` atau `False`.

```python
a = frozenset({1, 2})
b = frozenset({1, 2, 3})
print(a.issubset(b))
```

**Example 4.1**

```python
print(frozenset({1, 2, 3}).issuperset({1}))
```

**Example 4.2**

```python
print(frozenset({1}).isdisjoint({2}))
```

**Example 4.3**

```python
print(frozenset({1, 2}) <= {1, 2})
```

**Example 4.4**

```python
print(frozenset({1, 2}) < {1, 2})
```

**Example 4.5**

```python
print(frozenset({5, 6}) > {5})
```

## Security and Privacy
Frozenset bikin isinya tidak bisa diubah, tapi datanya tidak dienkripsi.

## Technical Summary
Karena tidak bisa diubah, frozenset bisa dipakai jadi key dictionary atau jadi isi set. Ngecek nilai di dalamnya rata-rata O(1).

## Spesifications
Frozenset itu tipe data bawaan Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python frozenset*. https://www.w3schools.com/python/python_frozenset.asp