---
date: 2026-12-24T09:00:00+0700
title: Python Inheritance
group: python
sorts: 14
terms: programing
owner: Nadine Aryani Sastra_1251170121_3b
description: Penjelasan inheritance di Python dengan contoh class Person dan Student
---

# Python Inheritance

## General

**Inheritance** (pewarisan) memungkinkan sebuah class mewarisi method dan property dari class lain.

- **Parent class** (*base class*) adalah class yang diwarisi, contohnya `Person`.
- **Child class** (*derived class*) adalah class yang mewarisi, contohnya `Student`.

Untuk membuat child class, tulis nama parent class di dalam tanda kurung: `class Student(Person):`.

## Attribute

| Nama | Jenis | Keterangan |
|---|---|---|
| `Person` | Parent class | Menyimpan data nama |
| `Student` | Child class | Turunan dari `Person` |
| `firstname` | Instance attribute | Nama depan |
| `lastname` | Instance attribute | Nama belakang |
| `graduationyear` | Instance attribute | Tahun kelulusan (hanya di `Student`) |
| `printname()` | Method | Mencetak nama lengkap, diwarisi oleh `Student` |
| `welcome()` | Method | Mencetak ucapan selamat datang |
| `super()` | Built-in | Memanggil method milik parent class |
| `pass` | Keyword | Mengisi blok yang masih kosong agar tidak error |

## Example

```python
class Person:
    def __init__(self, fname, lname):
        self.firstname = fname
        self.lastname = lname

    def printname(self):
        print(self.firstname, self.lastname)


class Student(Person):
    def __init__(self, fname, lname, year):
        super().__init__(fname, lname)
        self.graduationyear = year

    def welcome(self):
        print("Welcome", self.firstname, self.lastname,
              "to the class of", self.graduationyear)


x = Student("Mike", "Olsen", 2019)
x.printname()  # Mike Olsen
x.welcome()    # Welcome Mike Olsen to the class of 2019
```

> Snippet 2 sampai 5 memakai class `Person` dari Snippet 1.

### Code Snippet 1: Membuat parent class

```python
class Person:
    def __init__(self, fname, lname):
        self.firstname = fname
        self.lastname = lname

    def printname(self):
        print(self.firstname, self.lastname)


x = Person("John", "Doe")
x.printname()  # John Doe
```

### Code Snippet 2: Membuat child class

```python
class Student(Person):
    pass


x = Student("Mike", "Olsen")
x.printname()  # Mike Olsen
```

### Code Snippet 3: `__init__` dengan nama parent class

Jika child class memiliki `__init__` sendiri, `__init__` milik parent tertimpa (*override*). Karena itu, panggil `__init__` parent secara eksplisit.

```python
class Student(Person):
    def __init__(self, fname, lname):
        Person.__init__(self, fname, lname)
```

### Code Snippet 4: Menggunakan `super()`

`super()` tidak memerlukan nama parent class maupun argumen `self`.

```python
class Student(Person):
    def __init__(self, fname, lname):
        super().__init__(fname, lname)
```

### Code Snippet 5: Method overriding

Method di child class dengan nama yang sama akan menggantikan method milik parent.

```python
class Student(Person):
    def printname(self):
        print("Student:", self.firstname, self.lastname)


x = Student("Mike", "Olsen")
x.printname()  # Student: Mike Olsen
```

### Latihan

**Keyword apa yang dipakai di dalam class kosong agar tidak error?**

Jawaban: `pass`

## Security and Privacy

- Child class mewarisi method parent, termasuk yang mengakses data sensitif. Periksa apa saja yang ikut terwarisi.
- Nama berawalan garis bawah (`_nama`) hanya konvensi, bukan perlindungan akses.
- Nama orang adalah data pribadi. Gunakan data contoh, bukan data asli, di dokumentasi dan pengujian.

## Technical Summary

1. Python mencari method di child class lebih dulu, lalu di parent class.
2. Jika child class tidak punya `__init__`, `__init__` parent yang dijalankan.
3. Urutan pencarian pada banyak class disebut **MRO** (*Method Resolution Order*).
4. `super()` memanggil method berikutnya dalam urutan MRO.

## Specifications

| Item | Spesifikasi |
|---|---|
| Bahasa | Python 3 |
| Paradigma | Object-Oriented Programming |
| Jenis inheritance pada contoh | Single inheritance |
| Dukungan multiple inheritance | Ada |
| Dependensi eksternal | Tidak ada |

## Compatibility

| Teknologi | Kompatibel | Keterangan |
|---|---|---|
| Python 3.x | Ya | Semua contoh dapat dijalankan |
| Python 2.7 | Sebagian | `super()` tanpa argumen tidak didukung |
| VS Code | Ya | Perlu Python terpasang; ekstensi Python disarankan |
| Jupyter Notebook | Ya | Gunakan kernel Python 3 |

## Reference

- Python Software Foundation. (n.d.). *9. Classes*. Python documentation. Retrieved December 28, 2026, from https://docs.python.org/3/tutorial/classes.html
- W3Schools. (n.d.). *Python inheritance*. Retrieved December 28, 2026, from https://www.w3schools.com/python/python_inheritance.asp
