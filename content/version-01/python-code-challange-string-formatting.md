---
date: 2026-12-26T04:00:00+07:00
title: "python challenges string formatting"
group: "python"
sorts: 133
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about string formatting code challenge in the python programming language"
---

## General

Pemformatan string (*string formatting*) adalah teknik di Python untuk menyisipkan nilai seperti angka, variabel, atau hasil perhitungan langsung ke dalam sebuah teks. Fitur *f-string* diperkenalkan pada Python 3.6 sebagai cara yang paling praktis dan dianjurkan dibandingkan metode `format()` yang digunakan pada versi sebelumnya. Halaman *Tantangan: Pemformatan String* ini berisi latihan sederhana untuk menguji pemahaman dasar penggunaan *f-string*.

### Penyelesaian Tantangan
Instruksi tantangan:
1. Buat variabel `price` dengan nilai `49`.
2. Buat variabel `txt` menggunakan *f-string* dengan `price` sebagai *placeholder*.
3. Cetak variabel `txt`.
```python
# Buat variabel
price = 49

# Membuat f-string
txt = f"Harga barang adalah {price} dolar"

# Cetak hasilnya
print(txt)
```
Hasil: Harga barang adalah 49 dolar

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| Awalan `f` | Huruf `f` diletakkan tepat di depan tanda kutip pembuka agar teks dikenali sebagai *f-string*. |
| Placeholder (`{}`) | Tanda kurung kurawal digunakan untuk menempatkan variabel atau nilai di dalam *f-string*. |


## Example

### code snipet 1
```python
produk = "Buku"
print(f"|{produk:<10}|")
print(f"|{produk:^10}|")
print(f"|{produk:>10}|")
```
Hasil:
```text
|Buku      |
|   Buku   |
|      Buku|
```
Perataan teks di dalam ruang selebar 10 karakter menggunakan `:<` (rata kiri), `:^` (rata tengah), dan `:>` (rata kanan).


### code snipet 2
```python
langkah = 12500
selisih = 5
print(f"Total langkah hari ini: {langkah:_}")
print(f"Perubahan target: {selisih:+}%")
```
Hasil:
```text
Total langkah hari ini: 12_500
Perubahan target: +5%
```
Penggunaan garis bawah (`:_`) sebagai pemisah ribuan dan tanda positif/negatif (`:+`) agar nilai positif ikut menampilkan tanda `+`.


### code snipet 3
```python
angka = 42
print(f"Biner: {angka:b}")
print(f"Oktal: {angka:o}")
print(f"Heksadesimal: {angka:X}")
```
Hasil:
```text
Biner: 101010
Oktal: 52
Heksadesimal: 2A
```
Mengubah angka desimal menjadi bilangan biner (`:b`), oktal (`:o`), dan heksadesimal huruf besar (`:X`).

### code snipet 4
```python
jarak_km = 150000000
print(f"Jarak Bumi ke Matahari: {jarak_km:.2e} km")
```
Hasil: Jarak Bumi ke Matahari: 1.50e+08 km
Menampilkan angka yang sangat besar dalam bentuk notasi ilmiah dengan dua angka di belakang koma (`:.2e`).


### code snipet 5
```python
jadwal = "Rapat di ruang {ruang} dimulai pukul {jam:02d}.{menit:02d} WIB."
print(jadwal.format(ruang="Melati", jam=9, menit=5))
```
Hasil: Rapat di ruang Melati dimulai pukul 09.05 WIB.
Menggunakan metode `format()` dengan indeks bernama dan pengatur dua digit angka bulat (`:02d`) agar angka satuan memiliki angka nol di depan.


## Security and Privacy
none

## Technical Summary
program berjalan dengan Optimal
## Spesifications
none
## Compability
Python 3.6 ke atas mendukung `f-string` dan `format()` (tantangan dapat dijalankan penuh). Dapat dijalankan di Windows, macOS, dan Linux bergantung pada versi interpreter Python yang terpasang.
## Reference

- https://www.w3schools.com/python/python_challenges_string_formatting.asp
