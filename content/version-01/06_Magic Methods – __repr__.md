---
date: 2026-12-28 09:00:00 +0700
title: "Magic Methods – __repr__"
group: Python
sorts: 6
terms: "programming, Python, __repr__()"
owner: "Nadine Aryani Sastra"
description: "Method `__repr__()` mengatur representasi teknis suatu objek yang terutama ditujukan bagi programmer atau pengembang."
---

# Magic Methods – __repr__

## General

Method `__repr__()` mengatur representasi teknis suatu objek yang terutama ditujukan bagi programmer atau pengembang.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- `repr(obj)` menggunakan `__repr__()`.
- Jika class tidak memiliki `__str__()`, `print(obj)` dapat menggunakan `__repr__()` sebagai fallback.
- Jika kedua method tersedia, `print(obj)` menggunakan `__str__()`, sedangkan `repr(obj)` menggunakan `__repr__()`.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __repr__(self):
        return f"Person('{self.name}', {self.age})"

p1 = Person("Tobias", 25)
print(p1)
```

```text
Person('Tobias', 25)
```

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name} ({self.age})"

    def __repr__(self):
        return f"Person(name={self.name!r}, age={self.age})"

p1 = Person("Emil", 36)

print(p1)
print(repr(p1))
```

```text
Emil (36)
Person(name='Emil', age=36)
```

```text
Emil (36)
```

```text
Person(name='Emil', age=36)
```

```python
class Mahasiswa:
    def __init__(self, nama, umur):
        self.nama = nama
        self.umur = umur

    def __str__(self):
        return f"Nama saya {self.nama}, umur {self.umur} tahun"

    def __repr__(self):
        return f"Mahasiswa(nama={self.nama!r}, umur={self.umur})"

m1 = Mahasiswa("Nadine", 20)

print(m1)
print(repr(m1))
```

```text
Nama saya Nadine, umur 20 tahun
Mahasiswa(nama='Nadine', umur=20)
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __repr__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __repr__() |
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

# MATERI KE (6) PYTHON __repr__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang `__repr__()` Method dalam bahasa pemrograman Python. Method ini merupakan salah satu Magic Methods yang digunakan untuk mengatur representasi atau gambaran teknis dari sebuah objek.

---

# 1. The __repr__() Method (Method __repr__)

## A. Terjemahan

Jika `__str__()` mengatur teks yang mudah dibaca oleh pengguna ketika sebuah objek dicetak, maka `__repr__()` mengatur representasi objek yang lebih teknis dan ditujukan untuk para pengembang program (developers).

## B. Penjelasan

`__repr__()` adalah Magic Method yang digunakan untuk menentukan bagaimana sebuah objek ditampilkan dalam bentuk representasi teknis.

Perbedaan sederhananya:

- `__str__()` digunakan untuk menampilkan informasi objek agar mudah dibaca manusia.
- `__repr__()` digunakan untuk menampilkan informasi objek secara lebih teknis agar mudah dipahami oleh programmer.

Contohnya, sebuah objek mahasiswa memiliki nama dan umur. Kita dapat menggunakan `__str__()` untuk menampilkan informasi mahasiswa dalam bentuk kalimat, sedangkan `__repr__()` dapat menampilkan informasi dalam format yang lebih menyerupai kode Python.

---

# 2. Contoh Penggunaan __repr__()

## A. Terjemahan

Gunakan `__repr__()` untuk menggambarkan atau menampilkan representasi sebuah objek.

## B. Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __repr__(self):
        return f"Person('{self.name}', {self.age})"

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
| `def __repr__(self):` | Membuat Magic Method untuk mengatur representasi teknis objek. |
| `return f"Person('{self.name}', {self.age})"` | Mengembalikan representasi objek dalam bentuk teks. |
| `p1 = Person("Tobias", 25)` | Membuat objek dengan nama Tobias dan umur 25. |
| `print(p1)` | Menampilkan objek. |

## D. Output

```text
Person('Tobias', 25)
```

## E. Penjelasan Hasil

Mengapa hasilnya menjadi `Person('Tobias', 25)`?

Karena class tersebut tidak memiliki method `__str__()`. Oleh karena itu, ketika objek dicetak menggunakan `print()`, Python menggunakan method `__repr__()` sebagai penggantinya.

**Catatan dari W3Schools:**

Class tersebut tidak memiliki `__str__()`, sehingga Python menggunakan `__repr__()` ketika objek dicetak.

---

# 3. __str__() vs __repr__()

## A. Terjemahan

Ketika sebuah class memiliki kedua method `__str__()` dan `__repr__()`, perintah `print()` akan menggunakan `__str__()`.

Sementara itu, fungsi bawaan `repr()` akan selalu menggunakan `__repr__()`.

## B. Penjelasan

Kedua method ini memiliki fungsi yang hampir sama, yaitu mengatur tampilan objek. Namun, tujuan penggunaannya berbeda.

| Method | Fungsi |
|---|---|
| `__str__()` | Menghasilkan teks yang mudah dibaca oleh pengguna. |
| `__repr__()` | Menghasilkan representasi teknis objek yang ditujukan untuk programmer. |
| `print()` | Menggunakan `__str__()` jika tersedia. |
| `repr()` | Menggunakan `__repr__()` untuk menghasilkan representasi objek. |

## C. Contoh Kode

```python
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name} ({self.age})"

    def __repr__(self):
        return f"Person(name={self.name!r}, age={self.age})"

