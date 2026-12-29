---
date: 2026-12-27T22:33:00+07:00
title: "python match"
group: "python"
sorts: 73
terms: "programing"
owner: harsya firmansyah
description: "details on the python “match” function"
---

## General
Pernyataan *match* digunakan untuk melakukan tindakan berbeda berdasarkan kondisi yang berbeda. Daripada menulis banyak if..else 
pernyataan, dapat juga menggunakan pernyataan match. Pernyataan match memilih salah satu dari banyak blok kode yang akan dieksekusi. 
Cara kerja match sebagai berikut:
- Ekspresi match dievaluasi sekali.
- Nilai ekspresi tersebut dibandingkan dengan nilai masing-masing case.
- Jika ditemukan kecocokan, blok kode yang terkait akan dieksekusi.

Gunakan karakter garis bawah (_) sebagai nilai kasus terakhir jika ingin blok kode dieksekusi ketika tidak ada kecocokan lain.
Gunakan karakter pipa (|) sebagai operator "atau" dalam evaluasi kasus untuk memeriksa kecocokan lebih dari satu nilai dalam satu kasus.
Dapat ditambahkan pernyataan *if* dalam evaluasi kasus sebagai pengecekan kondisi tambahan.

## Attribute
Nilai (_) akan selalu cocok, jadi penting untuk menempatkannya sebagai kasus terakhir agar berfungsi sebagai kasus default.

## Example

Conain of example of code

###  code snipet 1 - Mencocokkan hari
```
day = 4
match day:
  case 1:
    print("Monday")
  case 2:
    print("Tuesday")
  case 3:
    print("Wednesday")
  case 4:
    print("Thursday")
  case 5:
    print("Friday")
  case 6:
    print("Saturday")
  case 7:
    print("Sunday")
```
Mencocokkan nilai day dengan angka 1 sampai 7 menggunakan match/case, lalu mencetak nama hari yang sesuai (Thursday).
  
###  code snipet 2
```
day = 4
match day:
  case 6:
    print("Today is Saturday")
  case 7:
    print("Today is Sunday")
  case _:
    print("Looking forward to the Weekend")
```
Mengecek apakah day adalah akhir pekan (6 atau 7), dan memakai wildcard _ sebagai jalur cadangan jika tidak cocok.

###  code snipet 3
```
day = 4
match day:
  case 1 | 2 | 3 | 4 | 5:
    print("Today is a weekday")
  case 6 | 7:
    print("I love weekends!")
```
Mengelompokkan beberapa nilai dalam satu case memakai operator | untuk membedakan hari kerja dan akhir pekan.

###  code snipet 4
```
month = 5
day = 4
match day:
  case 1 | 2 | 3 | 4 | 5 if month == 4:
    print("A weekday in April")
  case 1 | 2 | 3 | 4 | 5 if month == 5:
    print("A weekday in May")
  case _:
    print("No match")
```
Menambahkan guard (if) pada pola case agar pencocokan hari kerja juga mempertimbangkan nilai month.

###  code snipet 5
```
month = 5
day = 6
match (month, day):
  case (5, 6 | 7):
    print("Weekend in May")
  case (m, d) if d in (6, 7):
    print(f"Weekend in month {m}")
  case _:
    print("Regular day")
```
Mencocokkan tuple (month, day) sekaligus menangkap nilai bulan dan hari ke variabel dengan guard untuk mendeteksi akhir pekan di luar bulan Mei.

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
- W3schools. (n.d.) [Python Match]. https://www.w3schools.com/python/python_match.asp


