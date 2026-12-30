---
date: 2026-12-24T09:00:00+0700
title: Python Magic Methods (__init__ dan __repr__)
group: python
sorts: 13
terms: programing
owner: Nadine Aryani Sastra_1251170121_3b
description: Penjelasan magic methods di Python dengan contoh class Point
---

# Python Magic Methods

## General

**Magic methods** (disebut juga *special methods* atau *dunder methods*) adalah method yang namanya diawali dan diakhiri dua garis bawah, misalnya `__init__`. Method ini umumnya tidak dipanggil langsung. Python memanggilnya secara otomatis saat operasi tertentu terjadi.

| Kode yang ditulis | Method yang dijalankan Python |
|---|---|
| `p1 = Point(2, 3)` | `__new__`, lalu `__init__` |
| `repr(p1)` | `__repr__` |
| `print(p1)` | `__str__`, yang secara bawaan memakai `__repr__` |

## Attribute

| Nama | Jenis | Keterangan |
|---|---|---|
| `Point` | Class | Cetakan untuk membuat objek titik |
| `self` | Parameter | Merujuk ke objek itu sendiri |
| `x` | Instance attribute | Koordinat horizontal |
| `y` | Instance attribute | Koordinat vertikal |
| `__init__(self, x, y)` | Magic method | Mengisi nilai awal objek |
| `__repr__(self)` | Magic method | Mengembalikan representasi objek berupa string |
| `p1` | Object | Instance dari `Point` dengan `x=2` dan `y=3` |

## Example

Solusi lengkap untuk tantangan "Magic Methods":

```python
# Create the Point class
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point({self.x}, {self.y})"


# Create an object
p1 = Point(2, 3)

# Print it
print(p1)  # Point(2, 3)
```

> Di dalam `__repr__`, gunakan `self.x` dan `self.y`. Menulis `{x}` saja akan menimbulkan `NameError` jika tidak ada variabel `x` di luar class.

### Code Snippet 1: Membuat class

```python
class Point:
    pass
```

### Code Snippet 2: Method `__init__`

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y


p1 = Point(2, 3)
print(p1.x, p1.y)  # 2 3
```

### Code Snippet 3: Method `__repr__`

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point({self.x}, {self.y})"


print([Point(2, 3), Point(4, 5)])  # [Point(2, 3), Point(4, 5)]
```

### Code Snippet 4: Perbedaan `__str__` dan `__repr__`

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point({self.x}, {self.y})"

    def __str__(self):
        return f"({self.x}, {self.y})"


p1 = Point(2, 3)
print(p1)        # (2, 3)
print(repr(p1))  # Point(2, 3)
```

### Code Snippet 5: Method `__eq__` dan `__add__`

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point({self.x}, {self.y})"

    def __eq__(self, other):
        if not isinstance(other, Point):
            return NotImplemented
        return self.x == other.x and self.y == other.y

    def __add__(self, other):
        if not isinstance(other, Point):
            return NotImplemented
        return Point(self.x + other.x, self.y + other.y)


print(Point(2, 3) == Point(2, 3))  # True
print(Point(2, 3) + Point(1, 1))   # Point(3, 4)
```

## Security and Privacy

- Jangan menampilkan data sensitif (password, token, data pribadi) di `__repr__` atau `__str__`, karena hasilnya sering masuk ke log dan pesan error.
- Jangan menjalankan `eval()` pada string dari sumber yang tidak tepercaya, termasuk untuk membangun ulang objek dari hasil `repr()`.
- Atribut pada class biasa dapat diubah dari luar. Validasi input jika nilainya berasal dari pengguna.

## Technical Summary

1. `Point(2, 3)` membuat objek baru, lalu `__init__` menyimpan nilai `x` dan `y`.
2. `print(p1)` memanggil `str(p1)`.
3. Karena `__str__` tidak didefinisikan, Python memakai `__repr__`.
4. `__init__` harus mengembalikan `None`, sedangkan `__repr__` harus mengembalikan string.

## Specifications

| Item | Spesifikasi |
|---|---|
| Bahasa | Python 3 |
| Paradigma yang dipakai | Object-Oriented Programming |
| Versi minimum untuk contoh | Python 3.6 (karena f-string) |
| Dependensi eksternal | Tidak ada |

## Compatibility

| Teknologi | Kompatibel | Keterangan |
|---|---|---|
| Python 3.6 ke atas | Ya | Semua contoh dapat dijalankan |
| Python 3.0 sampai 3.5 | Tidak | f-string belum didukung; gunakan `str.format()` |
| Python 2.7 | Tidak | f-string tidak didukung |
| VS Code | Ya | Perlu Python terpasang; ekstensi Python disarankan |
| Jupyter Notebook | Ya | Dengan kernel Python 3.6 ke atas |

## Reference

- Python Software Foundation. (n.d.). *3. Data model*. Python documentation. Retrieved December 28, 2026, from https://docs.python.org/3/reference/datamodel.html
- Pozo Ramos, L. (n.d.). *Python's special methods*. Real Python. Retrieved December 28, 2026, from https://realpython.com/lessons/pythons-special-methods-pfb/
