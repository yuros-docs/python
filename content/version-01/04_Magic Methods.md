---
date: 2026-12-28 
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

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Magic Methods |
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

# MATERI (4) PYTHON MAGIC METHODS
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang **Magic Methods** dalam bahasa pemrograman Python. Magic Methods merupakan metode khusus yang digunakan untuk mengatur perilaku objek secara otomatis dalam kondisi tertentu.

---

# 1. What are Magic Methods? (Apa Itu Magic Methods?)

## A. Terjemahan

Magic Methods adalah method khusus yang namanya diawali dan diakhiri dengan dua tanda garis bawah (double underscore).

Contohnya:
- `__init__()`
- `__str__()`

Karena menggunakan dua tanda garis bawah, method ini juga disebut **Dunder Methods**, yang merupakan singkatan dari Double Underscore Methods.

Magic Methods tidak dapat dipanggil secara langsung seperti method biasa. Python akan menjalankannya secara otomatis dalam kondisi tertentu, misalnya ketika sebuah objek dibuat, dicetak, atau dibandingkan dengan objek lain.

## B. Penjelasan

Magic Methods adalah fungsi khusus dalam Python yang membantu menentukan bagaimana sebuah objek bekerja.

Contohnya:
- Ketika membuat objek baru, Python menjalankan `__init__()`.
- Ketika menggunakan `print()` pada objek, Python dapat menjalankan `__str__()`.
- Ketika membandingkan dua objek menggunakan `==`, Python dapat menjalankan `__eq__()`.

Jadi, Magic Methods membuat objek dapat bekerja secara otomatis sesuai dengan perintah yang diberikan.

---

# 2. Contoh Magic Methods

## A. Contoh Kode

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return f"Person: {self.name}"

p1 = Person("Emil")
print(p1)
```

## B. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name):` | Magic Method yang dijalankan saat objek dibuat. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `def __str__(self):` | Magic Method untuk mengatur tampilan objek dalam bentuk teks. |
| `return f"Person: {self.name}"` | Mengembalikan teks berisi nama objek. |
| `p1 = Person("Emil")` | Membuat objek bernama p1 dengan nama Emil. |
| `print(p1)` | Menampilkan objek menggunakan format dari __str__(). |

## C. Output

```text
Person: Emil
```

## D. Kesimpulan

Pada contoh tersebut, Python menjalankan `__init__()` ketika objek dibuat dan menjalankan `__str__()` ketika objek ditampilkan menggunakan `print()`.

---

# 3. Penjelasan __init__() dan __str__()

## A. __init__()

`__init__()` merupakan Magic Method yang dijalankan secara otomatis ketika sebuah objek dibuat.

Fungsinya adalah menyiapkan atau menginisialisasi data awal objek.

Contoh:

```python
class Person:
    def __init__(self, name):
        self.name = name

p1 = Person("Emil")
```

Penjelasan:
- Membuat class Person.
- Membuat method `__init__()`.
- Parameter name menerima nama Emil.
- `self.name = name` menyimpan nama ke objek.
- Objek p1 dibuat dengan nama Emil.

## B. __str__()

`__str__()` merupakan Magic Method yang mengatur tampilan teks suatu objek ketika menggunakan `print()`.

Contoh:

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return f"Person: {self.name}"

