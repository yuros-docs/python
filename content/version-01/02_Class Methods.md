---
date: 2026-12-28 09:00:00 +0700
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

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Class Methods |
| Struktur utama | Class dan method |
| Notasi kode | Sintaks Python |
| Materi acuan | Materi yang disediakan dalam file `pyhton.md` |

## Compatibility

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

## Materi Sumber

# MATERI (2) PYTHON CLASS METHODS
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang **Class Methods** dalam bahasa pemrograman Python. Penjelasan dibuat menggunakan bahasa Indonesia sederhana agar mudah dipahami oleh pemula.

---

# 1. Class Methods (Metode dalam Class)

## A. Terjemahan

Method adalah fungsi yang dimiliki oleh sebuah class. Method digunakan untuk menentukan perilaku objek yang dibuat dari class tersebut.

## B. Penjelasan

Dalam Python:
- **Class** adalah cetakan atau rancangan untuk membuat objek.
- **Object** adalah hasil yang dibuat dari sebuah class.
- **Method** adalah fungsi yang berada di dalam class dan digunakan untuk menjalankan suatu tindakan.

Contohnya, kita membuat class `Person` untuk menggambarkan seseorang. Orang tersebut dapat memiliki tindakan seperti menyapa.

## C. Contoh Kode

```python
class Person:
    def __init__(self, name):
        self.name = name

    def greet(self):
        print("Hello, my name is " + self.name)

p1 = Person("Emil")
p1.greet()
```

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name):` | Method khusus yang dijalankan saat objek dibuat. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `def greet(self):` | Membuat method untuk menyapa. |
| `print()` | Menampilkan teks ke layar. |
| `p1 = Person("Emil")` | Membuat objek dengan nama Emil. |
| `p1.greet()` | Memanggil method greet(). |

## E. Output

```text
Hello, my name is Emil
```

## F. Pengertian Self

`self` merupakan penunjuk kepada objek yang sedang digunakan. Dengan adanya self, Python dapat mengetahui data milik objek tersebut.

**Catatan:** Setiap method objek biasa harus menggunakan `self` sebagai parameter pertama.

---

# 2. Methods with Parameters (Method dengan Parameter)

## A. Terjemahan

Method dapat menerima parameter, sama seperti fungsi biasa.

## B. Penjelasan

Parameter adalah nilai masukan yang diberikan kepada method agar method dapat menjalankan tugas tertentu.

Contohnya, kalkulator membutuhkan dua angka untuk melakukan penjumlahan atau perkalian.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Calculator:` | Membuat class bernama Calculator. |
| `def add(self, a, b):` | Membuat method untuk menjumlahkan dua angka. |
| `return a + b` | Mengembalikan hasil penjumlahan. |
| `def multiply(self, a, b):` | Membuat method untuk mengalikan dua angka. |
| `return a * b` | Mengembalikan hasil perkalian. |
| `calc = Calculator()` | Membuat objek kalkulator. |
| `calc.add(5, 3)` | Menjumlahkan angka 5 dan 3. |
| `calc.multiply(4, 7)` | Mengalikan angka 4 dan 7. |

## E. Output

```text
8
28
```

## F. Kesimpulan

Method dapat menerima parameter untuk mengolah data. Perintah `return` digunakan untuk mengembalikan hasil perhitungan.

---

# 3. Methods Accessing Properties (Method untuk Mengakses Properti)

## A. Terjemahan

Method dapat mengakses dan membaca properti atau data yang dimiliki objek menggunakan `self`.

## B. Penjelasan

Method tidak hanya menjalankan perintah, tetapi juga dapat mengambil data yang sudah disimpan dalam sebuah objek.

Contohnya, kita memiliki data seseorang berupa nama dan umur. Method dapat digunakan untuk menampilkan kedua data tersebut.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `name` | Parameter untuk menerima nama. |
| `age` | Parameter untuk menerima umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `def get_info(self):` | Membuat method untuk mengambil informasi. |
| `return` | Mengembalikan informasi berupa teks. |
| `p1 = Person("Tabata", 28)` | Membuat objek dengan nama Tabata dan umur 28. |
| `p1.get_info()` | Memanggil method untuk menampilkan informasi. |

## E. Output

```text
Tabata is 28 years old
```

Artinya: Tabata berusia 28 tahun.

## F. Kesimpulan

Method dapat digunakan untuk membaca atau mengakses properti yang tersimpan di dalam objek, seperti nama dan umur.

---

# 4. Methods Modifying Properties (Method untuk Mengubah Properti)

## A. Terjemahan

Method dapat mengubah properti atau data yang dimiliki sebuah objek.

## B. Penjelasan

Selain membaca data, method juga dapat digunakan untuk mengubah data dalam objek.

Contohnya, umur seseorang akan bertambah satu tahun setiap kali merayakan ulang tahun.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `def __init__(self, name, age):` | Membuat method untuk menyimpan nama dan umur. |
| `self.age = age` | Menyimpan umur seseorang. |
| `def celebrate_birthday(self):` | Membuat method untuk merayakan ulang tahun. |
| `self.age += 1` | Menambahkan umur sebanyak satu tahun. |
| `print()` | Menampilkan ucapan dan umur terbaru. |
| `p1.celebrate_birthday()` | Memanggil method ulang tahun. |

## E. Output

```text
Happy birthday! You are now 26
Happy birthday! You are now 27
```

## F. Kesimpulan

Method dapat mengubah nilai properti yang dimiliki objek. Pada contoh tersebut, umur bertambah satu tahun setiap kali method dipanggil.

---

# 5. The __str__() Method

## A. Terjemahan

