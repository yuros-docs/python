---
date: 2026-12-27
title: "Python Logical Operators"
group: "Python If...Else "
sorts: 5
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "If...Else -- Logical Operators Translation"
---

## General
Operator logika digunakan untuk menggabungkan beberapa pernyataan kondisi. Dalam Python, terdapat tiga jenis operator logika, yaitu:
- `and` Menghasilkan nilai True jika kedua kondisi bernilai benar.
- `or` Menghasilkan nilai True jika salah satu kondisi bernilai benar.
- `not` Membalikkan hasil suatu kondisi, yaitu mengubah True menjadi False dan sebaliknya.

## Attribute
- Operator `and` digunakan untuk menggabungkan dua kondisi. Kedua kondisi harus bernilai True agar hasil keseluruhannya bernilai True.
- Operator `or` digunakan untuk menggabungkan dua kondisi. Setidaknya satu kondisi harus bernilai True agar hasil keseluruhannya bernilai True.
- Operator `not` digunakan untuk membalikkan hasil dari suatu kondisi.
- Ketika beberapa operator logika digabungkan, Python mengevaluasinya dengan urutan berikut:
    1. not
    2. and
    3. or

## Example
###  code snipet 1
```python 
nilai = 90
kehadiran = 85

if nilai >= 75 and kehadiran >= 80:
    print("Siswa lulus")
``` 
Program memeriksa apakah nilai minimal 75 dan kehadiran minimal 80. Karena kedua kondisi benar, program menampilkan "Siswa lulus".
###  code snipet 2
```python
hari = "Minggu"

if hari == "Sabtu" or hari == "Minggu":
    print("Hari libur")
```
Program memeriksa apakah hari adalah Sabtu atau Minggu. Karena salah satu kondisi benar, program menampilkan "Hari libur".
###  code snipet 3
```python
hujan = False

if not hujan:
    print("Bisa bermain di luar")
```
Program memeriksa kondisi hujan. Karena nilainya False, operator not membalikkan hasilnya menjadi True, sehingga program menampilkan "Bisa bermain di luar".
###  code snipet 4
```python
umur = 20
mahasiswa = True
punya_kartu = False

if (umur < 18 or mahasiswa) and not punya_kartu:
    print("Perlu membuat kartu")
```
Program menggabungkan operator or, and, dan not untuk memeriksa beberapa kondisi. Karena mahasiswa bernilai True dan punya_kartu bernilai False, program menampilkan "Perlu membuat kartu". 
###  code snipet 5
```python
nilai = 80
hadir = True
tugas = False

if (nilai >= 75 and hadir) or not tugas:
    print("Kondisi terpenuhi")
```
Program menggabungkan operator and, or, dan not untuk memeriksa beberapa kondisi. Karena nilai minimal 75 dan hadir bernilai True, serta not tugas bernilai True, program menampilkan "Kondisi terpenuhi".

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
None

## Reference
- W3Schools. (n.d.). Python logical operators. https://www.w3schools.com/python/python_if_logical.asp (Diakses pada 27 Desember 2026).