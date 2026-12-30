---
date: 2026-12-28T09:00:00+07:00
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
5
```
class Gudang:
    def __init__(self, barang):
        self.barang = barang

    def __len__(self):
        return len(self.barang)

gudang_a = Gudang([
    "Laptop",
    "Mouse",
    "Keyboard",
    "Monitor",
    "Printer"
])

print(len(gudang_a))
output 5
## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: __len__().
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | __len__() |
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
---
