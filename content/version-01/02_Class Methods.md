---
date: 2026-12-28T09:00:00+07:00
title: "Class Methods"
group: Python
sorts: 2
terms: "programming, Python, Class Methods"
owner: "Nadine Aryani Sastra"
description: "Materi menjelaskan method sebagai fungsi yang berada di dalam class dan menentukan tindakan yang dapat dilakukan objek. Cakupannya meliputi method biasa, parameter, akses dan perubahan properti, beberapa method dalam satu class, serta penghapusan method."
---

# Class Methods

## General

Materi menjelaskan method sebagai fungsi yang berada di dalam class dan menentukan tindakan yang dapat dilakukan objek. Cakupannya meliputi method biasa, parameter, akses dan perubahan properti, beberapa method dalam satu class, serta penghapusan method.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Method didefinisikan di dalam class menggunakan `def`.
- `self` merujuk pada objek yang sedang digunakan dan menjadi parameter pertama method objek biasa.
- Method dapat menerima parameter, mengembalikan nilai dengan `return`, membaca properti, dan mengubah properti.
- Satu class dapat memiliki beberapa method dengan tugas berbeda.
- Kata kunci `del` dapat digunakan untuk menghapus method dari class.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
class Person:
    def __init__(self, name):
        self.name = name

    def greet(self):
        print("Hello, my name is " + self.name)

p1 = Person("Emil")
p1.greet()
```

```text
Hello, my name is Emil
```

```python
class Calculator:
    def add(self, a, b):
        return a + b

    def multiply(self, a, b):
        return a * b

calc = Calculator()
print(calc.add(5, 3))
print(calc.multiply(4, 7))
```

```text
8
28
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def get_info(self):
        return f"{self.name} is {self.age} years old"

p1 = Person("Tabata", 28)
print(p1.get_info())
```

```text
Tabata is 28 years old
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def celebrate_birthday(self):
        self.age += 1
        print(f"Happy birthday! You are now {self.age}")

p1 = Person("Linus", 25)
p1.celebrate_birthday()
p1.celebrate_birthday()
```

```text
Happy birthday! You are now 26
Happy birthday! You are now 27
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name}({self.age})"

p1 = Person("John", 36)
print(p1)
```

```text
John(36)
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name}({self.age})"

p1 = Person("John", 36)
print(p1)
```

```python
class Playlist:
    def __init__(self, name):
        self.name = name
        self.songs = []

    def add_song(self, song):
        self.songs.append(song)
        print(f"Added: {song}")

    def remove_song(self, song):
        if song in self.songs:
            self.songs.remove(song)
            print(f"Removed: {song}")

    def show_songs(self):
        print(f"Playlist '{self.name}':")
        for song in self.songs:
            print(f"- {song}")

my_playlist = Playlist("Favorites")
my_playlist.add_song("Bohemian Rhapsody")
my_playlist.add_song("Stairway to Heaven")
my_playlist.show_songs()
```

```text
Added: Bohemian Rhapsody
Added: Stairway to Heaven
Playlist 'Favorites':
- Bohemian Rhapsody
- Stairway to Heaven
```

```python
class Person:
    def __init__(self, name):
        self.name = name

    def greet(self):
        print("Hello!")

p1 = Person("Emil")

del Person.greet

p1.greet()
```

```python
class Mahasiswa:
    def __init__(self, nama, jurusan):
        self.nama = nama
        self.jurusan = jurusan

    def perkenalan(self):
        print(f"Halo, nama saya {self.nama}")
        print(f"Saya dari jurusan {self.jurusan}")

m1 = Mahasiswa("Nadine", "Ilmu Perpustakaan")
m1.perkenalan()
```

```text
Halo, nama saya Nadine
Saya dari jurusan Ilmu Perpustakaan
```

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