p1 = Person("Emil")
print(p1)
```

Output:

```text
Person: Emil
```

Penjelasan:
Ketika objek p1 dicetak menggunakan `print()`, Python menjalankan method `__str__()` sehingga objek ditampilkan dalam bentuk teks yang sudah ditentukan.

---

# 4. List of Magic Methods (Daftar Magic Methods)

Berikut adalah beberapa Magic Methods yang terdapat dalam materi W3Schools.

## A. Tabel Magic Methods

| Magic Method | Dipanggil Ketika | Fungsi |
|---|---|---|
| `__init__()` | `Person()` | Dijalankan ketika objek baru dibuat. |
| `__str__()` | `print(obj)` atau `str(obj)` | Mengatur tampilan teks objek. |
| `__repr__()` | `repr(obj)` | Mengatur representasi objek yang ditujukan untuk pengembang. |
| `__eq__()` | `obj1 == obj2` | Mengatur cara membandingkan dua objek menggunakan tanda sama dengan. |
| `__add__()` | `obj1 + obj2` | Mengatur cara kerja operator penjumlahan. |
| `__len__()` | `len(obj)` | Mengembalikan panjang atau jumlah elemen objek. |
| `__lt__()` | `obj1 < obj2` | Mengatur cara membandingkan dua objek menggunakan tanda kurang dari. |
| `__contains__()` | `item in obj` | Mengatur pemeriksaan apakah suatu item terdapat dalam objek. |
| `__call__()` | `obj()` | Memungkinkan objek dipanggil seperti sebuah fungsi. |

## B. Penjelasan Setiap Magic Method

### 1. __init__()

Fungsi: Menjalankan proses awal ketika objek dibuat.

Contoh:

```python
class Person:
    def __init__(self, name):
        self.name = name

p1 = Person("Nadine")
```

Artinya: Membuat objek Person dengan nama Nadine.

### 2. __str__()

Fungsi: Mengatur tampilan objek ketika dicetak menggunakan print().

Contoh:

```python
class Person:
    def __init__(self, name):
        self.name = name

    def __str__(self):
        return self.name

p1 = Person("Nadine")
print(p1)
```

Output:

```text
Nadine
```

### 3. __repr__()

Fungsi: Mengatur representasi atau gambaran objek yang lebih ditujukan untuk pengembang program.

Contoh:

```python
class Person:
    def __repr__(self):
        return "Person()"

p1 = Person()
print(repr(p1))
```

Output:

```text
Person()
```

### 4. __eq__()

Fungsi: Mengatur cara membandingkan dua objek menggunakan operator `==`.

Contoh:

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

Output:

```text
True
```

Artinya: Kedua objek memiliki umur yang sama sehingga hasil perbandingannya True.

### 5. __add__()

Fungsi: Mengatur cara kerja operator penjumlahan (+) pada objek.

Contoh:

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

Output:

```text
8
```

Artinya: Nilai dari kedua objek dijumlahkan.

### 6. __len__()

Fungsi: Mengembalikan jumlah atau panjang suatu objek ketika menggunakan `len()`.

Contoh:

```python
class Playlist:
    def __init__(self, songs):
        self.songs = songs

    def __len__(self):
        return len(self.songs)

p1 = Playlist(["Lagu A", "Lagu B", "Lagu C"])

print(len(p1))
```

Output:

```text
3
```

Artinya: Playlist memiliki tiga lagu.

### 7. __lt__()

Fungsi: Mengatur perbandingan dua objek menggunakan operator kurang dari (<).

Contoh:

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

Output:

```text
True
```

Artinya: Umur objek p1 lebih kecil daripada umur objek p2.

### 8. __contains__()

Fungsi: Mengatur pemeriksaan apakah suatu item terdapat di dalam objek menggunakan operator `in`.

Contoh:

```python
class Playlist:
    def __init__(self, songs):
        self.songs = songs

    def __contains__(self, song):
        return song in self.songs

p1 = Playlist(["Lagu A", "Lagu B"])

print("Lagu A" in p1)
```

Output:

```text
True
```

Artinya: Lagu A terdapat dalam playlist.

### 9. __call__()

Fungsi: Membuat objek dapat dipanggil seperti fungsi menggunakan tanda kurung `()`.

Contoh:

```python
class Greeting:
    def __call__(self):
        print("Hello, welcome!")

