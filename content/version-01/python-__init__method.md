---
date: 2026-12-26T12:00:00+07:00
title: "python __init__ method"
group: "python"
sorts: 141
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about the __init__ method in the python programming language"
---

## General

Semua class di Python memiliki metode bawaan bernama `__init__()` yang selalu dijalankan saat class mulai diinisiasi. Metode ini digunakan untuk memberikan nilai pada properti object atau menjalankan operasi yang diperlukan ketika object sedang dibuat.

Contoh membuat class bernama `Person` dan menggunakan metode `__init__()` untuk mengisi nilai `name` dan `age`:
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

p1 = Person("Emil", 36)

print(p1.name)
print(p1.age)
```
Metode `__init__()` dipanggil secara otomatis setiap kali class digunakan untuk membuat object baru.

### Mengapa Menggunakan __init__()?
Tanpa metode `__init__()`, nilai properti harus diatur secara manual untuk setiap object:
```python
class Person:
  pass

p1 = Person()
p1.name = "Tobias"
p1.age = 25

print(p1.name)
print(p1.age)
```
Dengan `__init__()`, nilai awal dapat langsung diberikan pada saat object dibuat:
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

p1 = Person("Linus", 28)

print(p1.name)
print(p1.age)
```

### Nilai Bawaan pada __init__()
Parameter di dalam metode `__init__()` juga dapat diberi nilai bawaan jika argumennya tidak diisi saat membuat object:
```python
class Person:
  def __init__(self, name, age=18):
    self.name = name
    self.age = age

p1 = Person("Emil")
p2 = Person("Tobias", 25)

print(p1.name, p1.age)
print(p2.name, p2.age)
```

### Banyak Parameter
Metode `__init__()` dapat menerima parameter sebanyak yang dibutuhkan sesuai data object:
```python
class Person:
  def __init__(self, name, age, city, country):
    self.name = name
    self.age = age
    self.city = city
    self.country = country

p1 = Person("Linus", 30, "Oslo", "Norway")

print(p1.name)
print(p1.age)
print(p1.city)
print(p1.country)
```

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `__init__()` | Metode bawaan class yang otomatis dijalankan setiap kali object baru dibuat. |
| `self` | Rujukan ke object yang sedang dibuat untuk menyimpan dan mengakses propertinya. |
| Parameter | Data yang diterima oleh `__init__()` untuk mengisi nilai awal properti object. |
| Nilai bawaan | Nilai cadangan pada parameter yang otomatis dipakai jika argumen tidak diberikan. |
| `pass` | Pernyataan kosong agar definisi class tanpa isi tidak menimbulkan error. |


## Example

### code snipet 1
```python
class Buku:
  def __init__(self, judul, penulis):
    self.judul = judul
    self.penulis = penulis

buku1 = Buku("Laskar Pelangi", "Andrea Hirata")
print(f"{buku1.judul} ditulis oleh {buku1.penulis}")
```
Hasil: Laskar Pelangi ditulis oleh Andrea Hirata
Properti `judul` dan `penulis` langsung terisi saat object `buku1` dibuat dari class `Buku`.


### code snipet 2
```python
class Produk:
  def __init__(self, nama, harga, stok=10):
    self.nama = nama
    self.harga = harga
    self.stok = stok

p1 = Produk("Pulpen", 3000)
p2 = Produk("Buku Tulis", 5000, 25)
print(p1.nama, p1.harga, p1.stok)
print(p2.nama, p2.harga, p2.stok)
```
Hasil:
```text
Pulpen 3000 10
Buku Tulis 5000 25
```
Nilai bawaan `stok=10` otomatis digunakan pada `p1`, sedangkan `p2` menimpanya dengan nilai `25`.


### code snipet 3
```python
class Persegi:
  def __init__(self, sisi):
    self.sisi = sisi
    self.luas = sisi * sisi
    self.keliling = 4 * sisi

kotak = Persegi(5)
print(f"Luas: {kotak.luas}, Keliling: {kotak.keliling}")
```
Hasil: Luas: 25, Keliling: 20
Selain menyimpan nilai, metode `__init__()` dapat langsung menghitung properti turunan saat object dibuat.

### code snipet 4
```python
class Keranjang:
  def __init__(self, pemilik):
    self.pemilik = pemilik
    self.barang = []

k1 = Keranjang("Rina")
k1.barang.append("Roti")
k1.barang.append("Susu")
print(f"Keranjang {k1.pemilik}: {k1.barang}")
```
Hasil: Keranjang Rina: ['Roti', 'Susu']
Properti `barang` dibuat sebagai list kosong baru di dalam `__init__()` tanpa perlu dikirim lewat parameter.


### code snipet 5
```python
class Mahasiswa:
  def __init__(self, nama, jurusan, semester):
    self.nama = nama
    self.jurusan = jurusan
    self.semester = semester

mhs = Mahasiswa(semester=3, nama="Budi", jurusan="Informatika")
print(f"{mhs.nama} - {mhs.jurusan}, semester {mhs.semester}")
```
Hasil: Budi - Informatika, semester 3
Argumen bernama memungkinkan nilai dimasukkan tanpa harus mengikuti urutan parameter pada `__init__()`.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `__init__()` & Parameter | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Metode `__init__()`, nilai bawaan parameter, banyak parameter, argumen bernama, `pass`, serta seluruh contoh pada bagian `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Seluruh konsep `__init__()` didukung penuh, tetapi `code snipet` 1, 3, 4, dan 5 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError*. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Metode `__init__()` sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia, pemanggilan `print(a, b)` akan mencetak *tuple* tanpa `from __future__ import print_function`, dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python \_\_init\_\_() method*. https://www.w3schools.com/python/python_class_init.asp
