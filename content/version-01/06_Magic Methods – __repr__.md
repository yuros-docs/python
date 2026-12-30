---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __repr__"
group: Python
sorts: 6
terms: "programming, Python, __repr__()"
owner: "Nadine Aryani Sastra"
description: "Method `__repr__()` mengatur representasi teknis suatu objek yang terutama ditujukan bagi programmer atau pengembang."
---

# Magic Methods – __repr__

## General

Method `__repr__()` mengatur representasi teknis suatu objek yang terutama ditujukan bagi programmer atau pengembang.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- `repr(obj)` menggunakan `__repr__()`.
- Jika class tidak memiliki `__str__()`, `print(obj)` dapat menggunakan `__repr__()` sebagai fallback.
- Jika kedua method tersedia, `print(obj)` menggunakan `__str__()`, sedangkan `repr(obj)` menggunakan `__repr__()`.

## Example

Contoh kode yang terdapat pada materi sumber:

# contoh 1

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __repr__(self):
        return f"Person('{self.name}', {self.age})"

p1 = Person("Tobias", 25)
print(p1)
```

```text
Person('Tobias', 25)
```
# contoh 2

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name} ({self.age})"

    def __repr__(self):
        return f"Person(name={self.name!r}, age={self.age})"

p1 = Person("Emil", 36)

print(p1)
print(repr(p1))
```

```text
Emil (36)
Person(name='Emil', age=36)
```

```text
Emil (36)
```

```text
Person(name='Emil', age=36)
```
# contoh 3

```python
class Mahasiswa:
    def __init__(self, nama, umur):
        self.nama = nama
        self.umur = umur

    def __str__(self):
        return f"Nama saya {self.nama}, umur {self.umur} tahun"

    def __repr__(self):
        return f"Mahasiswa(nama={self.nama!r}, umur={self.umur})"

m1 = Mahasiswa("Nadine", 20)

print(m1)
print(repr(m1))
```

```text
Nama saya Nadine, umur 20 tahun
Mahasiswa(nama='Nadine', umur=20)
```
# contoh 4

class Buku:
    def __init__(self, judul, penulis):
        self.judul = judul
        self.penulis = penulis

    def __str__(self):
        return f"Buku {self.judul} ditulis oleh {self.penulis}"

    def __repr__(self):
        return f"Buku('{self.judul}', '{self.penulis}')"

b1 = Buku("Laskar Pelangi", "Andrea Hirata")

print(b1)
print(repr(b1))

output 
Buku Laskar Pelangi ditulis oleh Andrea Hirata
Buku('Laskar Pelangi', 'Andrea Hirata')

# contoh 5

class Produk:
    def __init__(self, nama, harga):
        self.nama = nama
        self.harga = harga

    def __str__(self):
        return f"{self.nama} memiliki harga Rp{self.harga}"

    def __repr__(self):
        return f"Produk('{self.nama}', {self.harga})"

p1 = Produk("Laptop", 5000000)

print(p1)
print(repr(p1))

output

Laptop memiliki harga Rp5000000
Produk('Laptop', 5000000)


## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __repr__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __repr__() |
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

