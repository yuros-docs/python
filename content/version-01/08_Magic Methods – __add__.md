---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __add__"
group: Python
sorts: 8
terms: "programming, Python, __add__()"
owner: "Nadine Aryani Sastra"
description: "Method `__add__()` mengatur perilaku operator penjumlahan (`+`) ketika digunakan pada objek dari class buatan sendiri."
---

# Magic Methods – __add__

## General

Method `__add__()` mengatur perilaku operator penjumlahan (`+`) ketika digunakan pada objek dari class buatan sendiri.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil ketika operator `+` digunakan pada objek.
- Method menerima objek pertama melalui `self` dan objek kedua melalui `other`.
- Nilai yang dijumlahkan ditentukan oleh implementasi method, misalnya properti numerik atau atribut lain.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
print(5 + 3)
```

```text
8
```

```python
angka1 = 10
angka2 = 20

print(angka1 + angka2)
```

```text
30
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __add__(self, other):
        return self.age + other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 + p2)
```

```python
def __add__(self, other):
    return self.age + other.age
```

```python
print(p1 + p2)
```

```python
return p1.age + p2.age
```

```text
22 + 19 = 41
```

```text
41
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 + p2)
```

```python
class Mahasiswa:
    def __init__(self, nama, nilai):
        self.nama = nama
        self.nilai = nilai

    def __add__(self, other):
        return self.nilai + other.nilai

m1 = Mahasiswa("Nadine", 85)
m2 = Mahasiswa("Alya", 90)

print(m1 + m2)
```

```text
175
```

```text
85 + 90 = 175
```
class Buah:
    def __init__(self, nama, jumlah):
        self.nama = nama
        self.jumlah = jumlah

    def __add__(self, other):
        return self.jumlah + other.jumlah

buah1 = Buah("Apel", 10)
buah2 = Buah("Jeruk", 15)

print(buah1 + buah2)
25

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __add__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __add__() |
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


