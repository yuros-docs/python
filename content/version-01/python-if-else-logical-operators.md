---
date: 2026-12-27T22:29:00+07:00
title: "python logical operators"
group: "python"
sorts: 69
terms: "programing"
owner: harsya firmansyah
description: "details on python logical operators"
---

## General
Berikut adalah penjelasan mengenai operator logika:
- Kata kunci and adalah operator logika, dan digunakan untuk menggabungkan pernyataan kondisional. Kedua kondisi harus benar 
agar seluruh ekspresi menjadi benar.
- Kata kunci or adalah operator logika, dan digunakan untuk menggabungkan pernyataan kondisional. Setidaknya satu kondisi harus benar agar seluruh ekspresi menjadi benar.
- Kata kunci not adalah operator logika, dan digunakan untuk membalikkan hasil dari pernyataan kondisional. 

Blok kode dapat berisi gabungan beberapa operator logika dalam satu ekspresi. Python mengevaluasi "not" terlebih dahulu, kemudian 
"and", lalu "or". Saat menggabungkan beberapa operator logika, gunakan tanda kurung untuk memperjelas maksud tertentu dan mengontrol
urutan evaluasi.

## Attribute
Operator logika digunakan untuk menggabungkan pernyataan kondisional. Python memiliki tiga operator logika:
- and- Mengembalikan True jika kedua pernyataan tersebut benar
- or- Mengembalikan True jika salah satu pernyataan benar
- not- Membalikkan hasilnya, mengembalikan False jika hasilnya benar

Memahami cara kerja operator logika dengan nilai yang berbeda:
*and* Tabel Kebenaran Operator
| Kondisi 1 | Kondisi 2 | Hasil |
| :--- | :---: | :---: |
| True | True | True |
| True | False | False |
| False | True | False |
| False | False | False |

*or* Tabel Kebenaran Operator
| Kondisi 1 | Kondisi 2 | Hasil |
| :--- | :---: | :---: |
| True | True | True |
| True | False | True |
| False | True | True |
| False | False | False |

## Example

Conain of example of code

###  code snipet 1 - Memerika apakah a lebih besar dari b, AND apakah c lebih besar dari a
```
a = 200
b = 33
c = 500
if a > b and c > a:
  print("Both conditions are True")
```
Mencetak pesan hanya jika kedua kondisi (a > b dan c > a) bernilai True menggunakan operator and.

###  code snipet 2 - Memerika apakah alebih besar dari b, OR apakah a lebih besar dari c
```
a = 200
b = 33
c = 500
if a > b or a > c:
  print("At least one of the conditions is True")
```
Mencetak pesan selama minimal satu kondisi (a > b atau a > c) bernilai True menggunakan operator or.

###  code snipet 3 - Memeriksa apakah a nilainya NOT lebih besar dari b
```
a = 33
b = 200
if not a > b:
  print("a is NOT greater than b")
```
Membalik hasil perbandingan a > b dengan not, sehingga blok if tetap jalan karena 33 memang tidak lebih besar dari 200.

###  code snipet 4 - Menggabungkan and, or, dan not
```
age = 25
is_student = False
has_discount_code = True

if (age < 18 or age > 65) and not is_student or has_discount_code:
  print("Discount applies!")
```
Menentukan diskon berdasarkan kombinasi syarat usia, status pelajar, dan kode diskon, yang bernilai True karena has_discount_code bernilai True.

###  code snipet 5 - Gunakan tanda kurung untuk kondisi yang kompleks
```
temperature = 25
is_raining = False
is_weekend = True

if (temperature > 20 and not is_raining) or is_weekend:
  print("Great day for outdoor activities!")
```
Menentukan kelayakan aktivitas luar ruang berdasarkan suhu, hujan, dan akhir pekan, yang bernilai True karena kedua bagian utama kondisinya terpenuhi.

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
| OpenAPI | Ya |

## Reference
- W3schools. (n.d.) [Python Logical Operators]. https://www.w3schools.com/python/python_if_logical.asp
