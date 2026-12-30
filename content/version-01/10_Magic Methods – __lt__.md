---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __lt__"
group: Python
sorts: 10
terms: "programming, Python, __lt__()"
owner: "Nadine Aryani Sastra"
description: "Method `__lt__()` (Less Than) mengatur perbandingan dua objek menggunakan operator kurang dari (`<`). Materi juga menunjukkan penggunaannya untuk mengurutkan objek dengan `sorted()`."
---

# Magic Methods – __lt__

## General

Method `__lt__()` (Less Than) mengatur perbandingan dua objek menggunakan operator kurang dari (`<`). Materi juga menunjukkan penggunaannya untuk mengurutkan objek dengan `sorted()`.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil ketika operator `<` digunakan pada objek.
- `self` mewakili objek pertama dan `other` mewakili objek pembanding.
- Dapat menentukan urutan objek, misalnya berdasarkan umur.
- Tanpa aturan perbandingan yang sesuai, pengurutan objek dapat menghasilkan `TypeError`.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
print(5 < 10)
```

```text
True
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
print(p1 < p2)
```

```python
22 < 19
```

```text
False
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

```text
TypeError
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])

print(x[0].age)
```

```text
18
```

```python
print(x[0].age)
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])
```

```text
TypeError
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
print(5 < 10)
```

```text
True
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __lt__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __lt__() |
| Struktur utama | Class dan method |
| Notasi kode | Sintaks Python |
| Materi acuan | Materi yang disediakan dalam file `pyhton.md` |

## Compability

Materi sumber tidak memberikan daftar versi Python, sistem operasi, atau teknologi lain yang diuji kompatibilitasnya. Informasi tersebut tidak dapat dipastikan hanya dari materi yang diberikan.

| Teknologi/lingkungan | Informasi kompatibilitas dalam sumber |
|---|---|
| Versi Python | Tidak disebutkan |
| Windows | Tidak dibahas |
| macOS | Tidak dibahas |
| Linux | Tidak dibahas |
| Editor/IDE | Tidak dibahas |

## Reference

W3Schools. (n.d.). *Python tutorial*. https://www.w3schools.com/python/


