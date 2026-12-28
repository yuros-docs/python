---
date: 2026-12-28 09:00:00 +0700
title: "Class Properties – Code Challenge"
group: Python
sorts: 1
terms: "programming, Python, Class Properties"
owner: "Nadine Aryani Sastra_1251170121_3B"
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

```text
A
B
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: Class Properties.
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Class Properties |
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

# MATERI (1) Challenge: Class Properties

Uji pemahaman tentang properti class dengan menyelesaikan tantangan pemrograman berikut.

## Instruksi

1. Buat class bernama `Student` dengan metode `__init__` yang menerima parameter `name` dan `grade`, kemudian simpan keduanya sebagai properti.
2. Buat objek `s1` dengan nama `"Anna"` dan nilai `"A"`.
3. Cetak nilai (`grade`) dari objek `s1`.
4. Ubah nilai (`grade`) dari `s1` menjadi `"B"`.
5. Cetak kembali nilai yang sudah diperbarui.

## Jawaban Kode Python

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

## Output

```text
A
B
```

## Penjelasan

| Kode | Keterangan |
|---|---|
| `class Student:` | Membuat class Student. |
| `__init__()` | Metode konstruktor untuk menginisialisasi objek. |
| `self.name = name` | Menyimpan nama mahasiswa. |
| `self.grade = grade` | Menyimpan nilai mahasiswa. |
| `s1 = Student("Anna", "A")` | Membuat objek s1. |
| `print(s1.grade)` | Menampilkan nilai A. |
| `s1.grade = "B"` | Mengubah nilai menjadi B. |
| `print(s1.grade)` | Menampilkan nilai terbaru, yaitu B. |
