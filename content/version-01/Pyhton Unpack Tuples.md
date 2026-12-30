---
date: 2026-12-28 13:00:00 +0700
title: mengurai tuple
group: tuple python
sorts: 61
terms: programming
owner: tiara sasa sabilah
description: membahas cara membongkar isi tuple ke dalam variabel di python
---
## General 
**Unpack Tuples**   
Waktu membuat tuple, kita memasukkan beberapa nilai ke satu variabel. Ini disebut *packing*.sedangkan *Unpacking* adalah mengeluarkan nilai-nilai itu ke beberapa variabel yang berbeda.
Dengan *unpacking*, setiap item dalam tuple bisa langsung digunakan melalui variabel masing-masing, jumlah variabel yang digunakan harus sesuai dengan jumlah item di dalam tuple. Namun, kita juga bisa menggunakan tanda * untuk menampung sisa item jika jumlah variabel lebih sedikit.

 
## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| Packing | Memasukkan beberapa nilai ke dalam satu tuple |
| Unpacking | Memasukkan isi tuple ke beberapa variabel |
| `*` | Menampung sisa item menjadi list |
| `print()` | Menampilkan hasil ke layar |
 
# Examples
**Examples 1: Unpacking Tuple**   
fruits = ("apple", "banana", "cherry")
(green, yellow, red) = fruits
 
print(green)  
print(yellow)  
print(red)
 
**Example 1.1**  
siswa = ("Andi", 17, "XI")  
nama, umur, kelas = siswa  
print(nama, umur, kelas)

**Example 1.2**  
titik = (10, 20)  
x, y = titik  
print(x + y)
 
**Example 1.3**   
warna = ("merah", "hijau", "biru")  
a, b, c = warna  
print(c, b, a)

**Example 1.4**  
a, b = (1, 2)  
a, b = b, a  # tukar nilai  
print(a, b)
 
**Example 1.5**   
tanggal = (28, 12, 2026)  
hari, bulan, tahun = tanggal  
print(f"{hari}/{bulan}/{tahun}")
 
**Examples 2: Asterisk (*) di Akhir**   
fruits = ("apple", "banana", "cherry", "strawberry", "raspberry")
(green, yellow, *red) = fruits
 
print(green)  
print(yellow)  
print(red)  

**Example 2.1**  
angka = (1, 2, 3, 4, 5)  
satu, *sisa = angka  
print(sisa)

**Example 2.2**  
hewan = ("kucing", "ikan", "burung")  
favorit, *lainnya = hewan  
print(favorit, lainnya)
 
**Example 2.3**  
data = ("Budi", "Bogor", 80, 90)  
nama, kota, *nilai = data  
print(nama, kota, nilai)

**Example 2.4**  
antrian = ("A", "B", "C", "D")  
pertama, kedua, *menunggu = antrian  
print(menunggu)

**Example 2.5**  
x = (1, 2)  
a, b, *c = x  
print(c)  # list kosong: []
 
**Examples 3: Asterisk (*) di Tengah atau Awal**   
fruits = ("apple", "mango", "papaya", "pineapple", "cherry")  
(green, *tropic, red) = fruits
 
print(green)  
print(tropic)  
print(red)  

**Example 3.1**   
angka = (1, 2, 3, 4, 5)  
awal, *tengah, akhir = angka  
print(tengah)  

**Example 3.2**  
nilai = (60, 70, 80, 90)  
*sebelumnya, terakhir = nilai  
print(sebelumnya, terakhir)  

**Example 3.3**  
kata = ("saya", "sedang", "belajar", "Python")  
subjek, *isi, objek = kata  
print(subjek, objek)  

**Example 3.4**  
huruf = ("a", "b", "c", "d", "e")  
*depan, x, y = huruf  
print(depan, x, y)  

**Example 3.5**  
data = ("ID01", "Sari", "Depok", "aktif")  
kode, *info, status = data  
print(kode, info, status)  
 
# Security and Privacy
Tidak ada dampak khusus tetapi harus hati-hati jika mencetak tuple yang berisi data-data pribadi.
 
# Technical Summary
Unpacking membaca item tuple satu per satu jadi kompleksitas waktunya O(n), jika jumlah variabel tidak cocok dan tidak memakai `*`, akan muncul `ValueError`.
 
# Specifications
Unpacking dengan `*` mengikuti PEP 3132 (Extended Iterable Unpacking).
 
# Compatibility
Unpacking biasa bisa di semua Python 3. Tanda `*` tidak bisa dipakai di Python 2.
 
# References
W3Schools: https://www.w3schools.com/python/python_tuples_unpack.asp
 