p1 = Person("Emil", 36)

print(p1)
print(repr(p1))
```

## D. Penjelasan Kode

| Kode | Penjelasan |
|---|---|
| `class Person:` | Membuat class Person. |
| `def __init__(self, name, age):` | Method untuk menyimpan nama dan umur. |
| `self.name = name` | Menyimpan nama objek. |
| `self.age = age` | Menyimpan umur objek. |
| `def __str__(self):` | Mengatur tampilan objek agar mudah dibaca pengguna. |
| `return f"{self.name} ({self.age})"` | Mengembalikan nama dan umur dalam bentuk teks sederhana. |
| `def __repr__(self):` | Mengatur representasi teknis objek. |
| `return f"Person(name={self.name!r}, age={self.age})"` | Mengembalikan informasi objek dalam format teknis. |
| `p1 = Person("Emil", 36)` | Membuat objek dengan nama Emil dan umur 36. |
| `print(p1)` | Menampilkan objek menggunakan `__str__()`. |
| `print(repr(p1))` | Menampilkan objek menggunakan `__repr__()`. |

**Catatan:** `!r` pada f-string meminta Python menampilkan representasi `repr()` dari nilai tersebut, misalnya string ditampilkan dengan tanda kutip.

## E. Output

```text
Emil (36)
Person(name='Emil', age=36)
```

## F. Penjelasan Hasil

Output pertama:

```text
Emil (36)
```

Hasil tersebut berasal dari method `__str__()` karena program menggunakan `print(p1)`.

Output kedua:

```text
Person(name='Emil', age=36)
```

Hasil tersebut berasal dari method `__repr__()` karena program menggunakan `repr(p1)`.

## G. Kesimpulan

Jika sebuah class memiliki kedua method tersebut:

- `print(objek)` akan menggunakan `__str__()`.
- `repr(objek)` akan menggunakan `__repr__()`.

Namun, jika `__str__()` tidak tersedia, Python akan menggunakan `__repr__()` sebagai penggantinya.

---

# 4. Catatan Penting dari W3Schools

W3Schools memberikan penjelasan bahwa:

1. `__str__()` menghasilkan teks yang singkat dan mudah dibaca.
2. `__repr__()` menghasilkan representasi yang lebih teknis.
3. Representasi `__repr__()` sering dibuat menyerupai kode yang dapat membantu programmer memahami atau membuat kembali objek tersebut.
4. Jika class memiliki kedua method, `print()` menggunakan `__str__()`, sedangkan fungsi `repr()` menggunakan `__repr__()`.

---

# 5. Exercise (Latihan)

## A. Terjemahan Soal

**What is __repr__() mainly meant for?**

Artinya:

Apa tujuan utama dari penggunaan method `__repr__()`?

### Pilihan Jawaban

1. A readable text for end users.

   Artinya: Teks yang mudah dibaca oleh pengguna.

2. A technical representation, meant for developers.

   Artinya: Representasi teknis yang ditujukan untuk pengembang program.

3. Comparing two objects.

   Artinya: Membandingkan dua objek.

## B. Jawaban yang Benar

**Jawaban: Nomor 2.**

A technical representation, meant for developers.

Artinya: Representasi teknis yang ditujukan untuk pengembang program.

## C. Penjelasan

Jawaban nomor 2 benar karena `__repr__()` digunakan untuk menghasilkan representasi teknis dari sebuah objek agar programmer lebih mudah memahami isi objek tersebut.

Sedangkan:

- Nomor 1 merupakan fungsi dari `__str__()`, yaitu menghasilkan teks yang mudah dibaca pengguna.
- Nomor 3 berkaitan dengan method `__eq__()` yang digunakan untuk membandingkan dua objek.

Jadi, jawaban yang tepat adalah nomor 2.

---

# 6. Perbedaan __str__() dan __repr__()

Berikut perbedaan kedua Magic Methods agar lebih mudah dipahami.

| Aspek | __str__() | __repr__() |
|---|---|---|
| Tujuan | Untuk pengguna. | Untuk programmer. |
| Tampilan | Lebih sederhana dan mudah dibaca. | Lebih teknis dan informatif. |
| Pemanggilan | `print(obj)` atau `str(obj)`. | `repr(obj)`. |
| Hasil | Teks yang mudah dipahami. | Representasi teknis objek. |

### Contoh Sederhana

```python
class Mahasiswa:
    def __init__(self, nama, umur):
        self.nama = nama
        self.umur = umur

    def __str__(self):
        return f"Nama saya {self.nama}, umur {self.umur} tahun"

    def __repr__(self):
        return f"Mahasiswa(nama={self.nama!r}, umur={self.umur})"

