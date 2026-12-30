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

## Materi Sumber

# MATERI KE (7) PYTHON __eq__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang `__eq__()` Method dalam bahasa pemrograman Python. Method ini merupakan salah satu Magic Methods yang digunakan untuk mengatur bagaimana dua objek dibandingkan menggunakan operator sama dengan (`==`).

---

# 1. The __eq__() Method (Method __eq__)

## A. Terjemahan

Sebagian besar tipe data, seperti string, angka, dan list, membandingkan isi atau nilai ketika kita menggunakan operator `==` untuk membandingkannya.

Namun, untuk objek, hal tersebut tidak selalu berlaku.

Pada objek, operator `==` secara bawaan akan memeriksa apakah dua variabel menunjuk ke objek yang sama persis di dalam memori, bukan hanya apakah isi atau nilainya sama.

Method `__eq__()` memungkinkan kita mengubah perilaku perbandingan tersebut.

## B. Penjelasan

`__eq__()` adalah Magic Method yang digunakan untuk menentukan aturan ketika dua objek dibandingkan menggunakan operator `==`.

Contohnya, kita memiliki dua objek mahasiswa dengan:
- Nama yang sama.
- Umur yang sama.

Meskipun informasi keduanya sama, Python belum tentu menganggap kedua objek tersebut sama.

Dengan menggunakan `__eq__()`, kita dapat mengatur agar Python membandingkan isi atau nilai dari kedua objek tersebut.

---

# 2. Contoh Tanpa Menggunakan __eq__()

## A. Terjemahan

Tanpa menggunakan `__eq__()`, dua objek yang memiliki nilai atau isi identik tetap tidak dianggap sama.

## B. Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Linus", 30)
p2 = Person("Linus", 30)

print(p1 == p2)
```

## C. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `p1 = Person("Linus", 30)` | Membuat objek pertama dengan nama Linus dan umur 30. |
| `p2 = Person("Linus", 30)` | Membuat objek kedua dengan nama Linus dan umur 30. |
| `print(p1 == p2)` | Membandingkan kedua objek menggunakan operator sama dengan. |

## D. Output

```text
False
```

## E. Penjelasan Hasil

Mengapa hasilnya `False` padahal nama dan umurnya sama?

Karena `p1` dan `p2` merupakan dua objek berbeda yang dibuat secara terpisah.

Secara bawaan, Python membandingkan identitas objek, bukan isi dari kedua objek tersebut.

Jadi, meskipun:
- Nama p1 = Linus.
- Nama p2 = Linus.
- Umur p1 = 30.
- Umur p2 = 30.

Keduanya tetap dianggap sebagai objek yang berbeda.

---

# 3. Change How to Compare (Mengubah Cara Membandingkan)

## A. Terjemahan

Tambahkan method `__eq__()` untuk menentukan arti dari kata "sama" pada class yang kita buat.

Artinya, kita dapat menentukan sendiri aturan yang digunakan Python ketika membandingkan dua objek.

## B. Penjelasan

Dengan menggunakan `__eq__()`, kita dapat mengatur agar Python membandingkan isi atau properti dari dua objek.

Misalnya, dua objek Person akan dianggap sama jika:
1. Namanya sama.
2. Umurnya sama.

Jika kedua syarat tersebut terpenuhi, hasil perbandingan adalah `True`.

---

# 4. Contoh Menggunakan __eq__()

## A. Terjemahan

Tambahkan method `__eq__()` yang menentukan bahwa dua objek dianggap sama jika nilai atau isinya sama.

## B. Contoh Kode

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

## C. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama objek. |
| `self.age = age` | Menyimpan umur objek. |
| `def __eq__(self, other):` | Membuat Magic Method untuk membandingkan dua objek. |
| `self.name == other.name` | Membandingkan nama dari kedua objek. |
| `self.age == other.age` | Membandingkan umur dari kedua objek. |
| `and` | Memastikan kedua kondisi harus benar. |
| `return` | Mengembalikan hasil perbandingan. |
| `p1 = Person("Linus", 30)` | Membuat objek pertama. |
| `p2 = Person("Linus", 30)` | Membuat objek kedua. |
| `print(p1 == p2)` | Menampilkan hasil perbandingan kedua objek. |

## D. Output

```text
True
```

## E. Penjelasan Hasil

Mengapa hasilnya `True`?

Karena kita sudah menambahkan method `__eq__()` yang memeriksa isi dari kedua objek.

Perbandingannya:

| Properti | Objek p1 | Objek p2 | Hasil |
|---|---|---|---|
| Nama | Linus | Linus | Sama |
| Umur | 30 | 30 | Sama |

Karena nama dan umur keduanya sama, hasil akhirnya adalah `True`.

---

# 5. Memahami Parameter other

## A. Terjemahan Catatan W3Schools

Apakah kamu memperhatikan parameter `other`?

Parameter tersebut mewakili objek lain yang sedang dibandingkan.

## B. Penjelasan

Dalam method `__eq__()`, terdapat dua parameter penting:

- `self`: Merujuk pada objek pertama yang sedang dibandingkan.
- `other`: Merujuk pada objek kedua yang menjadi pembanding.

Contohnya:

```python
def __eq__(self, other):
    return self.name == other.name
