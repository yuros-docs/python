---
date: 2026-12-28 13:46:00 +0700
title: perulangan tuple
group: tuple python
sorts: 63
terms: programming
owner: tiara sasa sabilah
description: membahas cara melakukan perulangan pada tuple di python
---
## General
**Loop Tuples**  
Loop atau perulangan dipakai untuk mengambil item tuple satu per satu. Caranya bisa pakai `for`, nomor indeks, atau `while`.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Mengulang untuk setiap item |
| `while` | Mengulang selama kondisinya benar |
| `range()` | Membuat deretan angka |
| `len()` | Menghitung jumlah item |

## Examples
**Examples 1: Loop dengan for**  
thistuple = ("apple", "banana", "cherry")  
for x in thistuple:  
    print(x)

**Example 1.1**
buah = ("apel", "mangga")  
for b in buah:  
    print("Saya suka", b) 

**Example 1.2**  
angka = (1, 2, 3)  
for a in angka:  
    print(a * 2)

**Example 1.3**  
harga = (5000, 7000, 3000)  
total = 0  
for h in harga:  
    total += h  
print(total)

**Example 1.4**
nilai = (60, 85, 90)  
for n in nilai:  
    if n >= 75:  
        print(n, "lulus")  

**Example 1.5**  
siswa = (("Andi", 80), ("Sari", 90))  
for nama, skor in siswa:  
    print(nama, skor)  

## Examples 2: Loop Lewat Nomor Indeks
thistuple = ("apple", "banana", "cherry")  
for i in range(len(thistuple)):  
    print(thistuple[i])  

**Example 2.1**  
hari = ("Senin", "Selasa")  
for i in range(len(hari)):  
    print(i, hari[i])

**Example 2.2**  
hewan = ("kucing", "ikan")  
for i in range(len(hewan)):  
    print(i + 1, hewan[i])  

**Example 2.3**
angka = (10, 20, 30, 40)  
for i in range(0, len(angka), 2):  
    print(angka[i])

**Example 2.4**
huruf = ("a", "b", "c")  
for i in range(len(huruf) - 1, -1, -1):  
    print(huruf[i])

**Example 2.5**
nama = ("Budi", "Citra")  
umur = (16, 17)
for i in range(len(nama)):  
    print(nama[i], umur[i])  

## Examples 3: Loop dengan while
thistuple = ("apple", "banana", "cherry")  
i = 0  
while i < len(thistuple):  
    print(thistuple[i])
    i = i + 1  

**Example 3.1**  
angka = (1, 2, 3)  
i = 0  
while i < len(angka):  
    print(angka[i] ** 2)  
    i += 1  

**Example 3.2**  
kota = ("Bogor", "Depok")  
i = len(kota) - 1
while i >= 0:  
    print(kota[i])  
    i -= 1  

**Example 3.3**  
nilai = (10, 20, 30)  
i = total = 0  
while i < len(nilai):  
    total += nilai[i]
    i += 1  
print(total)  

**Example 3.4**  
data = (5, 8, 0, 9)  
i = 0  
while i < len(data) and data[i] != 0:  
    print(data[i])  
    i += 1  

**Example 3.5**  
warna = ("merah", "hijau", "biru", "kuning")  
i = 0  
while i < len(warna):  
    print(warna[i])  
    i += 2  

## Security and Privacy
Tidak ada dampak khusus. Berhati-hati jika menampilkan data pribadi lewat perulangan.

## Technical Summary
Membaca semua item tuple memiliki kompleksitas waktu O(n).

## Specifications
Tuple adalah *iterable*, jadi bisa langsung dipakai di perulangan `for`.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_tuples_loop.asp 
