---
date: 2026-12-26T06:00:00+07:00
title: "python challenges none"
group: "python"
sorts: 135
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about none code challenge in the python programming language"
---

## General

`None` adalah konstanta khusus di Python yang menandakan tidak adanya nilai. Tipe datanya adalah `NoneType`, bernilai `False` dalam konteks boolean, dan dibandingkan menggunakan operator identitas `is` atau `is not`. Halaman *Challenge: None* ini menguji pemahaman dasar tentang penetapan dan pengecekan nilai `None`.

### Penyelesaian Tantangan
Instruksi tantangan:
1. Buat variabel `x` dan beri nilai `None`.
2. Gunakan `if` untuk memeriksa apakah `x` adalah `None`, lalu cetak `"x is None"` jika benar.
```python
# Assign None to x
x = None

# Check if x is None
if x is None:
  print("x is None")
```
Hasil: x is None

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `None` | Konstanta khusus untuk menandakan tidak adanya nilai atau belum diatur. |
| `NoneType` | Tipe data bawaan milik nilai `None`. |
| `if` | Pernyataan kondisi untuk memeriksa suatu syarat. |
| `is` | Operator identitas untuk mengecek apakah suatu variabel bernilai `None`. |
| `print()` | Fungsi untuk menampilkan hasil ke layar. |


## Example

### code snipet 1
```python
def hitung_harga(harga, potongan=None):
  if potongan is not None:
    return harga - potongan
  return harga

print(hitung_harga(50000))
print(hitung_harga(50000, 10000))
```
Hasil:
```text
50000
40000
```
`None` dipakai sebagai nilai bawaan pada parameter `potongan` ketika potongan harga belum diberikan.


### code snipet 2
```python
nilai_ujian = [80, None, 90, None, 75]
kosong = 0
for n in nilai_ujian:
  if n is None:
    kosong += 1
print("Jumlah data kosong:", kosong)
```
Hasil: Jumlah data kosong: 2
Perulangan `for` memeriksa setiap isi list dan menghitung berapa banyak elemen yang bernilai `None`.


### code snipet 3
```python
stok = {"buku": 12, "pulpen": 30}
jumlah_pensil = stok.get("pensil")
if jumlah_pensil is None:
  print("Barang tidak ditemukan")
```
Hasil: Barang tidak ditemukan
Metode `get()` pada dictionary otomatis mengembalikan `None` jika kunci yang dicari tidak ada.

### code snipet 4
```python
data_a = None
data_b = 0
data_c = ""
print(data_a is None)
print(data_b is None)
print(data_c is None)
```
Hasil:
```text
True
False
False
```
Contoh ini menunjukkan bahwa `None` berbeda dari angka `0` maupun teks kosong `""`.


### code snipet 5
```python
angka = [3, 1, 2]
hasil = angka.sort()
print(angka)
print(hasil)
```
Hasil:
```text
[1, 2, 3]
None
```
Metode `sort()` langsung mengurutkan isi list `angka` dan mengembalikan `None` sebagai hasilnya.


## Security and Privacy
none

## Technical Summary
none
## Spesifications
none

## Compability
| Teknologi / Versi | Dukungan `None` | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Nilai `None`, tipe `NoneType`, pemeriksaan `is` / `is not`, serta *f-string* didukung penuh sehingga kode penyelesaian tantangan dan contoh berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Nilai `None` dan pemeriksaan `is None` didukung penuh, tetapi penggunaan *f-string* menghasilkan *SyntaxError* sehingga perlu diubah ke `.format()`. |
| Python 2 (tidak lagi didukung resmi) | Ya | Tidak | Nilai `None` dan `is None` didukung, namun *f-string* belum tersedia dan versi ini sudah tidak lagi didukung resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python lokal yang terpasang, atau dapat dijalankan langsung melalui editor interaktif di browser. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Fitur inti Python yang dapat dipakai langsung untuk menandai nilai kosong; pada Pandas dan NumPy tetap perhatikan perbedaannya dengan `NaN`. |

## Reference

W3Schools. (n.d.). *Python None code challenge*. https://www.w3schools.com/python/python_challenges_none.asp