```

Jika kita menjalankan:

```python
print(p1 == p2)
```

Maka:
- `self` mewakili objek `p1`.
- `other` mewakili objek `p2`.

Python kemudian membandingkan nama dari kedua objek tersebut.

---

# 6. Contoh Tambahan

## A. Membandingkan Dua Objek Mahasiswa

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

## B. Output

```text
True
```

## C. Penjelasan

Program tersebut membuat dua objek mahasiswa dengan nama dan jurusan yang sama.

Method `__eq__()` membandingkan:
1. Nama mahasiswa pertama dengan nama mahasiswa kedua.
2. Jurusan mahasiswa pertama dengan jurusan mahasiswa kedua.

Karena kedua informasi tersebut sama, hasilnya adalah `True`.

---

# 7. Contoh Jika Data Berbeda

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

Output:

```text
False
```

Penjelasan:

Kedua objek memiliki nama dan umur yang berbeda. Oleh karena itu, hasil perbandingannya adalah `False`.

---

# 8. Perbedaan __eq__() dan Operator ==

| Istilah | Fungsi |
|---|---|
| `==` | Operator untuk membandingkan apakah dua nilai atau objek sama. |
| `__eq__()` | Magic Method yang mengatur bagaimana dua objek dibandingkan menggunakan `==`. |
| `True` | Hasil ketika kondisi perbandingan benar. |
| `False` | Hasil ketika kondisi perbandingan salah. |
| `self` | Menunjukkan objek pertama. |
| `other` | Menunjukkan objek kedua yang dibandingkan. |

**Catatan:** `==` dan `is` berbeda. Operator `==` membandingkan kesamaan nilai sesuai aturan yang berlaku, sedangkan `is` memeriksa apakah dua variabel menunjuk pada objek yang sama.

---

# 9. Exercise (Latihan)

## A. Terjemahan Soal

Pada gambar materi, belum terlihat soal latihan yang lengkap. Namun, berdasarkan materi yang dipelajari, konsep utama yang perlu dikuasai adalah fungsi `__eq__()`.

## B. Contoh Pertanyaan Latihan

**What does the __eq__() method do?**

Artinya:

Apa fungsi method `__eq__()`?

Pilihan:
1. Mengatur tampilan teks objek.
2. Mengatur cara membandingkan dua objek.
3. Membuat objek baru.

## C. Jawaban yang Benar

**Jawaban: Nomor 2.**

Mengatur cara membandingkan dua objek.

## D. Penjelasan

`__eq__()` digunakan untuk menentukan aturan perbandingan dua objek ketika menggunakan operator `==`.

Contohnya, dua objek mahasiswa dapat dianggap sama jika nama dan jurusannya sama.

---

# 10. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__eq__()` | Method khusus untuk mengatur perbandingan kesamaan objek. |
| Equality | Kesamaan atau persamaan. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| `==` | Operator sama dengan. |
| `self` | Menunjukkan objek yang sedang digunakan. |
| `other` | Objek lain yang menjadi pembanding. |
| `return` | Mengembalikan hasil dari sebuah method. |
| `and` | Operator logika yang berarti DAN. |
| `True` | Benar. |
| `False` | Salah. |
| Property | Data atau atribut yang dimiliki objek. |

---

# 11. Kesimpulan Akhir

Berdasarkan materi Python `__eq__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__eq__()` merupakan salah satu Magic Method dalam Python.
2. Method ini digunakan untuk mengatur cara membandingkan dua objek.
3. Operator `==` secara bawaan pada objek membandingkan identitas objek jika tidak ada aturan kesamaan khusus.
4. Dengan `__eq__()`, kita dapat membandingkan isi atau properti dari dua objek.
5. Parameter `self` mewakili objek pertama.
6. Parameter `other` mewakili objek kedua.
7. Hasil perbandingan biasanya berupa `True` atau `False`.

**Intinya:** `__eq__()` digunakan untuk menentukan apakah dua objek dianggap sama berdasarkan aturan yang kita buat sendiri, misalnya berdasarkan nama, umur, atau data lainnya.

---
