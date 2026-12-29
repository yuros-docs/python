---
date: 2026-12-26T22:25:00+07:00
title: "python elif statement"
group: "python"
sorts: 66
terms: "programing"
owner: harsya firmansyah
description: "details on the python “elif” statement"
---

## General
*Elif* adalah kata kunci pada python sebagai opsi kondisi lain jika kondisi sebelumnya salah. Elif memungkinkan untuk memeriksa 
kondisi yang bernilai True lalu segera mengeksekusinya. Beberapa pernyataan elif dapat digunakan berapa kali pun sesuai kebutuhan.
Python akan memeriksa setiap kondisi secara berurutan dan mengeksekusi kondisi pertama yang bernilai benar.

Saat menggunakan Elif, Python mengevaluasi kondisi dari atas ke bawah. Begitu menemukan kondisi yang benar, blok tersebut akan dieksekusi dan semua kondisi yang tersisa akan dilewati.

Elif digunakan ketika memiliki beberapa kondisi yang saling eksklusif untuk diperiksa. Hal ini jauh lebih efisien daripada menggunakan 
beberapa pernyataan *if* terpisah karena Python berhenti memeriksa setelah menemukan kondisi yang benar.

## Attribute
Penting: Hanya kondisi pertama yang benar yang akan dieksekusi. Bahkan jika beberapa kondisi benar, Python akan berhenti setelah 
mengeksekusi blok yang cocok pertama.

## Example

Conain of example of code

###  code snipet 1 - Pernyataan elif
```
a = 33
b = 33
if b > a:
  print("b is greater than a")
elif a == b:
  print("a and b are equal")
```
Dalam contoh ini, a sama dengan b , jadi kondisi pertama tidak benar, tetapi kondisi elif benar, sehingga kita mencetak ke layar bahwa "a dan b sama".

###  code snipet 2 - Menguji beberapa kondisi
```
score = 75

if score >= 90:
  print("Grade: A")
elif score >= 80:
  print("Grade: B")
elif score >= 70:
  print("Grade: C")
elif score >= 60:
  print("Grade: D")
```
Dalam contoh ini, program memeriksa setiap kondisi secara berurutan. Karena skornya adalah 75, program akan mencetak "Nilai: C" (kondisi pertama yang bernilai benar).

###  code snipet 3 - Mengkategorikan kelompok usia
```
age = 25

if age < 13:
  print("You are a child")
elif age < 20:
  print("You are a teenager")
elif age < 65:
  print("You are an adult")
elif age >= 65:
  print("You are a senior")
```
Python mengevaluasi kondisi dari atas ke bawah dan berhenti di cabang pertama yang bernilai True.
###  code snipet 4 - Pencari hari dalam seminggu
```
day = 3

if day == 1:
  print("Monday")
elif day == 2:
  print("Tuesday")
elif day == 3:
  print("Wednesday")
elif day == 4:
  print("Thursday")
elif day == 5:
  print("Friday")
elif day == 6:
  print("Saturday")
elif day == 7:
  print("Sunday")
```
Setiap cabang memeriksa kecocokan persis dengan ==. Untuk day = 3, kondisi day == 3 terpenuhi dan mencetak Wednesday.
###  code snipet 5
```
hours = 5

if hours <= 1:
    print("Tarif: Rp5.000")
elif hours <= 3:
    print("Tarif: Rp10.000")
elif hours <= 6:
    print("Tarif: Rp15.000")
else:
    print("Tarif maksimal harian: Rp25.000")
```
Untuk hours = 5, kondisi <= 1 dan <= 3 bernilai False, lalu berhenti di elif hours <= 6: (True).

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
- W3schools. (n.d.) [Python Elif Statement]. https://www.w3schools.com/python/python_if_elif.asp
