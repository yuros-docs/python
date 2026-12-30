---
date: 2026-12-27T22:32:00+07:00
title: "python if-else-code-challenge"
group: "python"
sorts: 72
terms: "programing"
owner: harsya firmansyah
description: "questions that are basic challenges"
---

## General
```
age = 20

if age < 13:
  print("Child")
elif age < 18:
  print("Teenager")
else:
  print("Adult")

status = "Senior" if age >= 60 else ("Adult" if age >= 18 else "Minor")
print("Status:", status)
```
- Blok if–elif–else: Mengklasifikasikan age = 20 ke "Adult" karena tidak memenuhi batas usia kurang dari 13 maupun kurang dari 18.
- Shorthand if (ekspresi kondisional): Menetapkan kategori tambahan ("Senior", "Adult", atau "Minor") ke status dalam satu baris lalu mencetaknya.

## Attribute
Catatan tambahan: Dalam soal berbasis rentang atau prioritas, biasanya menekankan bahwa cabang pertama yang bernilai True akan dieksekusi dan sisanya dilewati—sehingga urutan kondisi memengaruhi hasil akhir.

## Example

###  code snipet 1
```
age = 20
```
Membuat variabel age dengan nilai awal 20.

###  code snipet 2
```
if age < 13:
  print("Child")
```
Mencetak "Child" jika nilai age kurang dari 13.

###  code snipet 3
```
elif age < 18:
  print("Teenager")
```
Mencetak "Teenager" sebagai cabang lanjutan jika kondisi sebelumnya salah dan age kurang dari 18.

###  code snipet 4
```
else:
  print("Adult")
```
Mencetak "Adult" sebagai jalur akhir jika semua kondisi sebelumnya bernilai False.

###  code snipet 5
```
status = "Dewasa" if age >= 18 else "Belum dewasa"
print(status)
```
Menentukan nilai status dalam satu baris menggunakan shorthand if, lalu mencetak hasilnya.

## Security and Privacy
Tidak berdampak langsung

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
-  W3schools. (n.d.) [Challenge: If...Else Basics]. https://www.w3schools.com/python/python_challenges_if_basics.asp



