---
date: 2026-12-26T016:00:00+07:00
title: "python class properties"
group: "python"
sorts: 145
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about class properties in the python programming language"
---

## General

Properti adalah variabel yang dimiliki oleh sebuah class untuk menyimpan data bagi setiap object yang dibuat dari class tersebut.
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

p1 = Person("Emil", 36)

print(p1.name)
print(p1.age)
```

### Mengakses Properti
Properti milik object dapat diakses menggunakan notasi tanda titik:
```python
class Car:
  def __init__(self, brand, model):
    self.brand = brand
    self.model = model

car1 = Car("Toyota", "Corolla")

print(car1.brand)
print(car1.model)
```

### Mengubah Properti
Nilai properti pada sebuah object dapat diubah secara langsung:
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

p1 = Person("Tobias", 25)
print(p1.age)

p1.age = 26
print(p1.age)
```

### Menghapus Properti
Properti pada object dapat dihapus menggunakan kata kunci `del`:
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

p1 = Person("Linus", 30)

del p1.age

print(p1.name) # This works
# print(p1.age) # This would cause an error
```

### Properti Class vs Properti Object
Properti yang didefinisikan di dalam `__init__()` dimiliki oleh masing-masing object dan disebut properti instance. Properti yang didefinisikan di luar metode dimiliki oleh class itu sendiri dan disebut properti class, sehingga nilainya dibagi bersama oleh semua object:
```python
class Person:
  species = "Human" # Class property

  def __init__(self, name):
    self.name = name # Instance property

p1 = Person("Emil")
p2 = Person("Tobias")

print(p1.name)
print(p2.name)
print(p1.species)
print(p2.species)
```

### Mengubah Properti Class
Saat nilai properti class diubah melalui nama class, perubahan tersebut berlaku untuk seluruh object:
```python
class Person:
  lastname = ""

  def __init__(self, name):
    self.name = name

p1 = Person("Linus")
p2 = Person("Emil")

Person.lastname = "Refsnes"

print(p1.lastname)
print(p2.lastname)
```

### Menambahkan Properti Baru
Properti baru dapat ditambahkan langsung ke object yang sudah ada:
```python
class Person:
  def __init__(self, name):
    self.name = name

p1 = Person("Tobias")

p1.age = 25
p1.city = "Oslo"

print(p1.name)
print(p1.age)
print(p1.city)
```

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| Properti instance | Variabel di dalam `__init__()` yang menyimpan data riêng untuk masing-masing object. |
| Properti class | Variabel di luar metode yang dimiliki class dan digunakan bersama oleh seluruh object. |
| Tanda titik `.` | Notasi untuk mengakses, mengubah, atau menambahkan properti pada object maupun class. |
| `del` | Kata kunci untuk menghapus properti tertentu dari sebuah object. |
| `NamaClass.properti` | Cara mengubah nilai properti class agar berlaku pada semua object. |


## Example

### code snipet 1
```python
class Laptop:
  def __init__(self, merek, ram):
    self.merek = merek
    self.ram = ram

lp = Laptop("Asus", 8)
lp.ram = 16
print(f"Laptop {lp.merek} sekarang memiliki RAM {lp.ram} GB")
```
Hasil: Laptop Asus sekarang memiliki RAM 16 GB
Nilai properti `ram` pada object `lp` diubah langsung dari `8` menjadi `16` menggunakan notasi titik.


### code snipet 2
```python
class Kamar:
  def __init__(self, nomor, catatan):
    self.nomor = nomor
    self.catatan = catatan

k1 = Kamar(102, "Minta bantal tambahan")
del k1.catatan
print(f"Kamar nomor {k1.nomor}")
try:
  print(k1.catatan)
except AttributeError:
  print("Properti catatan sudah dihapus")
```
Hasil:
```text
Kamar nomor 102
Properti catatan sudah dihapus
```
Setelah properti `catatan` dihapus dengan `del`, percobaan untuk membacanya kembali memicu `AttributeError`.


### code snipet 3
```python
class Member:
  toko = "Toko Maju"

  def __init__(self, nama):
    self.nama = nama

m1 = Member("Tari")
m2 = Member("Hendra")
Member.toko = "Toko Maju Bersama"

print(f"{m1.nama} - {m1.toko}")
print(f"{m2.nama} - {m2.toko}")
```
Hasil:
```text
Tari - Toko Maju Bersama
Hendra - Toko Maju Bersama
```
Perubahan properti class `Member.toko` otomatis terlihat pada object `m1` maupun `m2`.

### code snipet 4
```python
class Kamera:
  def __init__(self, merek):
    self.merek = merek

cam1 = Kamera("Canon")
cam2 = Kamera("Sony")
cam1.lensa = "50mm"

print(cam1.merek, cam1.lensa)
print(cam2.merek)
```
Hasil:
```text
Canon 50mm
Sony
```
Properti baru `lensa` hanya ditambahkan ke object `cam1` sehingga tidak dimiliki oleh `cam2`.


### code snipet 5
```python
class Tiket:
  mata_uang = "IDR"

  def __init__(self, tujuan, harga):
    self.tujuan = tujuan
    self.harga = harga

t1 = Tiket("Surabaya", 350000)
t2 = Tiket("Singapura", 120)
t2.mata_uang = "SGD"

print(f"{t1.tujuan}: {t1.mata_uang} {t1.harga}")
print(f"{t2.tujuan}: {t2.mata_uang} {t2.harga}")
print(Tiket.mata_uang)
```
Hasil:
```text
Surabaya: IDR 350000
Singapura: SGD 120
IDR
```
Mengubah `mata_uang` lewat object `t2` hanya membuat properti instance baru pada `t2`, sedangkan nilai `Tiket.mata_uang` dan `t1.mata_uang` tetap `"IDR"`.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan Properti Class/Instance & `del` | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Properti class dan instance, akses notasi titik, perubahan dan penambahan properti, penghapusan dengan `del`, serta seluruh contoh pada bagian `General` dan `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Seluruh pengelolaan properti class dan instance didukung penuh, tetapi `code snipet` 1, 2, 3, dan 5 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError*. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Fitur properti class, instance, dan `del` sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia, pemanggilan `print(cam1.merek, cam1.lensa)` pada `code snipet` 4 mencetak *tuple* tanpa `from __future__ import print_function`, dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python class properties*. https://www.w3schools.com/python/python_class_properties.asp
