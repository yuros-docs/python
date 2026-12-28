---
date: 2026-12-28 09:00:00 +0700
title: "Magic Methods – __lt__"
group: Python
sorts: 10
terms: "programming, Python, __lt__()"
owner: "Nadine Aryani Sastra"
description: "Method `__lt__()` (Less Than) mengatur perbandingan dua objek menggunakan operator kurang dari (`<`). Materi juga menunjukkan penggunaannya untuk mengurutkan objek dengan `sorted()`."
---

# Magic Methods – __lt__

## General

Method `__lt__()` (Less Than) mengatur perbandingan dua objek menggunakan operator kurang dari (`<`). Materi juga menunjukkan penggunaannya untuk mengurutkan objek dengan `sorted()`.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil ketika operator `<` digunakan pada objek.
- `self` mewakili objek pertama dan `other` mewakili objek pembanding.
- Dapat menentukan urutan objek, misalnya berdasarkan umur.
- Tanpa aturan perbandingan yang sesuai, pengurutan objek dapat menghasilkan `TypeError`.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
print(5 < 10)
```

```text
True
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
print(p1 < p2)
```

```python
22 < 19
```

```text
False
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

```text
TypeError
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])

print(x[0].age)
```

```text
18
```

```python
print(x[0].age)
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])
```

```text
TypeError
```

```python
def __lt__(self, other):
    return self.age < other.age
```

```python
print(5 < 10)
```

```text
True
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __lt__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __lt__() |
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

# MATERI KE (10) PYTHON __lt__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang `__lt__()` Method dalam bahasa pemrograman Python. Method ini merupakan salah satu Magic Methods yang digunakan untuk mengatur bagaimana dua objek dibandingkan menggunakan operator lebih kecil dari (`<`).

---

# 1. The __lt__() Method (Method __lt__)

## A. Terjemahan

Method `__lt__()` (less than) mengatur apa yang terjadi ketika operator lebih kecil dari (`<`) digunakan pada objek yang kita buat sendiri.

## B. Penjelasan

`__lt__()` adalah Magic Method yang digunakan untuk menentukan aturan perbandingan antara dua objek menggunakan operator `<`.

Operator `<` biasanya digunakan untuk membandingkan dua angka.

Contoh:

```python
print(5 < 10)
```

Output:

```text
True
```

Hasilnya `True` karena angka 5 lebih kecil daripada 10.

Namun, jika kita ingin membandingkan dua objek dari class yang kita buat sendiri, kita dapat menggunakan `__lt__()` untuk menentukan aturan perbandingannya.

Contohnya, kita ingin membandingkan umur dua orang. Orang yang memiliki umur lebih kecil dianggap lebih muda.

---

# 2. Contoh Penggunaan __lt__()

## A. Terjemahan

Bandingkan dua objek Person berdasarkan umur menggunakan operator `<`.

## B. Contoh Kode dari W3Schools

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

## C. Penjelasan Kode Per Baris

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `def __lt__(self, other):` | Membuat Magic Method untuk mengatur perbandingan menggunakan operator `<`. |
| `self.age < other.age` | Membandingkan umur objek pertama dengan objek kedua. |
| `return` | Mengembalikan hasil perbandingan. |
| `p1 = Person("Emil", 22)` | Membuat objek pertama dengan nama Emil dan umur 22. |
| `p2 = Person("Tobias", 19)` | Membuat objek kedua dengan nama Tobias dan umur 19. |
| `print(p1 < p2)` | Membandingkan umur kedua objek dan menampilkan hasilnya. |

## D. Memahami Parameter self dan other

Perhatikan kode berikut:

```python
def __lt__(self, other):
    return self.age < other.age
