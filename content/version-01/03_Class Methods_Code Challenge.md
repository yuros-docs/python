---
date: 2026-12-28T09:00:00+07:00
title: "Class Methods – Code Challenge"
group: Python
sorts: 3
terms: "programming, Python, Class Methods"
owner: "Nadine Aryani Sastra"
description: "Tantangan meminta pembuatan class `Rectangle` yang menyimpan lebar dan tinggi, memiliki method `area()` untuk menghitung luas, lalu menampilkan luas objek."
---

# Class Methods – Code Challenge

## General

Tantangan meminta pembuatan class `Rectangle` yang menyimpan lebar dan tinggi, memiliki method `area()` untuk menghitung luas, lalu menampilkan luas objek.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- `__init__()` menerima `width` dan `height` lalu menyimpannya sebagai properti.
- `area()` merupakan method yang mengembalikan hasil perkalian lebar dan tinggi.
- Objek `r1` dibuat dengan nilai lebar 5 dan tinggi 3.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
# Membuat class Rectangle
class Rectangle:

    # Membuat method untuk menyimpan lebar dan tinggi
    def __init__(self, width, height):
        self.width = width
        self.height = height

    # Membuat method untuk menghitung luas
    def area(self):
        return self.width * self.height


# Membuat objek r1 dengan lebar 5 dan tinggi 3
r1 = Rectangle(5, 3)

# Menampilkan hasil luas persegi panjang
print(r1.area())
```

```python
class Rectangle:
```

```python
def __init__(self, width, height):
    self.width = width
    self.height = height
```

```python
def area(self):
    return self.width * self.height
```

```python
r1 = Rectangle(5, 3)
```

```python
print(r1.area())
```

```text
15
```
# 2 Membuat class Persegi
class Persegi:

     Menyimpan panjang sisi
    def __init__(self, sisi):
        self.sisi = sisi

     Menghitung luas persegi
    def area(self):
        return self.sisi * self.sisi


# Membuat objek persegi
p1 = Persegi(5)

 Menampilkan hasil luas
print(p1.area())

ouput 25

# 3 Membuat class Segitiga
class Segitiga:

Menyimpan alas dan tinggi
    def __init__(self, alas, tinggi):
        self.alas = alas
        self.tinggi = tinggi

Menghitung luas segitiga
    def area(self):
        return 0.5 * self.alas * self.tinggi
output 
30.0

# 4 Membuat class Lingkaran
class Lingkaran:

     Menyimpan jari-jari
    def __init__(self, radius):
        self.radius = radius

     Menghitung luas lingkaran
    def area(self):
        return 3.14 * self.radius * self.radius


 Membuat objek lingkaran
l1 = Lingkaran(7)

 Menampilkan hasil luas
print(l1.area())


 Membuat objek segitiga
s1 = Segitiga(10, 6)

 Menampilkan hasil luas
print(s1.area())

output
153.86

# 5 Membuat class Kubus
class Kubus:

    # Menyimpan panjang sisi
    def __init__(self, sisi):
        self.sisi = sisi

    # Menghitung volume kubus
    def volume(self):
        return self.sisi ** 3


 Membuat objek kubus
k1 = Kubus(4)

 Menampilkan hasil volume
print(k1.volume())

output
64

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: Class Methods.
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Class Methods |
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

