---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __eq__"
group: Python
sorts: 7
terms: "programming, Python, __eq__()"
owner: "Nadine Aryani Sastra"
description: "Method `__eq__()` mengatur bagaimana dua objek dibandingkan menggunakan operator sama dengan (`==`). Materi membandingkan perilaku objek tanpa dan dengan method tersebut."
---

# Magic Methods – __eq__

## General

Method `__eq__()` mengatur bagaimana dua objek dibandingkan menggunakan operator sama dengan (`==`). Materi membandingkan perilaku objek tanpa dan dengan method tersebut.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil saat objek dibandingkan dengan operator `==`.
- Method menerima objek saat ini melalui `self` dan objek pembanding melalui parameter `other`.
- Method umumnya mengembalikan nilai boolean berdasarkan atribut yang dibandingkan.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Linus", 30)
p2 = Person("Linus", 30)

print(p1 == p2)
```

```text
False
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __eq__(self, other):
        return self.name == other.name and self.age == other.age

p1 = Person("Linus", 30)
p2 = Person("Linus", 30)

print(p1 == p2)
```

```text
True
```

```python
def __eq__(self, other):
    return self.name == other.name
```

```python
print(p1 == p2)
```

```python
class Mahasiswa:
    def __init__(self, nama, jurusan):
        self.nama = nama
        self.jurusan = jurusan

    def __eq__(self, other):
        return self.nama == other.nama and self.jurusan == other.jurusan

m1 = Mahasiswa("Nadine", "Ilmu Perpustakaan")
m2 = Mahasiswa("Nadine", "Ilmu Perpustakaan")

print(m1 == m2)
```

```text
True
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __eq__(self, other):
        return self.name == other.name and self.age == other.age

p1 = Person("Linus", 30)
p2 = Person("Emil", 25)

print(p1 == p2)
```

```text
False
```
class Barang:
    def __init__(self, nama, harga):
        self.nama = nama
        self.harga = harga

    def __eq__(self, other):
        return self.nama == other.nama and self.harga == other.harga

b1 = Barang("Laptop", 5000000)
b2 = Barang("Laptop", 5000000)

print(b1 == b2)

True

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __eq__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __eq__() |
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

