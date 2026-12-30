---
date: 2026-12-26T09:03:00+07:00
title: "python string formatting"
group: "python"
sorts: 132
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about string formatting in the python programming language"
---

## General

fitur *f-string* diperkenalkan pada Python 3.6 dan menjadi cara untuk memformat teks. Sebelum Python 3.6, pemformatan teks dilakukan menggunakan metode `.format()`.

### F-String
F-string memungkinkan Anda untuk memformat bagian-bagian tertentu dari sebuah string.

Untuk menetapkan suatu string sebagai f-string, cukup tambahkan huruf f di depan literal string tersebut.
```python
txt = f"The price is 49 dollars"
print(txt)
```

### Placeholder dan modifiers
place holder berfungsi untuk memformat nilai dalam f-string, tambahkan placeholder `{}`; placeholder dapat berisi variabel, operasi, fungsi, dan pengubah untuk memformat nilai tersebut. contoh:
```python
price = 59
txt = f"The price is {price} dollars"
print(txt)
```
Placeholder juga dapat menyertakan pengubah (modifier) ​​untuk memformat nilai.

Pengubah ditambahkan dengan menyertakan tanda titik dua (`:`) yang diikuti oleh jenis pemformatan yang sah, seperti `.2f`, yang berarti angka dengan jumlah desimal tetap sebanyak 2 digit, contoh:
```python
price = 59
txt = f"The price is {price:.2f} dollars"
print(txt)
```
kalian juga dapat memformat suatu nilai secara langsung tanpa menyimpannya ke dalam variabel, contoh:
```python
txt = f"The price is {95:.2f} dollars"
print(txt)
```
### Melakukan Operasi di Dalam F-String
Anda dapat melakukan operasi Python di dalam placeholder.

Anda bisa melakukan operasi matematika:
```python
txt = f"The price is {20 * 59} dollars"
print(txt)
```
Anda dapat menjalankan pernyataan if...else di dalam placeholder:
```python
price = 49
txt = f"It is very {'Expensive' if price>50 else 'Cheap'}"

print(txt)
```
### Menjalankan Fungsi di Dalam F-String
Kalian dapat menjalankan fungsi di dalam placeholder:
```python
fruit = "apples"
txt = f"I love {fruit.upper()}"
print(txt)
```
Fungsi tersebut tidak harus berupa metode bawaan Python; Anda dapat membuat fungsi sendiri dan menggunakannya:
```python
def myconverter(x):
  return x * 0.3048

txt = f"The plane is flying at a {myconverter(30000)} meter altitude"
print(txt)
```
### Modifier Lainnya

Terdapat beberapa pengubah lain yang dapat digunakan untuk memformat nilai:
```python
price = 59000
txt = f"The price is {price:,} dollars"
print(txt)
```
beberapa formatting type akan diletakkan pada bagian attribute

### String format()

Metode `format()` dipakai untuk memformat string sebelum Python 3.6. Sampai sekarang masih bisa digunakan, tapi f-string lebih cepat dan lebih disarankan.

### Penggunaan Dasar
Pakai `{}` sebagai tempat untuk menaruh nilai, lalu masukkan nilainya lewat `format()`.

```python
price = 49
txt = "The price is {} dollars"
print(txt.format(price))
```

Kalau mau mengatur format angkanya, misalnya dua angka di belakang koma, tinggal tambahkan langsung di dalam kurung kurawal:

```python
txt = "The price is {:.2f} dollars"
```

### Banyak Nilai (Multiple Values)
Kalau ada beberapa nilai yang mau dimasukkan, tambah saja tanda `{}` dan tulis nilainya secara berurutan di dalam `format()`.

```python
quantity = 3
itemno = 567
price = 49
myorder = "I want {} pieces of item number {} for {:.2f} dollars."
print(myorder.format(quantity, itemno, price))
```

### Nomor Indeks (Index Numbers)
Tambahkan angka mulai dari `0` di dalam `{}` supaya tiap nilai masuk ke posisi yang benar.

```python
quantity = 3
itemno = 567
price = 49
myorder = "I want {0} pieces of item number {1} for {2:.2f} dollars."
print(myorder.format(quantity, itemno, price))
```

Nomor indeks juga dipakai kalau satu nilai mau dipanggil lebih dari sekali:

```python
age = 36
name = "John"
txt = "His name is {1}. {1} is {0} years old."
print(txt.format(age, name))
```

### Indeks Bernama (Named Indexes)
Selain angka, kita bisa kasih nama di dalam `{}`. Saat memanggil `format()`, cukup isi nilai sesuai nama tersebut.

