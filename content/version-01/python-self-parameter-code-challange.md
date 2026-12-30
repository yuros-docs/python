---
date: 2026-12-26T15:00:00+07:00
title: "python challenges self parameter"
group: "python"
sorts: 144
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about the self parameter code challenge in the python programming language"
---

## General

Parameter `self` merujuk pada instance atau object class yang sedang aktif. Parameter ini harus selalu berada di posisi pertama pada metode di dalam class agar properti dan metode milik object tersebut dapat diakses. Halaman *Challenge: self Parameter* ini menguji pemahaman dasar dalam menyimpan properti menggunakan `self` dan menampilkannya lewat metode class.

### Penyelesaian Tantangan
Instruksi tantangan:
1. Buat class bernama `Car`.
2. Tambahkan metode `__init__` dengan parameter `brand`, lalu simpan sebagai properti.
3. Tambahkan metode bernama `show` yang mencetak nilai `brand`.
4. Buat object `c1` dari class `Car` dengan merek `"Ford"`.
5. Panggil metode `show` pada `c1`.
```python
# Create the Car class
class Car:
  def __init__(self, brand):
    self.brand = brand

  def show(self):
    print(self.brand)

# Create an object
c1 = Car("Ford")

# Call the show method
c1.show()
```
Hasil: Ford

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `class` | Kata kunci untuk mendefinisikan cetak biru suatu object. |
| `__init__()` | Metode bawaan class yang otomatis dijalankan saat object dibuat. |
| `self` | Parameter pertama pada metode yang merujuk ke object aktif. |
| `self.brand` | Properti milik object yang menyimpan data parameter `brand`. |
| `show()` | Metode di dalam class yang menampilkan nilai properti `self.brand`. |
| Object `c1` | Instance yang dibuat dari class `Car` dengan nilai merek `"Ford"`. |


## Example

### code snipet 1
```python
class Termometer:
  def __init__(self, celsius):
    self.celsius = celsius

  def ke_fahrenheit(self):
    return (self.celsius * 9 / 5) + 32

  def tampilkan(self):
    print(f"{self.celsius} C = {self.ke_fahrenheit()} F")

suhu = Termometer(25)
suhu.tampilkan()
```
Hasil: 25 C = 77.0 F
Metode `tampilkan()` memakai `self` untuk membaca properti `celsius` sekaligus memanggil metode `ke_fahrenheit()`.


### code snipet 2
```python
class Dompet:
  def __init__(self, pemilik, saldo):
    self.pemilik = pemilik
    self.saldo = saldo

  def belanja(self, nominal):
    if nominal <= self.saldo:
      self.saldo -= nominal
      print(f"Sisa saldo {self.pemilik}: Rp{self.saldo:,}")
    else:
      print("Saldo tidak mencukupi")

d = Dompet("Nadia", 100000)
d.belanja(35000)
d.belanja(80000)
```
Hasil:
```text
Sisa saldo Nadia: Rp65,000
Saldo tidak mencukupi
```
Setiap transaksi diperiksa terlebih dahulu terhadap `self.saldo` sebelum nilai properti object dikurangi.


### code snipet 3
```python
class Gedung:
  def __init__(self, nama, tinggi_m):
    self.nama = nama
    self.tinggi_m = tinggi_m

  def lebih_tinggi_dari(self, lain):
    return self.tinggi_m > lain.tinggi_m

g1 = Gedung("Menara A", 120)
g2 = Gedung("Menara B", 95)
print(g1.lebih_tinggi_dari(g2))
print(g2.lebih_tinggi_dari(g1))
```
Hasil:
```text
True
False
```
Parameter `self` merujuk ke object pemanggil, sedangkan `lain` menerima object pembanding dari class yang sama.

### code snipet 4
```python
class Antrean:
  def __init__(self, loket):
    self.loket = loket
    self.nomor = 0

  def panggil_berikutnya(self):
    self.nomor += 1
    print(f"Loket {self.loket} memanggil nomor {self.nomor}")

loket1 = Antrean("A")
loket1.panggil_berikutnya()
loket1.panggil_berikutnya()
```
Hasil:
```text
Loket A memanggil nomor 1
Loket A memanggil nomor 2
```
Nilai `self.nomor` bertambah satu setiap kali metode `panggil_berikutnya()` dijalankan pada object `loket1`.


### code snipet 5
```python
class Speaker:
  def __init__(self, volume=50):
    self.volume = volume

  def ubah_volume(self, perubahan):
    baru = self.volume + perubahan
    self.volume = max(0, min(100, baru))
    print(f"Volume: {self.volume}%")

sp = Speaker(85)
sp.ubah_volume(20)
sp.ubah_volume(-40)
```
Hasil:
```text
Volume: 100%
Volume: 60%
```
Fungsi `max()` dan `min()` menjaga agar nilai `self.volume` selalu berada dalam rentang 0 sampai 100.


## Security and Privacy
none

## Technical Summary
program ini berjalan Optimal
## Spesifications
none
## Compability
Penggunaan class, metode `__init__()`, dan parameter `self` merupakan fitur inti yang didukung di seluruh versi Python 3, serta tersedia pada Python 2 meskipun versi tersebut sudah tidak lagi didukung secara resmi. Contoh pada bagian `Example` menggunakan `f-string`, sehingga memerlukan Python 3.6 ke atas agar seluruh kode dapat berjalan tanpa error. Kode ini dapat dijalankan di Windows, macOS, dan Linux sesuai interpreter Python yang terpasang.
## Reference

- https://www.w3schools.com/python/python_challenges_class_self.asp