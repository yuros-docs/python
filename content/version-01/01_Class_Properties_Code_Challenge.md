---
date: 2026-12-28T09:00:00+07:00
title: "Class Properties – Code Challenge"
group: Python
sorts: 1
terms: "programming, Python, Class Properties"
owner: "Nadine Aryani Sastra_125117012_3b"
description: "Materi ini membahas properti (data/atribut) yang disimpan pada objek Python. Tantangan menggunakan class `Student` dengan properti `name` dan `grade`, lalu membaca serta mengubah nilai `grade`."
---

# Class Properties – Code Challenge

## General

Materi ini membahas properti (data/atribut) yang disimpan pada objek Python. Tantangan menggunakan class `Student` dengan properti `name` dan `grade`, lalu membaca serta mengubah nilai `grade`.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- Properti dibuat dan disimpan melalui `self`, misalnya `self.name` dan `self.grade`.
- Nilai properti dapat dibaca melalui objek, misalnya `s1.grade`.
- Nilai properti dapat diperbarui melalui penugasan, misalnya `s1.grade = "B"`.


## Example

Contoh kode yang terdapat pada materi sumber:

### Code Snippet 1: Mengubah atribut `grade` pada class `Student`

```python
# Membuat class Student
class Student:
    def __init__(self, name, grade):
        self.name = name
        self.grade = grade


# Membuat objek
s1 = Student("Anna", "A")

# Mencetak nilai
print(s1.grade)

# Mengubah nilai
s1.grade = "B"

# Mencetak nilai yang diperbarui
print(s1.grade)
```

**Output:**

```text
A
B
```

### Code Snippet 2: Mengubah atribut `nama` pada class `Mahasiswa`

```python
class Mahasiswa:
    def __init__(self, nama, jurusan):
        self.nama = nama
        self.jurusan = jurusan


m1 = Mahasiswa("Nadine", "Ilmu Perpustakaan")

print(m1.nama)

m1.nama = "Alya"

print(m1.nama)
```

**Output:**

```text
Nadine
Alya
```

### Code Snippet 3: Mengubah atribut `harga` pada class `Barang`

```python
class Barang:
    def __init__(self, nama, harga):
        self.nama = nama
        self.harga = harga


b1 = Barang("Laptop", 5000000)

print(b1.harga)

b1.harga = 4500000

print(b1.harga)
```

**Output:**

```text
5000000
4500000
```

### Code Snippet 4: Mengubah atribut `umur` pada class `Person`

```python
class Person:
    def __init__(self, nama, umur):
        self.nama = nama
        self.umur = umur


p1 = Person("Andi", 20)

print(p1.umur)

p1.umur = 21

print(p1.umur)
```

**Output:**

```text
20
21
```

### Code Snippet 5: Mengubah atribut `jurusan` pada class `Mahasiswa`

```python
class Mahasiswa:
    def __init__(self, nama, jurusan):
        self.nama = nama
        self.jurusan = jurusan


m1 = Mahasiswa("Nadine", "Ilmu Perpustakaan")

print(m1.jurusan)

m1.jurusan = "Sistem Informasi"

print(m1.jurusan)
```

**Output:**

```text
Ilmu Perpustakaan
Sistem Informasi
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: Class Properties.
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Class Properties |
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


