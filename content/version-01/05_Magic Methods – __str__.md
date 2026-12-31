---
date: 2026-12-28 09:00:00 +0700
title: "Magic Methods – __str__"
group: Python
sorts: 5
terms: "programming, Python, __str__()"
owner: "Nadine Aryani Sastra"
description: "Method `__str__()` mengatur teks yang ditampilkan ketika objek dicetak menggunakan `print()` atau dikonversi dengan `str()`. Tujuannya menghasilkan tampilan objek yang mudah dibaca manusia."
---

# Magic Methods – __str__

## General

Method `__str__()` mengatur teks yang ditampilkan ketika objek dicetak menggunakan `print()` atau dikonversi dengan `str()`. Tujuannya menghasilkan tampilan objek yang mudah dibaca manusia.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil secara otomatis ketika objek dicetak dengan `print()` jika tersedia.
- Nilai yang dikembalikan harus bertipe string; jika bukan string, Python menghasilkan `TypeError`.
- Jika `__str__()` tidak tersedia, Python dapat menggunakan `__repr__()` sebagai fallback.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 36)
print(p1)
```

```text
<__main__.Person object at 0x...>
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name}({self.age})"

p1 = Person("Tobias", 25)
print(p1)
```

```text
Tobias(25)
```

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return self.age

p1 = Person(36)
print(p1)
```

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return str(self.age)

p1 = Person(36)
print(p1)
```

```text
36
```

```python
def __str__(self):
    return f"{self.age}"
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"Nama: {self.name}, Umur: {self.age}"

p1 = Person("Nadine", 20)
print(p1)
```

```text
Nama: Nadine, Umur: 20
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __str__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __str__() |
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

# PYTHON __str__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang method khusus `__str__()` dalam bahasa pemrograman Python. Method ini digunakan untuk mengatur bagaimana sebuah objek ditampilkan dalam bentuk teks ketika menggunakan perintah `print()`.

---

# 1. The __str__() Method (Method __str__)

## A. Terjemahan

Method `__str__()` merupakan Magic Method yang mengatur teks yang ditampilkan ketika sebuah objek dicetak menggunakan `print()` atau diteruskan ke fungsi `str()`.

## B. Penjelasan

`__str__()` adalah method khusus dalam Python yang digunakan untuk membuat tampilan objek menjadi lebih mudah dibaca oleh manusia.

Ketika sebuah objek dicetak menggunakan `print()`, Python akan menjalankan method `__str__()` secara otomatis jika method tersebut tersedia.

Contohnya, kita membuat objek seseorang yang memiliki nama dan umur. Dengan `__str__()`, kita dapat mengatur agar informasi tersebut ditampilkan dalam bentuk kalimat yang mudah dipahami.

---

# 2. Contoh Tanpa Menggunakan __str__()

## A. Terjemahan

Tanpa menggunakan `__str__()`, ketika sebuah objek dicetak, Python hanya menampilkan alamat atau representasi bawaan objek tersebut.

## B. Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

p1 = Person("Emil", 36)
print(p1)
```

## C. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menyimpan nama dan umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `p1 = Person("Emil", 36)` | Membuat objek dengan nama Emil dan umur 36. |
| `print(p1)` | Menampilkan objek p1 ke layar. |

## D. Hasil

Karena belum menggunakan method `__str__()`, Python akan menampilkan representasi bawaan objek, bukan informasi nama dan umur dalam format yang kita inginkan.

Contoh bentuk tampilannya:

```text
<__main__.Person object at 0x...>
```

Alamat memori dapat berbeda pada setiap program dijalankan.

## E. Kesimpulan

Tanpa `__str__()`, tampilan objek biasanya kurang mudah dibaca. Oleh karena itu, kita dapat menggunakan `__str__()` untuk mengatur tampilan objek sesuai keinginan.

---

# MATERI KE (5) Menambahkan Method __str__()

## A. Terjemahan

Tambahkan method `__str__()` untuk mengatur informasi apa yang akan ditampilkan.

Kembalikan representasi teks yang mudah dibaca dari objek tersebut.

## B. Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name}({self.age})"

p1 = Person("Tobias", 25)
print(p1)
```

## C. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class bernama Person. |
| `def __init__(self, name, age):` | Membuat method untuk menerima nama dan umur. |
| `self.name = name` | Menyimpan nama ke dalam objek. |
| `self.age = age` | Menyimpan umur ke dalam objek. |
| `def __str__(self):` | Membuat Magic Method untuk mengatur tampilan objek. |
| `return f"{self.name}({self.age})"` | Mengembalikan teks berupa nama dan umur. |
| `p1 = Person("Tobias", 25)` | Membuat objek dengan nama Tobias dan umur 25. |
| `print(p1)` | Menampilkan objek menggunakan format dari __str__(). |

## D. Output

```text
Tobias(25)
```

## E. Penjelasan Hasil

Mengapa hasilnya menjadi `Tobias(25)`?

Karena method `__str__()` mengatur agar nama dan umur objek ditampilkan dalam format tersebut.

- `self.name` mengambil nama Tobias.
- `self.age` mengambil umur 25.
- `return` mengembalikan hasil berupa teks.
- `print(p1)` menampilkan hasil dari method `__str__()`.

## F. Kesimpulan

