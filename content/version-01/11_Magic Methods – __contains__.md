---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __contains__"
group: Python
sorts: 11
terms: "Python, Magic Methods, __contains__"
owner: "Nadine Aryani Sastra"
description: "Dokumentasi Python __contains__() Method untuk mengatur pemeriksaan operator in pada objek buatan sendiri."
---

# Magic Methods – __contains__

## General

`__contains__()` merupakan salah satu Magic Method dalam Python yang mengatur pemeriksaan operator `in` pada objek buatan sendiri (*custom object*).

Method ini memungkinkan kita menentukan cara Python memeriksa apakah suatu nilai terdapat di dalam objek. Pada contoh W3Schools, method ini digunakan untuk memeriksa apakah nama seseorang terdapat dalam daftar karyawan sebuah perusahaan.

## Attribute

- **Nama method:** `__contains__()`
- **Kategori:** Magic Methods atau Dunder Methods.
- **Operator yang dikendalikan:** `in`.
- **Parameter:** `self` dan parameter nilai yang ingin diperiksa, pada contoh diberi nama `name`.
- **Fungsi:** Memeriksa apakah nilai yang diberikan terdapat di dalam data objek.
- **Hasil:** Mengembalikan nilai pemeriksaan, yaitu `True` atau `False`.

## Example

### 1. Contoh penggunaan `__contains__()`

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

    def __contains__(self, name):
        return name in self.employees

c1 = Company(["Emil", "Tobias", "Linus"])

print("Emil" in c1)
```

**Output:**

```text
True
```

**Penjelasan kode:**

1. `class Company:` membuat class bernama `Company`.
2. `__init__(self, employees)` merupakan method inisialisasi yang menerima data karyawan.
3. `self.employees = employees` menyimpan daftar karyawan ke dalam atribut `employees`.
4. `__contains__(self, name)` mendefinisikan cara operator `in` melakukan pemeriksaan pada objek `Company`.
5. `return name in self.employees` memeriksa apakah nilai `name` terdapat di dalam daftar karyawan.
6. `c1 = Company(["Emil", "Tobias", "Linus"])` membuat objek `c1` dengan tiga nama karyawan.
7. `print("Emil" in c1)` memeriksa apakah nama `"Emil"` terdapat di dalam objek `c1`.

Hasilnya adalah `True` karena `"Emil"` terdapat di dalam daftar karyawan.

### 2. Contoh tanpa `__contains__()`

Menurut materi W3Schools, penggunaan operator `in` pada objek buatan sendiri tanpa mendefinisikan `__contains__()` seperti contoh berikut akan menghasilkan error.

```python
class Company:
    def __init__(self, employees):
        self.employees = employees

c1 = Company(["Emil", "Tobias", "Linus"])

print("Emil" in c1)
```

Pada contoh tersebut, class `Company` belum mendefinisikan cara operator `in` memeriksa objeknya.

### 3. Latihan

**Pertanyaan:** Which operator does `__contains__()` control?

Pilihan jawaban:

1. `in`
2. `==`
3. `+`

**Jawaban:** `in`.

**Penjelasan:** `__contains__()` mengatur pemeriksaan yang dilakukan oleh operator `in` pada objek buatan sendiri.

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Oleh karena itu, tidak terdapat informasi keamanan atau privasi tambahan yang dapat dijelaskan berdasarkan materi tersebut.

## Technical Summary

- `__contains__()` adalah Magic Method dalam Python.
- Method ini mengatur pemeriksaan operator `in` pada objek buatan sendiri.
- Pada contoh, class `Company` memiliki atribut `employees` yang menyimpan daftar nama karyawan.
- Method `__contains__()` memeriksa apakah nama yang dicari terdapat dalam daftar tersebut.
- Jika nama ditemukan, hasil pemeriksaan pada contoh adalah `True`.
- Tanpa method tersebut, penggunaan operator `in` pada objek `Company` seperti contoh W3Schools akan menghasilkan error.

## Specifications

| Aspek | Keterangan |
|---|---|
| Nama method | `__contains__()` |
| Jenis | Magic Method / Dunder Method |
| Operator | `in` |
| Parameter contoh | `self`, `name` |
| Data yang diperiksa | `self.employees` |
| Tujuan | Memeriksa keberadaan nilai di dalam objek |
| Hasil pemeriksaan | `True` atau `False` |
| Class pada contoh | `Company` |

## Compatibility

Materi sumber tidak mencantumkan versi Python atau informasi kompatibilitas secara khusus. Dengan demikian, versi kompatibilitas tidak ditentukan dalam dokumen ini.

## Reference (APA Style)

W3Schools. (n.d.). *Python __contains__() method*. https://www.w3schools.com/python/ref_keyword_in.asp
