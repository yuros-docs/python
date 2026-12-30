---
date: 2026-12-26T14:00:00+07:00
title: "python self parameter"
group: "python"
sorts: 143
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about the self parameter in the python programming language"
---

## General

Parameter `self` adalah rujukan ke instance atau object class yang sedang aktif. Parameter ini digunakan untuk mengakses properti dan metode yang dimiliki oleh class tersebut.

Contoh penggunaan `self` untuk mengakses properti class:
```python
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

  def greet(self):
    print("Hello, my name is " + self.name)

p1 = Person("Emil", 25)
p1.greet()
```
Parameter `self` wajib ditempatkan sebagai parameter pertama pada setiap metode di dalam class.

### Mengapa Menggunakan self?
Tanpa `self`, Python tidak akan mengetahui properti milik object mana yang ingin diakses. Parameter `self` menghubungkan metode dengan object tertentu:
```python
class Person:
  def __init__(self, name):
    self.name = name

  def printname(self):
    print(self.name)

p1 = Person("Tobias")
p2 = Person("Linus")

p1.printname()
p2.printname()
```

### Nama self Tidak Harus "self"
Parameter ini sebenarnya tidak wajib bernama `self` dan dapat dinamai sesuai keinginan, selama tetap menjadi parameter pertama pada setiap metode di dalam class. Contoh berikut memakai kata `myobject` dan `abc` sebagai pengganti `self`:
```python
class Person:
  def __init__(myobject, name, age):
    myobject.name = name
    myobject.age = age

  def greet(abc):
    print("Hello, my name is " + abc.name)

p1 = Person("Emil", 36)
p1.greet()
```
Meski nama lain diperbolehkan, penggunaan nama `self` sangat disarankan karena merupakan konvensi di Python dan membuat kode lebih mudah dibaca orang lain.

### Mengakses Properti dengan self
Seluruh properti di dalam class dapat diakses menggunakan `self`:
```python
class Car:
  def __init__(self, brand, model, year):
    self.brand = brand
    self.model = model
    self.year = year

  def display_info(self):
    print(f"{self.year} {self.brand} {self.model}")

car1 = Car("Toyota", "Corolla", 2020)
car1.display_info()
```

### Memanggil Metode dengan self
Metode lain di dalam class yang sama juga dapat dipanggil menggunakan `self`:
```python
class Person:
  def __init__(self, name):
    self.name = name

  def greet(self):
    return "Hello, " + self.name

  def welcome(self):
    message = self.greet()
    print(message + "! Welcome to our website.")

p1 = Person("Tobias")
p1.welcome()
```

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `self` | Parameter pertama pada metode class yang merujuk ke object yang sedang aktif. |
| Properti instance | Data milik object tertentu yang diakses atau diubah melalui `self`, seperti `self.name`. |
| Metode instance | Fungsi di dalam class yang menerima rujukan object aktif pada parameter pertamanya. |
| Pemanggilan metode internal | Akses ke metode lain dalam class yang sama menggunakan `self.nama_metode()`. |
| Nama parameter kustom | Penamaan pengganti `self` yang tetap sah selama berada di posisi parameter pertama. |


## Example

### code snipet 1
```python
class Sepeda:
  def __init__(self, merek, kecepatan):
    self.merek = merek
    self.kecepatan = kecepatan

  def info(self):
    print(f"Sepeda {self.merek} melaju {self.kecepatan} km/jam")

s1 = Sepeda("Polygon", 20)
s2 = Sepeda("United", 15)
s1.info()
s2.info()
```
Hasil:
```text
Sepeda Polygon melaju 20 km/jam
Sepeda United melaju 15 km/jam
```
Parameter `self` memastikan setiap pemanggilan `info()` mengambil properti sesuai object `s1` atau `s2`.


### code snipet 2
```python
class Belanja:
  def __init__(self, total):
    self.total = total

  def hitung_diskon(self):
    return self.total * 0.1 if self.total >= 100000 else 0

  def tampilkan_bayar(self):
    bayar = self.total - self.hitung_diskon()
    print(f"Total bayar: Rp{int(bayar):,}")

nota = Belanja(150000)
nota.tampilkan_bayar()
```
Hasil: Total bayar: Rp135,000
Metode `tampilkan_bayar()` memanggil metode `hitung_diskon()` milik object yang sama menggunakan `self`.


### code snipet 3
```python
class Lingkaran:
  def __init__(obj, jari):
    obj.jari = jari

  def luas(this):
    return 3.14 * this.jari * this.jari

bulat = Lingkaran(10)
print(bulat.luas())
```
Hasil: 314.0
Kode tetap berjalan normal meski memakai nama `obj` dan `this` sebagai pengganti `self`, selama berada di parameter pertama.

### code snipet 4
```python
class Pemain:
  def __init__(self, nama, skor=0):
    self.nama = nama
    self.skor = skor

  def tambah_poin(self, poin):
    self.skor += poin

  def cek_status(self):
    return "Menang" if self.skor >= 100 else "Bermain"

  def laporan(self):
    print(f"{self.nama}: {self.skor} poin - {self.cek_status()}")

p = Pemain("Riko", 80)
p.tambah_poin(25)
p.laporan()
```
Hasil: Riko: 105 poin - Menang
Metode `tambah_poin()` mengubah nilai properti lewat `self`, lalu `laporan()` menggabungkannya dengan hasil dari `self.cek_status()`.


### code snipet 5
```python
class PengolahTeks:
  def __init__(self, teks):
    self.teks = teks

  def rapi(self):
    self.teks = self.teks.strip()
    return self

  def huruf_besar(self):
    self.teks = self.teks.upper()
    return self

hasil = PengolahTeks("  python  ").rapi().huruf_besar()
print(hasil.teks)
```
Hasil: PYTHON
Mengembalikan `self` dari setiap metode memungkinkan beberapa metode dipanggil secara berantai pada satu object.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `self` & Metode Class | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Parameter `self`, nama parameter kustom, pemanggilan metode internal, *method chaining*, serta seluruh contoh pada bagian `General` dan `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Penggunaan `self` (termasuk nama pengganti dan pemanggilan metode internal) didukung penuh, tetapi contoh `Car` pada bagian `General` serta `code snipet` 1, 2, dan 4 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError* (pemisah ribuan `:,` pada `code snipet` 2 baru didukung mulai Python 3.1). |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Parameter `self` dan mekanisme metode class sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia, pemisah ribuan `:,` pada `.format()` baru tersedia di Python 2.7, dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python self parameter*. https://www.w3schools.com/python/python_class_self.asp