```

Penjelasannya:

- `self` adalah objek pertama yang dibandingkan.
- `other` adalah objek kedua yang menjadi pembanding.
- `self.age` adalah umur objek pertama.
- `other.age` adalah umur objek kedua.

Ketika program menjalankan:

```python
print(p1 < p2)
```

Maka Python membandingkan:

```python
22 < 19
```

## E. Output

```text
False
```

## F. Penjelasan Hasil

Mengapa hasilnya `False`?

Karena objek pertama (Emil) berumur 22 tahun, sedangkan objek kedua (Tobias) berumur 19 tahun.

Perbandingannya:

| Nama | Umur |
|---|---:|
| Emil (p1) | 22 tahun |
| Tobias (p2) | 19 tahun |

Karena 22 tidak lebih kecil daripada 19, hasilnya adalah `False`.

---

# 3. Compare Without __lt__()
## Membandingkan Tanpa __lt__()

## A. Terjemahan

Tanpa menggunakan `__lt__()`, membandingkan dua objek menggunakan operator `<` akan menghasilkan error.

## B. Penjelasan

Python secara bawaan tidak mengetahui bagaimana cara membandingkan dua objek dari class buatan sendiri menggunakan operator `<`.

Contoh:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 < p2)
```

## C. Output

Program akan menghasilkan:

```text
TypeError
```

## D. Penyebab Error

Error terjadi karena class Person belum memiliki aturan untuk membandingkan dua objek menggunakan operator `<`.

Untuk mengatasinya, kita harus menambahkan method `__lt__()`.

Contohnya:

```python
def __lt__(self, other):
    return self.age < other.age
```

Dengan begitu, Python mengetahui bahwa kedua objek harus dibandingkan berdasarkan umur.

---

# 4. Sorting with __lt__()
## Mengurutkan Data dengan __lt__()

## A. Terjemahan

Python juga menggunakan `__lt__()` untuk mengurutkan objek, bersama dengan fungsi seperti `sorted()`.

Fungsi `sorted()` mengembalikan sebuah list baru yang berisi objek-objek yang sudah diurutkan berdasarkan aturan yang ditentukan dalam method `__lt__()`.

## B. Penjelasan

`sorted()` merupakan fungsi bawaan Python yang digunakan untuk mengurutkan data.

Jika kita memiliki beberapa objek Person, kita dapat menggunakan `__lt__()` untuk menentukan urutan objek tersebut.

Contohnya, kita ingin mengurutkan beberapa orang berdasarkan umur, mulai dari yang paling muda hingga paling tua.

## C. Contoh Kode dari W3Schools

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __lt__(self, other):
        return self.age < other.age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])

print(x[0].age)
```

## D. Penjelasan Kode Per Baris

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama orang. |
| `self.age = age` | Menyimpan umur orang. |
| `def __lt__(self, other):` | Mengatur aturan perbandingan umur. |
| `return self.age < other.age` | Membandingkan umur dari dua objek. |
| `p1 = Person("Emil", 22)` | Membuat objek Emil berumur 22 tahun. |
| `p2 = Person("Tobias", 19)` | Membuat objek Tobias berumur 19 tahun. |
| `p3 = Person("Linus", 18)` | Membuat objek Linus berumur 18 tahun. |
| `x = sorted([p1, p2, p3])` | Mengurutkan ketiga objek berdasarkan umur dari terkecil ke terbesar. |
| `print(x[0].age)` | Menampilkan umur objek pertama setelah diurutkan. |

## E. Proses Pengurutan

Data sebelum diurutkan:

| Nama | Umur |
|---|---:|
| Emil | 22 |
| Tobias | 19 |
| Linus | 18 |

Data setelah diurutkan:

| Urutan | Nama | Umur |
|---|---|---:|
| 1 | Linus | 18 |
| 2 | Tobias | 19 |
| 3 | Emil | 22 |

## F. Output

```text
18
```

## G. Penjelasan Hasil

Mengapa hasilnya 18?

Karena fungsi `sorted()` mengurutkan objek berdasarkan umur dari yang paling kecil ke yang paling besar.

Setelah diurutkan:
1. Linus = 18 tahun.
2. Tobias = 19 tahun.
3. Emil = 22 tahun.

Kemudian kode:

```python
print(x[0].age)
```

Digunakan untuk mengambil umur objek pertama dalam list yang sudah diurutkan.

Hasilnya adalah 18.

**Catatan W3Schools:**

Fungsi `sorted()` menghasilkan list baru yang sudah diurutkan berdasarkan umur. Kita dapat mengurutkan sebanyak mungkin objek, tidak hanya dua atau tiga objek.

---

# 5. Sorting Without __lt__()
## Mengurutkan Tanpa __lt__()

## A. Terjemahan

Fungsi `sorted()` akan gagal jika digunakan untuk mengurutkan objek tanpa adanya method `__lt__()`.

## B. Penjelasan

Jika kita mencoba mengurutkan beberapa objek dari class Person tanpa membuat method `__lt__()`, Python tidak mengetahui aturan yang digunakan untuk menentukan urutan objek.

Contoh:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)
p3 = Person("Linus", 18)

x = sorted([p1, p2, p3])
```

