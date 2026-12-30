---
date: 2026-12-28 14:21:00 +0700
title: menggabungkan tuple 
group: tuple python
sorts: 64
terms: programming
owner: tiara sasa sabilah
description: membahas cara menggabungkan tuple di python
---
## General
**Join Tuples**  
Dua tuple atau lebih bisa digabungkan memakai `+`, jika mau mengulang isi tuple memakai `*`. Dua-duanya menghasilkan tuple baru, tuple aslinya tidak berubah.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `+` | Menggabungkan tuple |
| `*` | Mengulang isi tuple |
| `print()` | Menampilkan hasil ke layar |

## Examples
**Examples 1: Menggabungkan Dua Tuple**    
tuple1 = ("a", "b", "c")  
tuple2 = (1, 2, 3)  
tuple3 = tuple1 + tuple2  
print(tuple3)  

**Example 1.1**  
buah = ("apel", "jeruk")  
sayur = ("bayam", "wortel")  
print(buah + sayur)  

**Example 1.2**  
ganjil = (1, 3, 5)  
genap = (2, 4, 6)  
print(ganjil + genap)  

**Example 1.3**   
a = (1,)  
b = (2,)  
c = (3,)  
print(a + b + c)  

**Example 1.4**   
nama = ("Sari",)  
data = nama + (17, "XI")  
print(data)  

**Example 1.5**   
kosong = ()  
isi = ("x", "y")  
print(kosong + isi)  

**Examples 2: Mengalikan Tuple**    
fruits = ("apple", "banana", "cherry")  
mytuple = fruits * 2  
print(mytuple)  

**Example 2.1**   
angka = (1, 2)  
print(angka * 3)  

**Example 2.2**   
nol = (0,) * 5  
print(nol)  

**Example 2.3**   
salam = ("halo",) * 2  
print(salam)  

**Example 2.4**   
pola = ("*", "-") * 4  
print("".join(pola))  

**Example 2.5**   
data = ("a",)  
print(data * 0)  # hasilnya tuple kosong: ()  

## Security and Privacy
Tidak ada dampak khusus, harus berhati-hati jika menggabungkan data pribadi ke dalam satu tuple lalu menampilkannya.

## Technical Summary
Jika dua tuple digabungkan maka waktu prosesnya bergantung pada jumlah item dari kedua tuple tersebut, begitu juga kalo tuple diulang beberapa kali, semakin banyak item dan pengulangannya, semakin lama prosesnya.

## Specifications
`+` dan `*` adalah operasi umum pada tipe *sequence* di Python.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_tuples_join.asp