greet = Greeting()
greet()
```

Output:

```text
Hello, welcome!
```

Artinya: Objek greet dapat dipanggil seperti fungsi dan menjalankan perintah yang ada di dalam `__call__()`.

---

# 5. Catatan Penting dari W3Schools

Method `__init__()` sudah dijelaskan pada materi Classes/Objects sebelumnya.

Dalam materi tersebut, kita mempelajari bahwa `__init__()` akan berjalan secara otomatis ketika sebuah objek dibuat.

Selain itu, `__str__()` digunakan untuk menentukan tampilan teks objek ketika objek dicetak.

---

# 6. Exercise (Latihan)

## A. Terjemahan Soal

Pertanyaan:

**Which of these is a magic method?**

Artinya:

Manakah dari pilihan berikut yang merupakan Magic Method?

Pilihan jawaban:

1. `greet()`
2. `__init__()`
3. `self`

## B. Jawaban yang Benar

**Jawaban: Nomor 2 - `__init__()`**

## C. Penjelasan

- `greet()` merupakan method biasa yang dibuat oleh programmer, bukan Magic Method.
- `__init__()` merupakan Magic Method karena memiliki dua tanda garis bawah di awal dan akhir namanya.
- `self` bukan method, melainkan parameter yang digunakan untuk merujuk pada objek yang sedang digunakan.

Jadi, jawaban yang benar adalah `__init__()`.

---

# 7. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| Magic Methods | Method khusus dalam Python. |
| Dunder Methods | Sebutan lain untuk Magic Methods. |
| Double Underscore | Dua tanda garis bawah. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan untuk membuat objek. |
| `__init__()` | Method untuk menginisialisasi objek. |
| `__str__()` | Method untuk mengatur tampilan teks objek. |
| `__repr__()` | Method untuk mengatur representasi objek. |
| `__eq__()` | Method untuk membandingkan kesamaan dua objek. |
| `__add__()` | Method untuk mengatur operasi penjumlahan. |
| `__len__()` | Method untuk menghitung panjang objek. |
| `__lt__()` | Method untuk membandingkan nilai dengan operator kurang dari. |
| `__contains__()` | Method untuk memeriksa keberadaan item dalam objek. |
| `__call__()` | Method agar objek dapat dipanggil seperti fungsi. |
| `self` | Penunjuk kepada objek yang sedang digunakan. |
| `print()` | Perintah untuk menampilkan hasil ke layar. |

---

# 8. Kesimpulan Akhir

Berdasarkan materi Python Magic Methods dari W3Schools, dapat disimpulkan bahwa Magic Methods merupakan method khusus dalam Python yang memiliki dua tanda garis bawah di awal dan akhir nama method.

Magic Methods digunakan untuk mengatur perilaku objek secara otomatis ketika menjalankan operasi tertentu.

Hal-hal penting yang perlu dipahami:

1. Magic Methods juga disebut Dunder Methods.
2. `__init__()` digunakan ketika objek dibuat.
3. `__str__()` digunakan ketika objek ditampilkan menggunakan print().
4. `__repr__()` digunakan untuk memberikan representasi objek.
5. `__eq__()` digunakan untuk membandingkan dua objek.
6. `__add__()` digunakan untuk operasi penjumlahan.
7. `__len__()` digunakan untuk menghitung panjang objek.
8. `__lt__()` digunakan untuk membandingkan objek dengan operator kurang dari.
9. `__contains__()` digunakan untuk memeriksa apakah suatu item terdapat dalam objek.
10. `__call__()` memungkinkan objek dipanggil seperti fungsi.

**Intinya:** Magic Methods adalah method khusus yang membantu Python memahami bagaimana sebuah objek harus bekerja ketika diberikan perintah tertentu, seperti dibuat, dicetak, dibandingkan, dijumlahkan, atau dipanggil.

---

# 9. Tips Belajar

Agar lebih mudah memahami Magic Methods, cobalah mengingat fungsi setiap method melalui contoh berikut:

- Membuat objek = `__init__()`
- Mencetak objek = `__str__()`
- Representasi objek = `__repr__()`
- Membandingkan objek = `__eq__()`
- Menjumlahkan objek = `__add__()`
- Menghitung panjang = `__len__()`
- Membandingkan dengan tanda kurang dari = `__lt__()`
- Memeriksa isi objek = `__contains__()`
- Memanggil objek seperti fungsi = `__call__()`

Dengan memahami fungsi masing-masing method dan mencoba contoh kodenya secara langsung, kita akan lebih mudah menguasai materi Python Magic Methods.