m1 = Mahasiswa("Nadine", 20)

print(m1)
print(repr(m1))
```

Output:

```text
Nama saya Nadine, umur 20 tahun
Mahasiswa(nama='Nadine', umur=20)
```

Penjelasan:

- `print(m1)` menampilkan informasi mahasiswa dalam bentuk kalimat yang mudah dibaca.
- `repr(m1)` menampilkan informasi mahasiswa dalam bentuk representasi teknis.

---

# 7. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__repr__()` | Method khusus untuk mengatur representasi teknis objek. |
| `__str__()` | Method khusus untuk mengatur tampilan teks objek. |
| Magic Methods | Method khusus dalam Python. |
| Developer | Pengembang program. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| Representation | Gambaran atau representasi suatu objek. |
| `print()` | Perintah untuk menampilkan sesuatu ke layar. |
| `repr()` | Fungsi untuk menghasilkan representasi teknis objek. |
| `str()` | Fungsi untuk mengubah nilai menjadi string. |
| Return | Mengembalikan nilai dari sebuah method. |
| String | Tipe data berupa teks. |

---

# 8. Kesimpulan Akhir

Berdasarkan materi Python `__repr__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__repr__()` merupakan salah satu Magic Method dalam Python.
2. Method ini digunakan untuk mengatur representasi teknis sebuah objek.
3. Representasi tersebut ditujukan terutama untuk programmer atau pengembang program.
4. `__str__()` digunakan untuk menghasilkan teks yang mudah dibaca pengguna.
5. Jika class memiliki kedua method, `print()` akan menggunakan `__str__()`.
6. Fungsi `repr()` akan menggunakan `__repr__()`.
7. Jika `__str__()` tidak tersedia, Python akan menggunakan `__repr__()` sebagai penggantinya.

**Intinya:** `__str__()` digunakan untuk menampilkan informasi objek agar mudah dibaca manusia, sedangkan `__repr__()` digunakan untuk memberikan gambaran teknis objek agar lebih mudah dipahami oleh programmer.

---
