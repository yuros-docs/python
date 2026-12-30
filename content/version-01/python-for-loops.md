---
date: 2026-12-28T22:38:00+07:00
title: "python for loops"
group: "python"
sorts: 77
terms: "programing"
owner: harsya firmansyah
description: "details on python for loops"
---

## General
Perulangan for digunakan untuk mengulang suatu urutan (baik berupa daftar, tuple, kamus, himpunan, atau string). Ini kurang mirip dengan 
kata kunci *for* dalam bahasa pemrograman lain, dan lebih berfungsi seperti metode iterator seperti yang ditemukan dalam bahasa pemrograman berorientasi objek lainnya. Dengan perulangan for, kita dapat mengeksekusi serangkaian pernyataan, satu kali untuk setiap item dalam daftar, tuple, set, dan lain sebagainya.

String juga merupakan objek yang dapat diiterasi karena berisi urutan karakter. Dengan pernyataan *break*, kita dapat menghentikan 
perulangan sebelum selesai memproses semua item. Pernyataan `*continue* memungkinkan kita dapat menghentikan iterasi loop saat ini dan 
melanjutkan ke iterasi berikutnya. Untuk menjalankan serangkaian kode dalam jumlah yang ditentukan, kita dapat menggunakan range(). 
Fungsi range() mengembalikan serangkaian angka, dimulai dari 0 secara default, dan bertambah 1 (secara default), dan berakhir pada 
angka yang ditentukan.

Fungsi range() secara default menggunakan nilai awal 0, namun dimungkinkan untuk menentukan nilai awal dengan menambahkan 
parameter: range(2, 6), yang berarti nilai dari 2 hingga 6 (tetapi tidak termasuk 6). Fungsi ini range() secara default akan menambah 
nilai urutan sebanyak 1, namun dimungkinkan untuk menentukan nilai penambahan dengan menambahkan parameter ketiga: range(2, 30, 3).
Perulangan bersarang adalah perulangan di dalam perulangan. "Loop dalam" akan dieksekusi satu kali untuk setiap iterasi dari "loop luar".
Kata kunci *else* `in` dalam sebuah *for* perulangan menentukan blok kode yang akan dieksekusi ketika perulangan selesai.

## Attribute
Perulangan for tidak memerlukan variabel pengindeksan yang ditetapkan sebelumnya.
Catatan: Blok *else* TIDAK akan dieksekusi jika perulangan dihentikan oleh sebuah *break* pernyataan. *for Loop* tidak boleh kosong, tetapi jika karena suatu alasan Anda memiliki for loop tanpa isi, tambahkan pernyataan pass untuk 
menghindari kesalahan.

## Example
-

###  code snipet 1
```
fruits = ["apple", "banana", "cherry"]
for x in fruits:
  print(x)
```
Mengiterasi setiap elemen di dalam list fruits dan mencetaknya satu per satu.

###  code snipet 2
```
fruits = ["apple", "banana", "cherry"]
for x in fruits:
  print(x)
  if x == "banana":
    break
```
Mencetak elemen list fruits lalu menghentikan perulangan for lebih awal memakai break setelah "banana" tercetak.

###  code snipet 3
```
fruits = ["apple", "banana", "cherry"]
for x in fruits:
  if x == "banana":
    continue
  print(x)
```
Melewati pencetakan "banana" menggunakan continue dan tetap mencetak elemen lainnya ("apple" dan "cherry").

###  code snipet 4
```
for x in range(6):
  print(x)
else:
  print("Finally finished!")
```
Mencetak angka 0 sampai 5 dari range(6) lalu menjalankan blok else setelah loop selesai tanpa terpotong break.

###  code snipet 5
```
adj = ["red", "big", "tasty"]
fruits = ["apple", "banana", "cherry"]

for x in adj:
  for y in fruits:
    print(x, y)
```
Menjalankan nested loop untuk mencetak seluruh kombinasi pasangan kata sifat dari adj dan nama buah dari fruits.

## Security and Privacy
Tidak ada dampak langsung

## Technical Summary
-

## Spesifications
Tidak ada spesifikasi khusus

## Compability
| Alat Bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| Sphinx | Ya |
| OpenAPI | Ya |

## Reference
- W3schools. (n.d.) [Python For Loops]. https://www.w3schools.com/python/python_for_loops.asp



