---
date: 2026-12-26T11:00:00+07:00
title: "python challenges classes"
group: "python"
sorts: 140
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about classes and objects code challenge in the python programming language"
---

## General

Class di Python berfungsi sebagai cetak biru untuk membuat object yang memiliki properti dan metode sendiri. Metode `__init__()` digunakan untuk mengisi nilai awal properti saat object dibuat, sedangkan metode lain di dalam class dipakai untuk menjalankan aksi milik object tersebut. Halaman *Challenge: Classes/Objects* ini menguji pemahaman dasar dalam membuat class, menambahkan metode, membuat object, dan memanggil metode.

### Penyelesaian Tantangan
Instruksi tantangan:
1. Buat class bernama `Person`.
2. Tambahkan metode `__init__` dengan parameter `name` dan `age`.
3. Tambahkan metode bernama `greet` yang mencetak `"Hello, my name is "` diikuti nama.
4. Buat object `p1` dari class tersebut dengan nama `"John"` dan umur `36`.
5. Panggil metode `greet` pada `p1`.
```python
# Create a class
class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

  def greet(self):
    print("Hello, my name is " + self.name)

# Create an object
p1 = Person("John", 36)

# Call the greet method
p1.greet()
```
Hasil: Hello, my name is John

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `class` | Kata kunci untuk mendefinisikan class sebagai cetak biru object. |
| `__init__()` | Metode bawaan yang otomatis dijalankan saat object dibuat untuk mengisi nilai awal. |
| `self` | Rujukan ke object yang sedang aktif agar properti di dalamnya dapat diakses. |
| Metode | Fungsi di dalam class yang menjalankan aksi tertentu pada object. |
| Object | Hasil nyata yang dibuat dari sebuah class, misalnya `p1`. |
| Tanda titik `.` | Operator untuk mengakses properti atau memanggil metode milik object. |


## Example

### code snipet 1
```python
class Kucing:
  def __init__(self, nama, ras):
    self.nama = nama
    self.ras = ras

  def bersuara(self):
    print(f"{self.nama} dari ras {self.ras} berkata: Meong!")

k1 = Kucing("Milo", "Persia")
k1.bersuara()
```
Hasil: Milo dari ras Persia berkata: Meong!
Metode `bersuara()` membaca properti `nama` dan `ras` milik object `k1` melalui `self`.


### code snipet 2
```python
class Lampu:
  def __init__(self, ruangan):
    self.ruangan = ruangan
    self.nyala = False

  def tekan_saklar(self):
    self.nyala = not self.nyala
    status = "menyala" if self.nyala else "mati"
    print(f"Lampu {self.ruangan} sekarang {status}")

lampu_dapur = Lampu("dapur")
lampu_dapur.tekan_saklar()
lampu_dapur.tekan_saklar()
```
Hasil:
```text
Lampu dapur sekarang menyala
Lampu dapur sekarang mati
```
Setiap kali metode `tekan_saklar()` dipanggil, nilai boolean `nyala` pada object ikut berubah.


### code snipet 3
```python
class Karyawan:
  def __init__(self, nama, gaji_harian):
    self.nama = nama
    self.gaji_harian = gaji_harian

  def hitung_gaji(self, hari_kerja):
    total = self.gaji_harian * hari_kerja
    return f"Gaji {self.nama}: Rp{total:,}"

staf = Karyawan("Arif", 150000)
print(staf.hitung_gaji(20))
```
Hasil: Gaji Arif: Rp3,000,000
Metode di dalam class dapat menggabungkan properti object dengan parameter tambahan untuk mengembalikan hasil perhitungan.

### code snipet 4
```python
class Lagu:
  def __init__(self, judul, durasi):
    self.judul = judul
    self.durasi = durasi

  def tampilkan(self):
    print(f"{self.judul} - {self.durasi} menit")

daftar = [Lagu("Senja", 3.5), Lagu("Pagi", 4.2)]
for item in daftar:
  item.tampilkan()
```
Hasil:
```text
Senja - 3.5 menit
Pagi - 4.2 menit
```
Beberapa object dari class yang sama dapat disimpan dalam satu list lalu dipanggil metodenya secara berurutan.


### code snipet 5
```python
class Botol:
  def __init__(self, isi_ml):
    self.isi_ml = isi_ml

  def minum(self, jumlah):
    if jumlah <= self.isi_ml:
      self.isi_ml -= jumlah
      print(f"Sisa air: {self.isi_ml} ml")
    else:
      print("Air tidak cukup")

b1 = Botol(500)
b1.minum(200)
b1.minum(400)
```
Hasil:
```text
Sisa air: 300 ml
Air tidak cukup
```
Metode `minum()` memeriksa kecukupan isi terlebih dahulu sebelum mengurangi nilai properti `isi_ml`.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `class`, `__init__()` & Metode | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Pembuatan class, metode `__init__()`, pemanggilan metode, kode penyelesaian tantangan, serta seluruh contoh pada bagian `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Fitur class, `__init__()`, dan metode didukung penuh sehingga kode penyelesaian tantangan berjalan normal, tetapi `code snipet` 1–5 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError*. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Fitur class, `__init__()`, dan metode sudah tersedia (disarankan mewarisi `object` untuk perilaku *new-style class*), namun `f-string` belum tersedia dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python lokal yang terpasang, atau dapat dijalankan langsung melalui editor interaktif di browser. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |

## Reference

W3Schools. (n.d.). *Python classes/objects code challenge*. https://www.w3schools.com/python/python_challenges_classes.asp
