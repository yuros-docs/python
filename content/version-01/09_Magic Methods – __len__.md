---
date: 2026-12-28 09:00:00+0700
title: "Magic Methods – __len__"
group: Python
sorts: 9
terms: "programming, Python, __len__()"
owner: "Nadine Aryani Sastra"
description: "Method `__len__()` menentukan nilai panjang atau jumlah elemen yang dikembalikan ketika fungsi bawaan `len()` digunakan pada objek."
---

# Magic Methods – __len__

## General

Method `__len__()` menentukan nilai panjang atau jumlah elemen yang dikembalikan ketika fungsi bawaan `len()` digunakan pada objek.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Dipanggil oleh `len(obj)`.
- Dapat menghitung jumlah item pada atribut koleksi, misalnya list lagu.
- Hasil `__len__()` harus berupa bilangan bulat non-negatif.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
nama = "Nadine"
print(len(nama))
```

```text
6
```

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

    def __len__(self):
        return len(self.employees)

c1 = Company(["Emil", "Tobias", "Linus"])

print(len(c1))
```

```python
def __len__(self):
    return len(self.employees)
```

```text
3
```

```python
print(len(c1))
```

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

c1 = Company(["Emil", "Tobias", "Linus"])

print(len(c1))
```

```python
def __len__(self):
    return len(self.employees)
```

```python
class Kelas:
    def __init__(self, mahasiswa):
        self.mahasiswa = mahasiswa

    def __len__(self):
        return len(self.mahasiswa)

kelas_a = Kelas(["Nadine", "Alya", "Putri", "Salsa"])

print(len(kelas_a))
```

```text
4
```

```python
class Perpustakaan:
    def __init__(self, buku):
        self.buku = buku

    def __len__(self):
        return len(self.buku)

perpus = Perpustakaan([
    "Laskar Pelangi",
    "Bumi Manusia",
    "Negeri 5 Menara",
    "Laut Bercerita"
])

print(len(perpus))
```

```text
4
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __len__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __len__() |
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

# MATERI KE (9) PYTHON __len__() METHOD
## Terjemahan dan Penjelasan Materi W3Schools

Materi ini membahas tentang `__len__()` Method dalam bahasa pemrograman Python. Method ini merupakan salah satu Magic Methods yang digunakan untuk menentukan jumlah atau panjang dari suatu objek ketika menggunakan fungsi bawaan `len()`.

---

# 1. The __len__() Method (Method __len__)

## A. Terjemahan

Method `__len__()` mengatur nilai yang akan dikembalikan oleh fungsi bawaan `len()` ketika digunakan pada suatu objek.

## B. Penjelasan

`__len__()` adalah Magic Method yang digunakan untuk menentukan jumlah atau panjang dari suatu objek.

Biasanya, fungsi `len()` digunakan untuk menghitung jumlah data dalam:
- String (teks).
- List (daftar).
- Tuple.
- Dictionary.

Contoh:

```python
nama = "Nadine"
print(len(nama))
```

Output:

```text
6
```

Hasilnya adalah 6 karena kata "Nadine" terdiri dari enam karakter.

Namun, bagaimana jika kita ingin menggunakan fungsi `len()` pada objek dari class yang kita buat sendiri?

Kita dapat menggunakan `__len__()` untuk menentukan apa yang harus dihitung oleh Python.

---

# 2. Contoh Penggunaan __len__()

## A. Terjemahan Soal

Return the number of employees in a Company.

Artinya:

Kembalikan jumlah karyawan yang ada di dalam sebuah perusahaan.

## B. Contoh Kode dari W3Schools

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

    def __len__(self):
        return len(self.employees)

c1 = Company(["Emil", "Tobias", "Linus"])

print(len(c1))
```

## C. Penjelasan Kode Per Baris

| Kode | Penjelasan |
|---|---|
| `class Company:` | Membuat class bernama Company. |
| `def __init__(self, employees):` | Membuat method untuk menerima data karyawan. |
| `self.employees = employees` | Menyimpan daftar karyawan ke dalam objek. |
| `def __len__(self):` | Membuat Magic Method untuk menentukan panjang atau jumlah data objek. |
| `return len(self.employees)` | Mengembalikan jumlah karyawan yang ada di dalam daftar. |
| `c1 = Company([...])` | Membuat objek perusahaan dengan tiga orang karyawan. |
| `print(len(c1))` | Menampilkan jumlah karyawan dalam objek perusahaan. |

## D. Penjelasan Bagian Penting

Perhatikan kode berikut:

```python
def __len__(self):
    return len(self.employees)
```

Penjelasannya:

- `__len__()` merupakan method khusus untuk menentukan panjang objek.
- `self.employees` adalah daftar karyawan yang tersimpan dalam objek.
- `len(self.employees)` digunakan untuk menghitung jumlah karyawan.
- `return` mengembalikan hasil perhitungan tersebut.

Pada contoh ini, terdapat tiga nama karyawan:

1. Emil
2. Tobias
3. Linus

Jadi, jumlah karyawannya adalah 3.

## E. Output

```text
3
```

## F. Penjelasan Hasil

Mengapa hasilnya 3?

Karena objek perusahaan `c1` memiliki tiga orang karyawan yang tersimpan dalam sebuah list.

Ketika program menjalankan:

```python
print(len(c1))
```

Python akan memanggil method `__len__()` yang sudah dibuat dalam class Company.

Kemudian, Python menghitung jumlah data karyawan dan menghasilkan angka 3.

---

# 3. Note (Catatan Penting dari W3Schools)

## A. Terjemahan

Tanpa menggunakan `__len__()`, pemanggilan `len(c1)` akan menghasilkan `TypeError`, karena Python tidak mengetahui apa arti "panjang" atau "jumlah" dari sebuah objek Company.

## B. Penjelasan

Python secara bawaan tidak mengetahui bagaimana cara menghitung panjang objek dari class buatan sendiri.

Contohnya:

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

c1 = Company(["Emil", "Tobias", "Linus"])

print(len(c1))
```

