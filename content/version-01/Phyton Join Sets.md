---
date: 2026-12-24T09:00:00+07:00
title: menggabungkan set
group: python sets
sorts: 72
terms: programming
owner: tiara sasa sabilah
description: "membahas cara menggabungkan dan membandingkan set di python"
---
## General

### Join Sets
Ada beberapa cara buat ngolah dua set, bisa digabungin, diambil yang sama, atau diambil yang beda.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `union()` | Menggabungkan semua item |
| `update()` | Menambahkan item ke set pertama |
| `intersection()` | Mengambil item yang sama |
| `difference()` | Mengambil item yang hanya ada di set pertama |
| `symmetric_difference()` | Mengambil item yang tidak sama |

## Example
### Example 1: union()
Hasilnya set baru yang isinya semua nilai dari dua set.

```python
set1 = {"a", "b", "c"}
set2 = {1, 2, 3}
set3 = set1.union(set2)
print(set3)
```

**Example 1.1**

```python
a = {1, 2}
b = {2, 3}
print(a.union(b))
```

**Example 1.2**

```python
a = {"a", "b"}
b = {"c"}
print(a.union(b))
```

**Example 1.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
print(a.union(b))
```

**Example 1.4**

```python
a = {10}
b = {10}
print(a.union(b))
```

**Example 1.5**

```python
a = set()
b = {1, 4}
print(a.union(b))
```

### Example 2: Operator |
Mirip `union()`, tapi kiri sama kanannya harus set.

```python
set1 = {"a", "b", "c"}
set2 = {1, 2, 3}
set3 = set1 | set2
print(set3)
```

**Example 2.1**

```python
a = {1, 2}
b = {2, 3}
print(a | b)
```

**Example 2.2**

```python
a = {"a", "b"}
b = {"c"}
print(a | b)
```

**Example 2.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
print(a | b)
```

**Example 2.4**

```python
a = {10}
b = {10}
print(a | b)
```

**Example 2.5**

```python
a = set()
b = {1, 4}
print(a | b)
```

### Example 3: update()
Masukin isi set lain ke set pertama, jadi tidak bikin set baru.

```python
set1 = {"a", "b", "c"}
set2 = {1, 2, 3}
set1.update(set2)
print(set1)
```

**Example 3.1**

```python
a = {1, 2}
b = {2, 3}
a.update(b)
print(a)
```

**Example 3.2**

```python
a = {"a", "b"}
b = {"c"}
a.update(b)
print(a)
```

**Example 3.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
a.update(b)
print(a)
```

**Example 3.4**

```python
a = {10}
b = {10}
a.update(b)
print(a)
```

**Example 3.5**

```python
a = set()
b = {1, 4}
a.update(b)
print(a)
```

### Example 4: intersection() atau &
Ngambil nilai yang ada di dua-duanya.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
z = x.intersection(y)
print(z)
```

**Example 4.1**

```python
a = {1, 2}
b = {2, 3}
print(a & b)
```

**Example 4.2**

```python
a = {"a", "b"}
b = {"c"}
print(a & b)
```

**Example 4.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
print(a & b)
```

**Example 4.4**

```python
a = {10}
b = {10}
print(a & b)
```

**Example 4.5**

```python
a = set()
b = {1, 4}
print(a & b)
```

### Example 5: intersection_update()
Di set pertama cuma disisain nilai yang sama aja.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
x.intersection_update(y)
print(x)
```

**Example 5.1**

```python
a = {1, 2}
b = {2, 3}
a.intersection_update(b)
print(a)
```

**Example 5.2**

```python
a = {"a", "b"}
b = {"c"}
a.intersection_update(b)
print(a)
```

**Example 5.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
a.intersection_update(b)
print(a)
```

**Example 5.4**

```python
a = {10}
b = {10}
a.intersection_update(b)
print(a)
```

**Example 5.5**

```python
a = set()
b = {1, 4}
a.intersection_update(b)
print(a)
```

### Example 6: difference() atau -
Ngambil nilai yang cuma ada di set pertama.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
z = x.difference(y)
print(z)
```

**Example 6.1**

```python
a = {1, 2}
b = {2, 3}
print(a - b)
```

**Example 6.2**

```python
a = {"a", "b"}
b = {"c"}
print(a - b)
```

**Example 6.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
print(a - b)
```

**Example 6.4**

```python
a = {10}
b = {10}
print(a - b)
```

**Example 6.5**

```python
a = set()
b = {1, 4}
print(a - b)
```

### Example 7: difference_update()
Hapus nilai di set pertama yang ada juga di set kedua.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
x.difference_update(y)
print(x)
```

**Example 7.1**

```python
a = {1, 2}
b = {2, 3}
a.difference_update(b)
print(a)
```

**Example 7.2**

```python
a = {"a", "b"}
b = {"c"}
a.difference_update(b)
print(a)
```

**Example 7.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
a.difference_update(b)
print(a)
```

**Example 7.4**

```python
a = {10}
b = {10}
a.difference_update(b)
print(a)
```

**Example 7.5**

```python
a = set()
b = {1, 4}
a.difference_update(b)
print(a)
```

### Example 8: symmetric_difference() atau ^
Ngambil nilai yang tidak sama dari dua set.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
z = x.symmetric_difference(y)
print(z)
```

**Example 8.1**

```python
a = {1, 2}
b = {2, 3}
print(a ^ b)
```

**Example 8.2**

```python
a = {"a", "b"}
b = {"c"}
print(a ^ b)
```

**Example 8.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
print(a ^ b)
```

**Example 8.4**

```python
a = {10}
b = {10}
print(a ^ b)
```

**Example 8.5**

```python
a = set()
b = {1, 4}
print(a ^ b)
```

### Example 9: symmetric_difference_update()
Nilai yang tidak sama disimpan ke set pertama.

```python
x = {"apple", "banana", "cherry"}
y = {"google", "microsoft", "apple"}
x.symmetric_difference_update(y)
print(x)
```

**Example 9.1**

```python
a = {1, 2}
b = {2, 3}
a.symmetric_difference_update(b)
print(a)
```

**Example 9.2**

```python
a = {"a", "b"}
b = {"c"}
a.symmetric_difference_update(b)
print(a)
```

**Example 9.3**

```python
a = {5, 6, 7}
b = {6, 7, 8}
a.symmetric_difference_update(b)
print(a)
```

**Example 9.4**

```python
a = {10}
b = {10}
a.symmetric_difference_update(b)
print(a)
```

**Example 9.5**

```python
a = set()
b = {1, 4}
a.symmetric_difference_update(b)
print(a)
```

## Security and Privacy
Hati-hati jika gabungin data pribadi dari sumber yang beda-beda.

## Technical Summary
`union()` waktunya sekitar O(n + m), kalau `intersection()` rata-rata O(min(n, m)).

## Spesifications
Cara-cara ini sama kayak operasi himpunan di matematika.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Join sets*. https://www.w3schools.com/python/python_sets_join.asp