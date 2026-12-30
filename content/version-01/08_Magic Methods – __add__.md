---
date: 2026-12-28 09:00:00 +0700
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

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __add__() |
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

# MATERI KE (8) PYTHON __add__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang `__add__()` Method dalam bahasa pemrograman Python. Method ini merupakan salah satu Magic Methods yang digunakan untuk mengatur bagaimana operator penjumlahan (`+`) bekerja pada objek yang dibuat dari sebuah class.

---

# 1. The __add__() Method (Method __add__)

## A. Terjemahan

Magic Methods dapat mengatur apa yang terjadi ketika kita menggunakan sebuah operator, seperti tanda tambah (`+`), pada objek yang kita buat sendiri.

Hal ini disebut **Operator Overloading**.

## B. Penjelasan

`__add__()` adalah Magic Method yang digunakan untuk mengatur cara kerja operator penjumlahan (`+`) pada objek.

Biasanya, operator `+` digunakan untuk menjumlahkan angka.

Contoh:
```python
print(5 + 3)
```

Output:
```text
8
```

Namun, bagaimana jika kita ingin menjumlahkan dua objek yang dibuat dari class sendiri?

Di sinilah `__add__()` digunakan.

Dengan method ini, kita dapat menentukan sendiri nilai apa yang akan dijumlahkan dari dua objek tersebut.

---

# 2. Mengenal Operator Overloading

## A. Pengertian

Operator Overloading adalah teknik dalam Python yang memungkinkan kita mengatur fungsi atau perilaku suatu operator ketika digunakan pada objek dari class yang kita buat sendiri.

Contohnya:
- Operator `+` untuk penjumlahan.
- Operator `-` untuk pengurangan.
- Operator `*` untuk perkalian.
- Operator `==` untuk membandingkan kesamaan.

Dalam materi ini, kita fokus mempelajari operator `+` menggunakan `__add__()`.

## B. Contoh Sederhana

```python
angka1 = 10
angka2 = 20

print(angka1 + angka2)
```

Output:
```text
30
```

Pada contoh tersebut, Python sudah mengetahui cara menjumlahkan dua angka.

Namun, jika menggunakan objek dari class buatan sendiri, kita perlu menentukan cara penjumlahannya menggunakan `__add__()`.

---

# 3. Contoh Penggunaan __add__()

## A. Terjemahan Soal

Gunakan `__add__()` untuk menjumlahkan umur dari dua objek Person secara bersamaan.

Artinya, kita akan membuat dua objek Person yang masing-masing memiliki nama dan umur. Kemudian, kita menjumlahkan umur dari kedua objek tersebut menggunakan operator `+`.

## B. Contoh Kode dari W3Schools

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

## C. Penjelasan Kode Per Baris

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `def __add__(self, other):` | Membuat Magic Method untuk mengatur penjumlahan dua objek. |
| `self.age + other.age` | Menjumlahkan umur dari kedua objek. |
| `return` | Mengembalikan hasil penjumlahan. |
| `p1 = Person("Emil", 22)` | Membuat objek pertama dengan nama Emil dan umur 22. |
| `p2 = Person("Tobias", 19)` | Membuat objek kedua dengan nama Tobias dan umur 19. |
| `print(p1 + p2)` | Menjumlahkan kedua objek dan menampilkan hasilnya. |

## D. Penjelasan Parameter self dan other

Pada method berikut:

```python
def __add__(self, other):
    return self.age + other.age
```

Terdapat dua parameter penting:

- `self` adalah objek pertama yang digunakan dalam penjumlahan.
- `other` adalah objek kedua yang digunakan dalam penjumlahan.

Ketika kita menulis:

```python
print(p1 + p2)
```

Maka:
- `self` mewakili objek `p1`.
- `other` mewakili objek `p2`.

Python kemudian menjalankan:

```python
return p1.age + p2.age
```

Sehingga hasilnya adalah:

```text
22 + 19 = 41
```

## E. Output

```text
41
```

## F. Kesimpulan

Program tersebut berhasil menjumlahkan umur dari dua objek Person menggunakan operator `+`.

Walaupun yang dijumlahkan adalah dua objek, Python dapat melakukannya karena kita sudah membuat aturan penjumlahan menggunakan `__add__()`.

---

# 4. Note (Catatan Penting dari W3Schools)

## A. Terjemahan

Tanpa menggunakan `__add__()`, penulisan `p1 + p2` akan menghasilkan `TypeError`, karena Python tidak mengetahui bagaimana cara menjumlahkan dua objek Person.

## B. Penjelasan

Secara bawaan, Python tidak mengetahui apa yang harus dilakukan ketika kita menjumlahkan dua objek dari class buatan sendiri.

Contohnya:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 22)
p2 = Person("Tobias", 19)

print(p1 + p2)
```

Kode tersebut akan menghasilkan error karena belum ada aturan penjumlahan untuk objek Person.

Untuk mengatasinya, kita perlu menambahkan method `__add__()`.

---

# 5. Contoh Tambahan

## A. Menjumlahkan Nilai Mahasiswa

Contoh berikut menggunakan konsep yang sama, tetapi diterapkan pada nilai mahasiswa.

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

## B. Output

```text
175
```

## C. Penjelasan

Program membuat dua objek mahasiswa:
- Nadine memiliki nilai 85.
- Alya memiliki nilai 90.

Kemudian, method `__add__()` menjumlahkan nilai kedua mahasiswa.

Perhitungannya:

```text
85 + 90 = 175
```

Hasil akhirnya adalah 175.

---

# 6. Perbedaan __add__() dan Operator +

| Istilah | Fungsi |
|---|---|
| `+` | Operator untuk melakukan penjumlahan. |
| `__add__()` | Magic Method yang mengatur cara kerja operator `+` pada objek. |
| `self` | Menunjukkan objek pertama. |
| `other` | Menunjukkan objek kedua. |
| `return` | Mengembalikan hasil penjumlahan. |
| Operator Overloading | Teknik untuk mengatur perilaku operator pada objek buatan sendiri. |

**Catatan:** Operator `+` merupakan tanda yang kita gunakan untuk menjumlahkan, sedangkan `__add__()` merupakan method yang menentukan bagaimana penjumlahan tersebut dilakukan pada objek.

---

# 7. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__add__()` | Method khusus untuk mengatur operasi penjumlahan objek. |
| Magic Methods | Method khusus dalam Python. |
| Operator Overloading | Mengatur perilaku operator pada objek. |
| Operator | Simbol untuk melakukan operasi tertentu. |
| Addition | Penjumlahan. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| `self` | Menunjukkan objek yang sedang digunakan. |
| `other` | Objek lain yang menjadi pasangan operasi. |
| `return` | Mengembalikan hasil dari sebuah method. |
| `TypeError` | Kesalahan akibat operasi yang tidak sesuai dengan tipe data. |

---

# 8. Kesimpulan Akhir

Berdasarkan materi Python `__add__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__add__()` merupakan salah satu Magic Method dalam Python.
2. Method ini digunakan untuk mengatur cara kerja operator penjumlahan (`+`) pada objek.
3. Penggunaan `__add__()` termasuk teknik Operator Overloading.
4. Parameter `self` mewakili objek pertama.
5. Parameter `other` mewakili objek kedua.
6. `return` digunakan untuk mengembalikan hasil penjumlahan.
7. Tanpa `__add__()`, Python tidak mengetahui cara menjumlahkan dua objek dari class buatan sendiri.

**Intinya:** `__add__()` digunakan agar dua objek dari class buatan sendiri dapat dijumlahkan menggunakan operator `+`, sesuai dengan aturan yang kita tentukan.

---
