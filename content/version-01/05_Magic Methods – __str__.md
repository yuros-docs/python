---
date: 2026-12-28 09:00:00+07:00
title: "Magic Methods – __str__"
group: Python
sorts: 5
terms: "programming, Python, __str__()"
owner: "Nadine Aryani Sastra"
description: "Method `__str__()` mengatur teks yang ditampilkan ketika objek dicetak menggunakan `print()` atau dikonversi dengan `str()`. Tujuannya menghasilkan tampilan objek yang mudah dibaca manusia."
---

# Magic Methods – __str__

## General

Method `__str__()` mengatur teks yang ditampilkan ketika objek dicetak menggunakan `print()` atau dikonversi dengan `str()`. Tujuannya menghasilkan tampilan objek yang mudah dibaca manusia.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil secara otomatis ketika objek dicetak dengan `print()` jika tersedia.
- Nilai yang dikembalikan harus bertipe string; jika bukan string, Python menghasilkan `TypeError`.
- Jika `__str__()` tidak tersedia, Python dapat menggunakan `__repr__()` sebagai fallback.


## Example

### Code Snippet 1: Contoh class `Person` tanpa method `__str__()`

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age


p1 = Person("Emil", 36)

print(p1)
```

**Output:**

```text
<__main__.Person object at 0x...>
```

### Code Snippet 2: Contoh penggunaan method `__str__()`

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name}({self.age})"


p1 = Person("Tobias", 25)

print(p1)
```

**Output:**

```text
Tobias(25)
```

### Code Snippet 3: Contoh kesalahan return pada method `__str__()`

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return self.age


p1 = Person(36)

print(p1)
```

**Output:**

```text
TypeError: __str__ returned non-string (type int)
```

### Code Snippet 4: Contoh memperbaiki return menggunakan `str()`

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return str(self.age)


p1 = Person(36)

print(p1)
```

**Output:**

```text
36
```

### Code Snippet 5: Contoh penggunaan f-string pada method `__str__()`

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.age}"


p1 = Person("Emil", 36)

print(p1)
```

**Output:**

```text
36
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __str__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __str__() |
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

File materi yang diberikan pengguna: `pyhton.md` (materi pembelajaran dan terjemahan yang menjadi dasar dokumentasi ini).

---


