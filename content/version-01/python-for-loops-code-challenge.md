---
date: 2026-12-28T22:39:00+07:00
title: "python for loops code challenge"
group: "python"
sorts: 78
terms: "programing"
owner: harsya firmansyah
description: "questions that are basic challenges"
---

## General
```
fruits = ["apel", "pisang", "ceri"]

for x in fruits:
  print(x)
  if x == "pisang":
    break

for i in range(3):
  print(i)

for fruit in fruits:
  if fruit == "pisang":
    continue
  print(fruit)
```
Menggabungkan pembuatan list fruits, perulangan for yang berhenti saat "pisang" memakai break, perulangan berbasis range(3), serta perulangan for yang melewati "pisang" memakai continue.

## Attribute
Catatan: for loops biasanya mengaitkan perulangan dengan penghentian dini (break), dan pelompatan iterasi (continue),

## Example

###  code snipet 1
```
fruits = ["apel", "pisang", "ceri"]
```
Membuat list bernama fruits yang berisi "apel", "pisang", dan "ceri".

###  code snipet 2
```
for x in fruits:
  print(x)
```
Mengiterasi setiap item di fruits dan mencetaknya satu per satu.

###  code snipet 3
```
if x == "pisang":
    break
```
Menghentikan perulangan for secara langsung ketika nilai x sama dengan "pisang".

###  code snipet 4
```
for i in range(3):
  print(i)
```
Menggunakan range(3) untuk mengulang blok kode sebanyak 3 kali dan mencetak angka 0, 1, serta 2.

###  code snipet 5
```
for fruit in fruits:
  if fruit == "pisang":
    continue
  print(fruit)
```
Melewati pencetakan "pisang" memakai continue sambil tetap mencetak item lainnya pada fruits.

## Security and Privacy
Tidak ada dampak langsung

## Technical Summary
-

## Spesifications
Tidak ada dampak langsung

## Compability
| Alat Bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| Sphinx | Ya |
| OpenAPI | Ya |

## Reference
- W3schools. (n.d.) [Python For Loops Code Challenge]. https://www.w3schools.com/python/python_challenges_for_loops.asp