```python
myorder = "I have a {carname}, it is a {model}."
print(myorder.format(carname="Ford", model="Mustang"))
```
## Attribute
| Format | Fungsi |
| :--- | :--- |
| `:<` | Rata kiri (di dalam ruang yang tersedia) |
| `:>` | Rata kanan (di dalam ruang yang tersedia) |
| `:^` | Rata tengah (di dalam ruang yang tersedia) |
| `:=` | Meletakkan tanda (`+` atau `-`) di posisi paling kiri |
| `:+` | Menampilkan tanda `+` untuk angka positif dan `-` untuk negatif |
| `:-` | Menampilkan tanda `-` hanya untuk angka negatif |
| `: ` | Menambah satu spasi di depan angka positif (dan `-` untuk negatif) |
| `:,` | Koma sebagai pemisah ribuan (contoh: `59,000`) |
| `:_` | Garis bawah (`_`) sebagai pemisah ribuan (contoh: `59_000`) |
| `:b` | Format bilangan biner |
| `:c` | Mengubah nilai menjadi karakter Unicode yang sesuai |
| `:d` | Format bilangan desimal (bulat) |
| `:e` | Notasi ilmiah dengan huruf `e` kecil |
| `:E` | Notasi ilmiah dengan huruf `E` besar |
| `:f` | Format angka desimal tetap (*fixed-point*) |
| `:F` | Sama seperti `:f`, tetapi `inf`/`nan` ditampilkan huruf besar (`INF`/`NAN`) |
| `:g` | Format umum |
| `:G` | Format umum dengan `E` besar untuk notasi ilmiah |
| `:o` | Format bilangan oktal |
| `:x` | Format heksadesimal huruf kecil |
| `:X` | Format heksadesimal huruf besar |
| `:n` | Format angka |
| `:%` | Format persentase |


## Example

### code snipet 1
```python
harga_awal = 150000
diskon = 0.2
teks = f"Harga setelah diskon {diskon:.0%} adalah Rp{harga_awal - (harga_awal * diskon):,.0f}"
print(teks)
```
Hasil: Harga setelah diskon 20% adalah Rp120,000


### code snipet 2
```python
nilai = 78
print(f"Nilai kamu {nilai}, status: {'Lulus' if nilai >= 75 else 'Remedial'}")
```
Hasil: Nilai kamu 78, status: Lulus


### code snipet 3
```python
def ke_fahrenheit(c):
  return (c * 9 / 5) + 32

suhu = 30
print(f"{suhu} derajat Celsius sama dengan {ke_fahrenheit(suhu):.1f} derajat Fahrenheit")
```
Hasil: 30 derajat Celsius sama dengan 86.0 derajat Fahrenheit

### code snipet 4
```python
nama = "Dina"
tabungan = 2500000
kalimat = "Ini catatan {0}. Bulan ini {0} sudah menabung Rp{1:,}."
print(kalimat.format(nama, tabungan))
```
Hasil: Ini catatan Dina. Bulan ini Dina sudah menabung Rp2,500,000.


### code snipet 5
```python
profil = "Halo, saya {nama} dari {kota} dan bekerja sebagai {pekerjaan}."
print(profil.format(nama="Raka", kota="Surabaya", pekerjaan="desainer"))
```
Hasil: Halo, saya Raka dari Surabaya dan bekerja sebagai desainer.


## Security and Privacy
none

## Technical Summary
Program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `f-string` | Dukungan `.format()` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Mendukung penuh *f-string* maupun metode `.format()`, sehingga seluruh sintaks pemformatan string berjalan tanpa error. |
| Python 3.0 – 3.5 | Tidak | Ya | Penggunaan *f-string* menghasilkan *SyntaxError*; gunakan `.format()` sebagai alternatif (Python 3.0 mewajibkan indeks seperti `{0}`, sedangkan `{}` kosong didukung mulai Python 3.1). |
| Python 2 (tidak lagi didukung resmi) | Tidak | Terbatas | *f-string* tidak tersedia; metode `.format()` baru didukung pada Python 2.6–2.7 (`{}` kosong mulai 2.7), sedangkan versi lebih lama memakai operator `%`. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Fitur bawaan string Python yang dapat dipakai langsung, namun hindari menyisipkan input pengguna mentah ke *query* SQL atau HTML lewat *f-string* maupun `.format()`. |

## Reference

W3Schools. (n.d.). *Python string formatting*. https://www.w3schools.com/python/python_string_formatting.asp