## C. Output

```text
TypeError
```

## D. Penyebab Error

Error terjadi karena Python tidak mengetahui bagaimana cara membandingkan umur dari ketiga objek tersebut.

Solusinya adalah menambahkan method:

```python
def __lt__(self, other):
    return self.age < other.age
```

Dengan demikian, Python dapat menentukan objek mana yang harus berada di urutan pertama, kedua, dan seterusnya.

---

# 6. Exercise (Latihan)

## A. Terjemahan Soal

**Which operator does __lt__() control?**

Artinya:

Operator manakah yang dikendalikan oleh method `__lt__()`?

### Pilihan Jawaban

1. `==` = Sama dengan.
2. `<` = Lebih kecil dari.
3. `+` = Penjumlahan.

## B. Jawaban yang Benar

**Jawaban: Nomor 2 (`<`).**

## C. Penjelasan

Jawaban nomor 2 benar karena `__lt__()` merupakan singkatan dari Less Than yang berarti lebih kecil dari.

Method ini digunakan untuk mengatur cara Python membandingkan dua objek menggunakan operator `<`.

Contoh:

```python
print(5 < 10)
```

Output:

```text
True
```

---

# 7. Perbedaan Operator dan Magic Methods

| Operator | Magic Method | Fungsi |
|---|---|---|
| `==` | `__eq__()` | Membandingkan kesamaan dua objek. |
| `+` | `__add__()` | Mengatur penjumlahan dua objek. |
| `<` | `__lt__()` | Membandingkan apakah objek pertama lebih kecil dari objek kedua. |

---

# 8. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__lt__()` | Method khusus untuk mengatur perbandingan lebih kecil dari. |
| Less Than | Lebih kecil dari. |
| `<` | Operator lebih kecil dari. |
| `sorted()` | Fungsi untuk mengurutkan data. |
| Sorting | Proses pengurutan data. |
| Magic Methods | Method khusus dalam Python. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| `self` | Menunjukkan objek pertama. |
| `other` | Menunjukkan objek kedua yang dibandingkan. |
| `return` | Mengembalikan hasil dari sebuah method. |
| `TypeError` | Kesalahan akibat operasi yang tidak sesuai. |

---

# 9. Kesimpulan Akhir

Berdasarkan materi Python `__lt__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__lt__()` merupakan salah satu Magic Method dalam Python.
2. `__lt__()` adalah singkatan dari Less Than.
3. Method ini digunakan untuk mengatur perbandingan dua objek menggunakan operator `<`.
4. Parameter `self` mewakili objek pertama.
5. Parameter `other` mewakili objek kedua.
6. Method ini dapat digunakan untuk mengurutkan objek menggunakan fungsi `sorted()`.
7. Tanpa `__lt__()`, Python tidak mengetahui cara membandingkan atau mengurutkan objek dari class buatan sendiri menggunakan aturan tersebut.

**Intinya:** `__lt__()` digunakan untuk menentukan apakah suatu objek lebih kecil daripada objek lainnya. Contohnya, membandingkan umur dua orang atau mengurutkan daftar orang dari yang paling muda hingga paling tua.

---