Kode tersebut akan menghasilkan error karena class Company belum memiliki aturan untuk menentukan panjang objek.

Untuk mengatasinya, kita perlu menambahkan method `__len__()`.

Contohnya:

```python
def __len__(self):
    return len(self.employees)
```

Dengan begitu, Python mengetahui bahwa panjang objek Company dihitung berdasarkan jumlah karyawannya.

---

# 4. Contoh Tambahan

## A. Menghitung Jumlah Mahasiswa

Berikut contoh penggunaan `__len__()` untuk menghitung jumlah mahasiswa dalam sebuah kelas.

```python
class Kelas:
    def __init__(self, mahasiswa):
        self.mahasiswa = mahasiswa

    def __len__(self):
        return len(self.mahasiswa)

kelas_a = Kelas(["Nadine", "Alya", "Putri", "Salsa"])

print(len(kelas_a))
```

## B. Output

```text
4
```

## C. Penjelasan

Program tersebut membuat class bernama Kelas yang memiliki daftar mahasiswa.

Terdapat empat mahasiswa:
1. Nadine
2. Alya
3. Putri
4. Salsa

Method `__len__()` digunakan untuk menghitung jumlah mahasiswa yang ada di dalam daftar.

Karena jumlah mahasiswa adalah empat, hasil akhirnya adalah 4.

---

# 5. Contoh Menghitung Jumlah Buku di Perpustakaan

Contoh berikut menggunakan konsep yang sama dalam bidang Ilmu Perpustakaan.

```python
class Perpustakaan:
    def __init__(self, buku):
        self.buku = buku

    def __len__(self):
        return len(self.buku)

perpus = Perpustakaan([
    "Laskar Pelangi",
    "Bumi Manusia",
    "Negeri 5 Menara",
    "Laut Bercerita"
])

print(len(perpus))
```

## Output

```text
4
```

## Penjelasan

Program tersebut membuat class Perpustakaan yang menyimpan daftar koleksi buku.

Terdapat empat judul buku dalam daftar.

Ketika fungsi `len(perpus)` dijalankan, Python akan memanggil `__len__()` untuk menghitung jumlah koleksi buku.

Hasilnya adalah 4 karena terdapat empat judul buku.

---

# 6. Perbedaan len() dan __len__()

| Istilah | Fungsi |
|---|---|
| `len()` | Fungsi bawaan Python untuk menghitung panjang atau jumlah data. |
| `__len__()` | Magic Method yang mengatur hasil fungsi `len()` pada objek buatan sendiri. |
| `self` | Menunjukkan objek yang sedang digunakan. |
| `return` | Mengembalikan hasil perhitungan. |
| `TypeError` | Kesalahan ketika operasi tidak sesuai dengan tipe atau objek yang digunakan. |

**Catatan:** `len()` adalah fungsi yang dipanggil oleh programmer, sedangkan `__len__()` adalah method khusus yang menentukan hasil fungsi tersebut untuk objek dari class buatan sendiri.

---

# 7. Ringkasan Istilah Penting

| Istilah | Arti dalam Bahasa Indonesia |
|---|---|
| `__len__()` | Method khusus untuk menentukan panjang atau jumlah objek. |
| `len()` | Fungsi untuk menghitung panjang atau jumlah data. |
| Magic Methods | Method khusus dalam Python. |
| Object | Objek yang dibuat dari class. |
| Class | Cetakan atau rancangan untuk membuat objek. |
| Employees | Karyawan. |
| Company | Perusahaan. |
| List | Tipe data yang menyimpan kumpulan data. |
| `self` | Menunjukkan objek yang sedang digunakan. |
| `return` | Mengembalikan nilai dari sebuah method. |
| `TypeError` | Kesalahan akibat operasi yang tidak sesuai. |

---

# 8. Kesimpulan Akhir

Berdasarkan materi Python `__len__()` Method dari W3Schools, dapat disimpulkan bahwa:

1. `__len__()` merupakan salah satu Magic Method dalam Python.
2. Method ini digunakan untuk menentukan panjang atau jumlah suatu objek.
3. `__len__()` mengatur nilai yang dikembalikan oleh fungsi bawaan `len()`.
4. Method ini dapat digunakan pada objek dari class yang kita buat sendiri.
5. Tanpa `__len__()`, Python tidak mengetahui cara menghitung panjang objek buatan sendiri.
6. Pada contoh W3Schools, method ini digunakan untuk menghitung jumlah karyawan dalam perusahaan.
7. Hasil dari `__len__()` harus berupa bilangan bulat nonnegatif (integer).

**Intinya:** `__len__()` digunakan agar objek dari class buatan sendiri dapat dihitung jumlah atau panjang datanya menggunakan fungsi `len()`.

---
