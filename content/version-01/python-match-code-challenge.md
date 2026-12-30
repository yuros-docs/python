---
date: 2026-12-27T22:35:00+07:00
title: "python match code challenge"
group: "python"
sorts: 74
terms: "programing"
owner: harsya firmansyah
description: "questions that are basic challenges"
---

## General
```
day = 3

match day:
  case 3:
    print("Wednesday")
  case _:
    print("Other day")
```
Menggabungkan inisialisasi day = 3 dengan blok match/case sehingga mencetak "Wednesday" karena cocok dengan case 3

## Attribute
Catatan: Baris case dapat dilengkapi kondisi tambahan memakai if sehingga pola hanya dieksekusi bila nilainya cocok sekaligus memenuhi syarat logika tersebut.

## Example

###  code snipet 1
```
day = 3
```
Membuat variabel day dengan nilai 3.

###  code snipet 2
```
match day:
```
Memulai blok pencocokan pola match untuk mengevaluasi nilai pada variabel day.

###  code snipet 3
```
case 3:
    print("Wednesday")
```
Menjalankan print("Wednesday") ketika nilai day cocok dengan 3.

###  code snipet 4
```
case _:
    print("Other day")
```
Menjalankan print("Other day") sebagai wildcard cadangan jika tidak ada case sebelumnya yang cocok.

###  code snipet 5
```
match day:
  case 1 | 2 | 3 | 4 | 5 as workday:
    print(f"Weekday #{workday}")
  case 6 | 7:
    print("Weekend")
```
Mencocokkan rentang hari kerja dengan | sekaligus mengikat nilainya ke variabel workday memakai as untuk dicetak.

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
- W3schools. (n.d.) [Python Match Code Challenge]. https://www.w3schools.com/python/python_challenges_match.asp



