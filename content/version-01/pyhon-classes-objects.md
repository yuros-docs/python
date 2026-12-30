---
date: 2026-12-26T10:15:00+07:00
title: "python classes/objects"
group: "python"
sorts: 139
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about classes and objects in the python programming language"
---

## General

Python adalah bahasa pemrograman berorientasi objek. Hampir semua hal di Python merupakan object beserta properti dan metodenya. Class berfungsi seperti konstruktor object atau cetak biru untuk membuat object.

### Membuat Class
Untuk membuat sebuah class, gunakan kata kunci `class`. Contoh berikut membuat class bernama `MyClass` dengan properti bernama `x`:
```python
class MyClass:
  x = 5
```

### Membuat Object
Class `MyClass` sekarang dapat digunakan untuk membuat object. Contoh berikut membuat object bernama `p1` lalu mencetak nilai `x`:
```python
p1 = MyClass()
print(p1.x)
```
Tanda titik digunakan untuk mengakses properti yang dimiliki oleh object.

### Menghapus Object
Object dapat dihapus menggunakan kata kunci `del`:
```python
del p1
```

### Banyak Object
Satu class yang sama dapat digunakan untuk membuat banyak object sekaligus. Contoh berikut membuat tiga object dari class `MyClass`:
```python
p1 = MyClass()
p2 = MyClass()
p3 = MyClass()

print(p1.x)
print(p2.x)
print(p3.x)
```

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `class` | Kata kunci untuk membuat definisi atau cetak biru object. |
| Object | Instance nyata yang dibuat dari sebuah class. |
| Properti | Variabel yang tersimpan di dalam class atau object untuk menyimpan data. |
| Tanda titik `.` | Operator untuk mengakses properti atau metode milik object. |
| `del` | Kata kunci untuk menghapus object yang sudah dibuat. |


## Example

### code snipet 1
```python
class Buku:
  judul = "Bumi"
  tahun = 2014

buku1 = Buku()
print(buku1.judul)
print(buku1.tahun)
```
Hasil:
```text
Bumi
2014
```
Properti di dalam class `Buku` dapat langsung diakses melalui object `buku1` menggunakan tanda titik.


### code snipet 2
```python
class Mobil:
  warna = "Putih"

m1 = Mobil()
m2 = Mobil()
m2.warna = "Hitam"

print(m1.warna)
print(m2.warna)
```
Hasil:
```text
Putih
Hitam
```
Mengubah nilai properti pada `m2` tidak memengaruhi nilai `warna` milik `m1` maupun nilai awal di class `Mobil`.


### code snipet 3
```python
class Siswa:
  nama = "Andi"

s1 = Siswa()
print(s1.nama)
del s1

try:
  print(s1.nama)
except NameError:
  print("Object s1 sudah dihapus")
```
Hasil:
```text
Andi
Object s1 sudah dihapus
```
Kata kunci `del` menghapus object `s1` sehingga pemanggilan berikutnya memicu `NameError`.

### code snipet 4
```python
class Kota:
  pass

k1 = Kota()
k1.nama = "Bandung"
k2 = Kota()
k2.nama = "Yogyakarta"

print(f"Kota 1: {k1.nama}")
print(f"Kota 2: {k2.nama}")
```
Hasil:
```text
Kota 1: Bandung
Kota 2: Yogyakarta
```
Class kosong dengan `pass` tetap bisa dipakai untuk membuat beberapa object dengan properti berbeda.


### code snipet 5
```python
class Produk:
  pajak = 0.11

p1 = Produk()
p2 = Produk()
Produk.pajak = 0.12

print(p1.pajak)
print(p2.pajak)
```
Hasil:
```text
0.12
0.12
```
Karena `p1` dan `p2` belum menimpa nilai `pajak` sendiri, perubahan pada class `Produk` ikut berlaku pada keduanya.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `class` & `del` | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Pembuatan class, object, kata kunci `del`, serta seluruh contoh pada bagian `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Fitur `class`, object, dan `del` didukung penuh, tetapi `code snipet` 4 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError*. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Fitur `class`, object, dan `del` sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python classes/objects*. https://www.w3schools.com/python/python_classes.asp
