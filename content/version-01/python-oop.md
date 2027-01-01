---
date: 2026-12-26T09:00:00+07:00
title: "python oop"
group: "python"
sorts: 138
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about object-oriented programming in the python programming language"
---

## General

OOP adalah singkatan dari Object-Oriented Programming. Python merupakan bahasa pemrograman berorientasi objek yang memungkinkan kode disusun menggunakan class dan object agar lebih terstruktur serta mudah digunakan kembali.

### Keuntungan OOP
Penggunaan OOP memberikan beberapa manfaat utama:
- Memberikan struktur yang jelas pada program
- Membuat kode lebih mudah dirawat, digunakan kembali, dan diperiksa saat terjadi bug
- Membantu menerapkan prinsip DRY, yaitu Don't Repeat Yourself
- Memungkinkan pembuatan aplikasi yang dapat dipakai ulang dengan kode yang lebih ringkas

Prinsip DRY berarti hindari menulis kode yang sama lebih dari satu kali. Pindahkan bagian kode yang berulang ke dalam fungsi atau class, lalu gunakan kembali saat diperlukan.

### Apa Itu Class dan Object?
Class dan object adalah dua konsep inti dalam pemrograman berorientasi objek. Class mendefinisikan rancangan atau bentuk dari suatu object, sedangkan object dibuat berdasarkan class tersebut.

| Class | Objects |
| :--- | :--- |
| Fruit | Apple, Banana, Mango |
| Car | Volvo, Audi, Toyota |

Saat sebuah object dibuat dari suatu class, object tersebut mewarisi seluruh variabel dan fungsi yang didefinisikan di dalam class tersebut.

Materi lanjutan OOP yang akan dibahas pada bab-bab berikutnya:
- Classes dan objects
- Metode `__init__()`
- Parameter `self`
- Properti dan metode
- Inheritance dan polymorphism
- Encapsulation dan inner classes

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| OOP | Paradigma pemrograman yang menyusun kode dalam bentuk class dan object. |
| Class | Cetakan atau rancangan yang menentukan variabel dan fungsi milik suatu object. |
| Object | Hasil nyata yang dibuat berdasarkan class dan mewarisi isi di dalamnya. |
| Prinsip DRY | Kebiasaan menghindari penulisan kode berulang dengan memanfaatkan fungsi atau class. |
| Properti / Variabel | Data yang disimpan dan dimiliki oleh class atau object. |
| Metode / Fungsi | Perilaku atau aksi yang didefinisikan di dalam class untuk dijalankan oleh object. |


## Example

### code snipet 1
```python
class Buah:
  def __init__(self, nama, warna):
    self.nama = nama
    self.warna = warna

buah1 = Buah("Apel", "Merah")
buah2 = Buah("Pisang", "Kuning")
print(buah1.nama, "-", buah1.warna)
print(buah2.nama, "-", buah2.warna)
```
Hasil:
```text
Apel - Merah
Pisang - Kuning
```
Satu class `Buah` dapat dipakai untuk membuat beberapa object berbeda dengan data masing-masing.


### code snipet 2
```python
class Mobil:
  def __init__(self, merek, tahun):
    self.merek = merek
    self.tahun = tahun

  def info(self):
    print(f"Mobil {self.merek} keluaran tahun {self.tahun}")

m1 = Mobil("Toyota", 2022)
m2 = Mobil("Volvo", 2024)
m1.info()
m2.info()
```
Hasil:
```text
Mobil Toyota keluaran tahun 2022
Mobil Volvo keluaran tahun 2024
```
Metode `info()` langsung dimiliki oleh setiap object yang dibuat dari class `Mobil`.


### code snipet 3
```python
class Siswa:
  def __init__(self, nama, nilai):
    self.nama = nama
    self.nilai = nilai

  def status(self):
    return "Lulus" if self.nilai >= 75 else "Remedial"

s1 = Siswa("Dina", 82)
s2 = Siswa("Raka", 68)
print(f"{s1.nama}: {s1.status()}")
print(f"{s2.nama}: {s2.status()}")
```
Hasil:
```text
Dina: Lulus
Raka: Remedial
```
Aturan kelulusan cukup ditulis sekali di dalam class sesuai prinsip DRY agar bisa dipakai untuk banyak siswa.

### code snipet 4
```python
class PersegiPanjang:
  def __init__(self, panjang, lebar):
    self.panjang = panjang
    self.lebar = lebar

  def luas(self):
    return self.panjang * self.lebar

ruang_tamu = PersegiPanjang(6, 4)
kamar = PersegiPanjang(4, 3)
print("Luas ruang tamu:", ruang_tamu.luas())
print("Luas kamar:", kamar.luas())
```
Hasil:
```text
Luas ruang tamu: 24
Luas kamar: 12
```
Rumus perhitungan luas terpusat di dalam class sehingga setiap object ruangan dapat langsung menghitung luasnya sendiri.


### code snipet 5
```python
class Tabungan:
  def __init__(self, pemilik, saldo):
    self.pemilik = pemilik
    self.saldo = saldo

  def setor(self, jumlah):
    self.saldo += jumlah
    print(f"Saldo {self.pemilik}: Rp{self.saldo:,}")

akun = Tabungan("Siti", 100000)
akun.setor(50000)
akun.setor(25000)
```
Hasil:
```text
Saldo Siti: Rp150,000
Saldo Siti: Rp175,000
```
Data saldo dan fungsi penyetoran disatukan dalam satu class agar pengelolaan nilai pada object lebih rapi.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan OOP (`class`) | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Seluruh konsep OOP dan contoh kode pada bagian `Example` berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Konsep OOP didukung penuh, tetapi `code snipet` 2, 3, dan 5 memakai `f-string` sehingga perlu diubah ke `.format()` agar tidak menghasilkan *SyntaxError*. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Fitur OOP sudah tersedia, namun `f-string` belum tersedia dan versi ini tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | OOP merupakan fitur inti Python, sehingga dapat digunakan bersama pustaka lain pada versi Python yang sesuai. |
## Reference
W3Schools. (n.d.). *Python OOP*. https://www.w3schools.com/python/python_oop.asp
