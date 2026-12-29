---
date: 2026-12-27T22:35:00+07:00
title: "python while loops"
group: "python"
sorts: 75
terms: "programing"
owner: harsya firmansyah
description: "details on python while loops"
---

## General
Dengan perulangan while, kita dapat mengeksekusi serangkaian pernyataan selama suatu kondisi bernilai benar. Perulangan while 
membutuhkan variabel-variabel yang relevan agar siap digunakan. Dengan pernyataan *break*, kita dapat menghentikan perulangan 
meskipun kondisi while bernilai benar. Pernyataan *continue* dapat menghentikan iterasi saat ini, dan melanjutkan ke iterasi berikutnya. Pernyataan *else*, kita dapat menjalankan blok kode sekali saja ketika kondisi tersebut tidak lagi benar.

## Attribute
Python memiliki dua perintah perulangan dasar:
- perulangan while
- perulangan for

Catatan: 
- Ingat untuk menambah nilai i, jika tidak, perulangan akan terus berlanjut tanpa henti.
- Blok *else* TIDAK akan dieksekusi jika perulangan dihentikan oleh sebuah pernyataan *break*.

## Example

Conain of example of code

###  code snipet 1
```
i = 1
while i < 6:
  print(i)
  i += 1
```
Mencetak angka 1 sampai 5 secara berulang selama i kurang dari 6, lalu menaikkan nilai i tiap iterasi agar perulangan berhenti.

###  code snipet 2
```
i = 1
while i < 6:
  print(i)
  if i == 3:
    break
  i += 1
```
Mencetak angka 1 sampai 3 lalu menghentikan perulangan while secara paksa menggunakan break saat i sama dengan 3.

###  code snipet 3
```
i = 0
while i < 6:
  i += 1
  if i == 3:
    continue
  print(i)
```
Mencetak angka 1 sampai 6 kecuali 3 karena continue melewati sisa isi loop dan langsung melompat ke iterasi berikutnya.

###  code snipet 4
```
i = 1
while i < 6:
  print(i)
  i += 1
else:
  print("i is no longer less than 6")
```
Mencetak 1 sampai 5 lalu menjalankan blok else setelah kondisi while menjadi False secara normal (bukan karena break).

###  code snipet 5
```
i = 1
while i < 6:
  if i == 3:
    break
  print(i)
  i += 1
else:
  print("Loop finished normally")
```
Menghentikan loop lebih awal lewat break saat i bernilai 3, sehingga blok else tidak ikut dieksekusi.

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
- W3schools. (n.d.) [Python While Loops]. https://www.w3schools.com/python/python_while_loops.asp