Method `__str__()` merupakan method khusus yang mengatur teks yang ditampilkan ketika sebuah objek dicetak menggunakan perintah `print()`.

## B. Penjelasan

Method `__str__()` digunakan agar tampilan objek menjadi lebih mudah dibaca.

Tanpa method ini, ketika objek langsung dicetak, Python biasanya menampilkan representasi bawaan objek, bukan nama dan umur yang kita inginkan.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `def __init__(self, name, age):` | Membuat method untuk menyimpan nama dan umur. |
| `self.name = name` | Menyimpan nama. |
| `self.age = age` | Menyimpan umur. |
| `def __str__(self):` | Membuat method khusus untuk mengatur tampilan objek. |
| `return f"{self.name}({self.age})"` | Mengembalikan teks berupa nama dan umur. |
| `print(p1)` | Menampilkan objek menggunakan format dari __str__(). |

## E. Output

```text
John(36)
```

## F. Kesimpulan

Method `__str__()` digunakan untuk menentukan bagaimana sebuah objek ditampilkan ketika menggunakan `print()`.

## G. Jawaban Latihan W3Schools

Soal meminta melengkapi kode agar menghasilkan output `John(36)`.

Jawaban:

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

---

# 6. Multiple Methods (Beberapa Method dalam Satu Class)

## A. Terjemahan

Sebuah class dapat memiliki beberapa method yang bekerja bersama.

## B. Penjelasan

Dalam satu class, kita dapat membuat banyak method dengan fungsi yang berbeda-beda.

Contohnya adalah class `Playlist` yang digunakan untuk mengelola daftar lagu. Class tersebut dapat memiliki method untuk menambahkan lagu, menghapus lagu, dan menampilkan daftar lagu.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Playlist:` | Membuat class Playlist. |
| `def __init__(self, name):` | Membuat method untuk menyimpan nama playlist. |
| `self.name = name` | Menyimpan nama playlist. |
| `self.songs = []` | Membuat daftar lagu kosong. |
| `def add_song(self, song):` | Membuat method untuk menambahkan lagu. |
| `self.songs.append(song)` | Menambahkan lagu ke dalam daftar. |
| `def remove_song(self, song):` | Membuat method untuk menghapus lagu. |
| `if song in self.songs:` | Memeriksa apakah lagu terdapat dalam daftar. |
| `self.songs.remove(song)` | Menghapus lagu dari daftar. |
| `def show_songs(self):` | Membuat method untuk menampilkan lagu. |
| `for song in self.songs:` | Mengulang setiap lagu dalam daftar. |

## E. Output

```text
Added: Bohemian Rhapsody
Added: Stairway to Heaven
Playlist 'Favorites':
- Bohemian Rhapsody
- Stairway to Heaven
```

## F. Kesimpulan

Satu class dapat memiliki beberapa method yang saling bekerja sama untuk menjalankan tugas tertentu.

---

# 7. Delete Methods (Menghapus Method)

## A. Terjemahan

Kita dapat menghapus method dari sebuah class menggunakan kata kunci `del`.

## B. Penjelasan

`del` merupakan perintah dalam Python yang digunakan untuk menghapus suatu nama atau atribut.

Pada materi ini, `del` digunakan untuk menghapus method dari sebuah class.

## C. Contoh Kode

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

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `def __init__(self, name):` | Membuat method untuk menyimpan nama. |
| `def greet(self):` | Membuat method untuk menyapa. |
| `print("Hello!")` | Menampilkan kata Hello. |
| `p1 = Person("Emil")` | Membuat objek bernama Emil. |
| `del Person.greet` | Menghapus method greet dari class Person. |
| `p1.greet()` | Mencoba memanggil method yang sudah dihapus. |

## E. Hasil

Kode tersebut akan menghasilkan error ketika menjalankan `p1.greet()` karena method `greet` sudah dihapus dari class.

## F. Kesimpulan

Perintah `del` dapat digunakan untuk menghapus method dari sebuah class. Jika method sudah dihapus, method tersebut tidak dapat dipanggil lagi melalui objek seperti sebelumnya.

---

# 8. Ringkasan Istilah Penting Python

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| Class | Cetakan atau rancangan untuk membuat objek. |
| Object | Objek yang dibuat dari class. |
| Method | Fungsi yang berada di dalam class. |
| Self | Penunjuk kepada objek yang sedang digunakan. |
| Parameter | Tempat untuk menerima nilai masukan. |
| Argument | Nilai yang diberikan ketika method dipanggil. |
| Property | Data atau atribut yang dimiliki objek. |
| `__init__()` | Method khusus yang dijalankan saat objek dibuat. |
| `__str__()` | Method khusus untuk mengatur tampilan teks objek. |
| Return | Mengembalikan hasil dari method. |
| Print | Menampilkan sesuatu ke layar. |
| Del | Menghapus nama atau atribut yang dituju. |
| Append | Menambahkan item ke dalam list. |
| Remove | Menghapus item dari list. |
| For | Melakukan perulangan. |
| If | Memeriksa suatu kondisi. |

---
# 9. Contoh Latihan: Membuat Class Mahasiswa

Agar lebih memahami materi, cobalah membuat class sederhana dengan nama `Mahasiswa`.

Buatlah:
- Properti `nama`.
- Properti `jurusan`.
- Method `perkenalan()` untuk menampilkan nama dan jurusan mahasiswa.

## Contoh Kode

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

## Output

```text
Halo, nama saya Nadine
Saya dari jurusan Ilmu Perpustakaan
```

Dengan mencoba membuat program sendiri, kita akan lebih mudah memahami bagaimana class, object, property, dan method saling berhubungan.
