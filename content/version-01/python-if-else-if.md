---
date: 2026-12-27T22:20:00+07:00
title: "python if statement"
group: "python"
sorts: 65
terms: "programing"
owner: harsya firmansyah
description: "details on python if statements"
---

## General
Python mendukung kondisi logika umum dari matematika, diantaranya:
- Sama dengan: A == B
- Tidak sama dengan: A != B
- Kurang dari: A < B
- Lebih besar dari: A > B
- Lebih besar dari atau sama dengan: A >= B

Kondisi-kondisi tersebut dapat digunakan dalam beberapa cara, seperti dalam pernyataan *If* dan *Loops*. Pernyataan if ditulis dengan kata kunci *If* untuk mendeskripsikan kondisi tertentu. Pernyataan if digunakan untuk mengevaluasi suatu kondisi yang bernilai *True* atau *False*. Jika benar, blok kode akan dieksekusi, sedangkan jika salah blok kode akan dilewati.

Python mengandalkan indentasi (spasi di awal baris) untuk menentukan cakupan dalam kode. Bahasa pemrograman lain sering menggunakan kurung kurawal untuk tujuan ini. Pernyataan if tanpa indentasi akan menimbulkan kesalahan. Oleh karena itu, semua pernyataan harus diberi indentasi pada level yang sama.

## Attribute
Catatan identasi: Dalam blok kode dapat menggunakan spasi atau tab untuk indentasi, tetapi harus menggunakan jumlah indentasi yang sama untuk semua pernyataan dalam blok kode yang sama.

Python dapat mengevaluasi berbagai jenis nilai sebagai *True* atau *False* dalam pernyataan if. Nol ( 0 ), string kosong ( "" ), None, dan koleksi kosong diperlakukan sebagai False, selain itu diperlakukan sebagai True. Ini termasuk angka positif ( 5 ), angka negatif ( -3 ), dan string apa pun yang tidak kosong (bahkan "False" diperlakukan sebagai True karena merupakan string yang tidak kosong).

## Example

Conain of example of code

###  code snipet 1 - Pernyataan If
```
A = 37
B = 26
if A > B:
  print("A is greater than B")
```
Contoh tersebut menggunakan dua variabel (A dan B). Pernyataan if digunakan untuk menguji apakah A lebih besar dari B. Karena A adalah 37, dan B adalah 26, kita tahu bahwa 37 lebih besar dari 26, dan karenanya kita mencetak ke layar bahwa "A is greater than B" pada fungsi *print*.
###  code snipet 2 - Memeriksa angka positif
```
number = 15
if number > 0:
  print("The number is positive")
```
Memeriksa kesesuaian *number = 15* untuk mengetahui bahwa *number* lebih besar dari 0, lalu mencetak hasil yang bernilai positif.
###  code snipet 3 - Pernyataan If tanpa identasi.
```
a = 33
b = 200
if b > a:
print("b is greater than a") # you will get an error
```
Blok kode ini menjadi error karena tidak adanya identasi/spasi.
###  code snipet 4 - Beberapa pernyataan dalam blok If
```
age = 20
if age >= 18:
  print("You are an adult")
  print("You can vote")
  print("You have full legal rights")
```
Semua baris dengan tingkat indentasi yang sama di bawah if age >= 18 akan dieksekusi berurutan jika kondisinya True (20 >= 18). Jika kondisinya False, ketiga baris tersebut dilewati bersama-sama.
###  code snipet 5 - Menggunakan variabel boolean
```
is_logged_in = True
if is_logged_in:
  print("Welcome back!")
```
Variabel Boolean dapat digunakan langsung dalam pernyataan if tanpa operator perbandingan.
## Security and Privacy

Tidak ada dampak langsung.

## Technical Summary

-

## Spesifications

Tidak ada spesifikasi khusus

## Compability

| Alat bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| PyCharm | Ya |
| Sphinx | Ya |

## Reference
- W3schools. (n.d.) *[Python If Statement]*. https://www.w3schools.com/python/python_conditions.asp
