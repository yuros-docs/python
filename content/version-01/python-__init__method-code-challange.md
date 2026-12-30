---
date: 2026-12-26T013:00:00+07:00
title: "python challenges __init__ method"
group: "python"
sorts: 142
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about the __init__ method code challenge in the python programming language"
---

## General

Metode `__init__()` selalu dijalankan secara otomatis setiap kali object baru dibuat dari sebuah class. Melalui metode ini, parameter yang diterima dapat langsung disimpan sebagai properti object menggunakan `self`, lalu dimanfaatkan oleh metode lain di dalam class tersebut. Halaman *Challenge: `__init__` Method* ini menguji pemahaman pembuatan class, `__init__()`, properti, metode, serta pembuatan dan pemanggilan object.

### Penyelesaian Tantangan
Instruksi tantangan:
1. Buat class bernama `Dog`.
2. Tambahkan metode `__init__` dengan parameter `name` dan `age`, lalu simpan keduanya sebagai properti menggunakan `self`.
3. Tambahkan metode bernama `bark` yang mencetak nama anjing diikuti `" says Woof!"`.
4. Buat object `d1` dari class `Dog` dengan nama `"Buddy"` dan umur `3`.
5. Panggil metode `bark` pada `d1`.
```python
# Create the Dog class
class Dog:
  def __init__(self, name, age):
    self.name = name
    self.age = age

  def bark(self):
    print(self.name + " says Woof!")

# Create an object
d1 = Dog("Buddy", 3)

# Call the bark method
d1.bark()
```
Hasil: Buddy says Woof!

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `class` | Kata kunci untuk mendefinisikan cetak biru suatu object. |
| `__init__()` | Metode bawaan class yang otomatis dijalankan saat object dibuat. |
| `self` | Rujukan ke object yang sedang aktif untuk menyimpan atau membaca propertinya. |
| Properti | Variabel milik object yang disimpan melalui `self`, misalnya `self.name` dan `self.age`. |
| Metode | Fungsi di dalam class yang menjalankan aksi tertentu pada object, misalnya `bark()`. |
| Object | Instance yang dibuat dari sebuah class, misalnya `d1`. |


## Example

### code snipet 1
```python
class Ponsel:
  def __init__(self, merek, baterai=100):
    self.merek = merek
    self.baterai = baterai

  def cek_baterai(self):
    print(f"Baterai {self.merek}: {self.baterai}%")

hp1 = Ponsel("Xiaomi")
hp2 = Ponsel("Samsung", 75)
hp1.cek_baterai()
hp2.cek_baterai()
```
Hasil:
```text
Baterai Xiaomi: 100%
Baterai Samsung: 75%
```
Nilai bawaan `baterai=100` otomatis dipakai oleh `hp1`, sedangkan `hp2` menggunakan nilai `75`.


### code snipet 2
```python
class Tanaman:
  def __init__(self, jenis, tinggi_cm):
    self.jenis = jenis
    self.tinggi_cm = tinggi_cm

  def siram(self, tambahan):
    self.tinggi_cm += tambahan
    print(f"Tinggi {self.jenis} sekarang {self.tinggi_cm} cm")

mawar = Tanaman("Mawar", 20)
mawar.siram(3)
mawar.siram(5)
```
Hasil:
```text
Tinggi Mawar sekarang 23 cm
Tinggi Mawar sekarang 28 cm
```
Setiap kali metode `siram()` dipanggil, nilai properti `tinggi_cm` pada object ikut bertambah.


### code snipet 3
```python
class Pesanan:
  def __init__(self, menu, jumlah, harga_satuan):
    self.menu = menu
    self.jumlah = jumlah
    self.harga_satuan = harga_satuan

  def hitung_total(self):
    return self.jumlah * self.harga_satuan

p1 = Pesanan("Kopi Susu", 2, 18000)
print(f"Total {p1.menu}: Rp{p1.hitung_total():,}")
```
Hasil: Total Kopi Susu: Rp36,000
Metode `hitung_total()` mengalikan properti yang sudah tersimpan di `__init__()` lalu mengembalikan hasilnya.

### code snipet 4
```python
class Pelari:
  def __init__(self, nama):
    self.nama = nama
    self.catatan_km = []

  def tambah_lari(self, km):
    self.catatan_km.append(km)

  def total_jarak(self):
    return sum(self.catatan_km)

andi = Pelari("Andi")
andi.tambah_lari(5)
andi.tambah_lari(3.5)
print(f"Total lari {andi.nama}: {andi.total_jarak()} km")
```
Hasil: Total lari Andi: 8.5 km
List kosong `catatan_km` dibuat di dalam `__init__()` agar setiap object memiliki daftar catatannya sendiri.


### code snipet 5
```python
class Lift:
  def __init__(self, lantai_awal=1):
    self.lantai = lantai_awal

  def pindah_ke(self, tujuan):
    print(f"Lift bergerak dari lantai {self.lantai} ke lantai {tujuan}")
    self.lantai = tujuan

lift_a = Lift()
lift_a.pindah_ke(4)
lift_a.pindah_ke(2)
```
Hasil:
```text
Lift bergerak dari lantai 1 ke lantai 4
Lift bergerak dari lantai 4 ke lantai 2
```
Properti `lantai` diperbarui di akhir metode sehingga panggilan berikutnya mengetahui posisi terakhir lift.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `class`, `__init__()` & `self` | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Pembuatan class, metode `__init__()`, parameter `self`, nilai bawaan, metode object, kode penyelesaian tantangan, serta seluruh contoh pada bagian `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Seluruh fitur class, `__init__()`, `self`, dan kode penyelesaian tantangan didukung penuh, tetapi `code snipet` 1–5 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError* (pemisah ribuan `:,` pada `code snipet` 3 baru didukung mulai Python 3.1). |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Fitur class, `__init__()`, dan `self` sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python lokal yang terpasang, atau dapat dijalankan langsung melalui editor interaktif di browser. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python \_\_init\_\_ method code challenge*. https://www.w3schools.com/python/python_challenges_classes_basics.asp
