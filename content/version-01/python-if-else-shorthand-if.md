---
date: 2026-12-27T22:28:00+07:00
title: "python shorthand if"
group: "python"
sorts: 68
terms: "programing"
owner: harsya firmansyah
description: "details on python shorthand if"
---

## General
Jika blok kode hanya memiliki satu pernyataan untuk dieksekusi, hal yang dapat dilakukan adalah meletakkannya pada baris yang sama dengan pernyataan if tersebut. Jika memiliki satu pernyataan untuk if dan satu untuk else, dapat ditempatkan pada baris yang sama menggunakan ekspresi kondisional, ini disebut ekspresi kondisional (kadang-kadang dikenal sebagai "operator ternary").

Dapat juga menggunakan garis tunggal if / else untuk memilih nilai dan menetapkannya ke variabel. Anda dapat menggabungkan ekspresi 
kondisional, tetapi usahakan tetap singkat agar mudah dibaca.

## Attribute
-

Pernyataan if singkat dan operator ternary harus digunakan ketika:
- Syarat dan tindakannya sederhana.
- Hal ini meningkatkan keterbacaan kode.
- Anda ingin membuat tugas singkat berdasarkan suatu kondisi.

## Example

Conain of example of code

###  code snipet 1 - Pernyataan satu baris if
```
a = 5
b = 2
if a > b: print("a is greater than b")
```
Menjalankan pernyataan print satu baris jika a lebih besar dari b

###  code snipet 2 - Satu baris if/ elseyang mencetak sebuah nilai
```
a = 2
b = 330
print("A") if a > b else print("B")
```
Mencetak "A" jika a lebih besar dari b, atau "B" jika sebaliknya menggunakan ekspresi kondisional singkat.

###  code snipet 3
```
a = 10
b = 20
bigger = a if a > b else b
print("Bigger is", bigger)
```
Menyimpan nilai yang lebih besar antara a dan b ke bigger, lalu mencetaknya.

###  code snipet 4 - Satu baris, tiga hasil
```
a = 330
b = 330
print("A") if a > b else print("=") if a == b else print("B")
```
Mencetak "A", "=", atau "B" secara berantai untuk membandingkan apakah a lebih besar, sama dengan, atau lebih kecil dari b.

###  code snipet 5 - Mencari nilai maksimum dari dua angka
```
x = 15
y = 20
max_value = x if x > y else y
print("Maximum value:", max_value)
```
Menentukan nilai maksimum antara x dan y ke max_value dengan operator terner, lalu menampilkannya.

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
| PyCharm | Ya |
| RAG | Ya |

## Reference
- W3schools. (n.d.) [Python Shorthand If]. https://www.w3schools.com/python/python_if_shorthand.asp