Dengan menggunakan `__str__()`, kita dapat mengatur tampilan objek agar lebih jelas, rapi, dan mudah dipahami.

---

# 4. __str__() Must Return a String
## (__str__() Harus Mengembalikan String)

## A. Terjemahan

Method `__str__()` harus mengembalikan sebuah nilai bertipe string (teks).

Jika method tersebut mengembalikan tipe data selain string, Python akan menghasilkan error bernama `TypeError`.

## B. Penjelasan

Ketika menggunakan method `__str__()`, hasil yang diberikan oleh `return` harus berupa teks atau string.

Contohnya:
- `"Nadine"` merupakan string.
- `"Umur saya 20 tahun"` merupakan string.
- `36` merupakan integer atau bilangan bulat.

Jadi, kita tidak boleh langsung mengembalikan angka dari method `__str__()`.

## C. Contoh Kode yang Salah

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return self.age

p1 = Person(36)
print(p1)
```

## D. Penjelasan Kesalahan

Pada kode tersebut:

- `self.age` menyimpan angka 36.
- Method `__str__()` mengembalikan nilai `self.age`.
- Nilai yang dikembalikan adalah integer, bukan string.
- Ketika objek dicetak menggunakan `print()`, Python menghasilkan TypeError.

## E. Cara Memperbaiki Kode

Kita dapat mengubah angka menjadi string menggunakan fungsi `str()`.

```python
class Person:
    def __init__(self, age):
        self.age = age

    def __str__(self):
        return str(self.age)

p1 = Person(36)
print(p1)
```

Output:

```text
36
```

Sekarang program dapat berjalan karena nilai angka 36 sudah diubah menjadi string.

Alternatif lainnya, kita dapat menggunakan f-string:

```python
def __str__(self):
    return f"{self.age}"
```

---

# 5. Exercise (Latihan)

## A. Terjemahan Soal

**What does __str__() control?**

Artinya:

Apa yang dikendalikan oleh method `__str__()`?

Pilihan jawaban:

1. What is returned when the object is printed.

   Artinya: Apa yang dikembalikan ketika objek dicetak.

2. What happens when the object is created.

   Artinya: Apa yang terjadi ketika objek dibuat.

3. How two objects are compared.

   Artinya: Bagaimana dua objek dibandingkan.

## B. Jawaban yang Benar

**Jawaban: Nomor 1.**

What is returned when the object is printed.

Artinya: Apa yang dikembalikan ketika objek dicetak.

## C. Penjelasan

Jawaban nomor 1 benar karena `__str__()` berfungsi mengatur representasi teks yang ditampilkan ketika sebuah objek dicetak menggunakan `print()`.

Sedangkan:

- Nomor 2 merupakan fungsi dari `__init__()`, yaitu menjalankan proses inisialisasi ketika objek dibuat.
- Nomor 3 berkaitan dengan Magic Method seperti `__eq__()` yang digunakan untuk membandingkan dua objek.

Jadi, jawaban yang tepat adalah nomor 1.

---

# 6. Perbedaan __init__() dan __str__()

Kedua method ini sama-sama termasuk Magic Methods, tetapi memiliki fungsi yang berbeda.

| Method | Fungsi |
|---|---|
| `__init__()` | Menyiapkan atau menyimpan data awal ketika objek dibuat. |
| `__str__()` | Mengatur tampilan teks ketika objek dicetak. |

## Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"Nama: {self.name}, Umur: {self.age}"

p1 = Person("Nadine", 20)
print(p1)
```

Output:

```text
Nama: Nadine, Umur: 20
```

Penjelasan:
1. `__init__()` menyimpan nama dan umur Nadine.
2. Objek `p1` dibuat dengan nama Nadine dan umur 20.
3. `print(p1)` memanggil `__str__()` secara otomatis.
4. `__str__()` mengembalikan teks berupa nama dan umur.

---

# 7. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__str__()` | Method khusus untuk mengatur tampilan teks objek. |
| `__init__()` | Method khusus untuk menginisialisasi objek. |
| Magic Method | Method khusus dalam Python. |
| String | Tipe data berupa teks. |
| Integer | Tipe data berupa bilangan bulat. |
| Return | Mengembalikan nilai dari sebuah method. |
| Print | Menampilkan sesuatu ke layar. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| TypeError | Kesalahan yang terjadi karena tipe data tidak sesuai. |
| F-string | Cara memasukkan nilai variabel ke dalam teks. |

---

# 8. Kesimpulan Akhir

Berdasarkan materi Python `__str__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__str__()` merupakan salah satu Magic Method dalam Python.
2. Method ini digunakan untuk mengatur tampilan teks suatu objek.
3. Python menjalankan `__str__()` secara otomatis ketika objek dicetak menggunakan `print()`.
4. Tanpa `__str__()`, objek biasanya ditampilkan menggunakan representasi bawaan Python.
5. Method `__str__()` harus mengembalikan nilai bertipe string.
6. Jika mengembalikan tipe data selain string, Python akan menghasilkan TypeError.
7. `__init__()` digunakan untuk menyiapkan data awal objek, sedangkan `__str__()` digunakan untuk mengatur tampilan objek.

**Intinya:** `__str__()` adalah method khusus yang digunakan untuk membuat tampilan objek menjadi lebih mudah dibaca manusia ketika objek tersebut dicetak menggunakan `print()`.

---
