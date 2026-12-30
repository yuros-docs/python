---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods"
group: Python
sorts: 4
terms: "programming, Python, Magic Methods"
owner: "Nadine Aryani Sastra"
description: "Magic Methods adalah method khusus Python yang namanya diawali dan diakhiri dua garis bawah. Materi memperkenalkan istilah Dunder Methods dan menjelaskan bahwa Python memanggilnya secara otomatis pada operasi tertentu."
---

# Magic Methods

## General

Magic Methods adalah method khusus Python yang namanya diawali dan diakhiri dua garis bawah. Materi memperkenalkan istilah Dunder Methods dan menjelaskan bahwa Python memanggilnya secara otomatis pada operasi tertentu.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Contoh yang dibahas meliputi `__init__()` dan `__str__()`.
- Magic Methods dapat menentukan perilaku objek ketika dibuat, dicetak, dibandingkan, dijumlahkan, dihitung panjangnya, atau diurutkan.
- Materi juga mencantumkan `__repr__()`, `__eq__()`, `__add__()`, `__len__()`, `__lt__()`, `__contains__()`, dan `__call__()`.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return f"Person: {self.name}"

p1 = Person("Emil")
print(p1)
```

```text
Person: Emil
```

```python
class Person:
    def __init__(self, name):
        self.name = name

p1 = Person("Emil")
```

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return f"Person: {self.name}"

p1 = Person("Emil")
print(p1)
```

```text
Person: Emil
```

```python
class Person:
    def __init__(self, name):
        self.name = name

p1 = Person("Nadine")
```

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return self.name

p1 = Person("Nadine")
print(p1)
```

```text
Nadine
```

```python
class Person:
    def __repr__(self):
        return "Person()"

p1 = Person()
print(repr(p1))
```

```text
Person()
```

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __eq__(self, other):
        return self.age == other.age

p1 = Person(20)
p2 = Person(20)

print(p1 == p2)
```

```text
True
```

```python
class Number:
    def __init__(self, value):
        self.value = value

    def __add__(self, other):
        return self.value + other.value

n1 = Number(5)
n2 = Number(3)

print(n1 + n2)
```

```text
8
```

```python
class Playlist:
    def __init__(self, songs):
        self.songs = songs

    def __len__(self):
        return len(self.songs)

p1 = Playlist(["Lagu A", "Lagu B", "Lagu C"])

print(len(p1))
```

```text
3
```

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person(18)
p2 = Person(20)

print(p1 < p2)
```

```text
True
```

```python
class Playlist:
    def __init__(self, songs):
        self.songs = songs

    def __contains__(self, song):
        return song in self.songs

p1 = Playlist(["Lagu A", "Lagu B"])

print("Lagu A" in p1)
```

```text
True
```

```python
class Greeting:
    def __call__(self):
        print("Hello, welcome!")

greet = Greeting()
greet()
```

```text
Hello, welcome!
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: Magic Methods.
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Magic Methods |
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

