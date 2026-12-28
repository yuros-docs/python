---
date: 2026-12-27
title: "Python Nested If"
group: "Python If...Else "
sorts: 6
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python If...Else -- Nested If Trnaslation"
---

## General
Nested If merupakan pernyataan if yang berada di dalam pernyataan if lainnya. Dengan Nested If, program dapat memeriksa beberapa kondisi secara bertahap.

Pada Nested If, kondisi paling luar akan diperiksa terlebih dahulu. Jika kondisi tersebut bernilai True, program akan melanjutkan pemeriksaan ke kondisi di dalamnya.

Setiap tingkat percabangan membuat proses pengambilan keputusan menjadi lebih mendalam. Nested If dapat memiliki beberapa tingkat percabangan sesuai kebutuhan. Namun, terlalu banyak tingkat percabangan dapat membuat kode lebih sulit dibaca.

## Attribute
**a. Nested If Statements**

*Nested If adalah pernyataan if yang berada di dalam pernyataan if lainnya.*
Kondisi if di bagian dalam **hanya akan diperiksa apabila kondisi if di bagian luar bernilai True.**

**b. How Nested If Works**

Nested If bekerja dengan memeriksa kondisi dari bagian paling luar menuju bagian dalam.

Setiap tingkat percabangan digunakan untuk memeriksa kondisi berikutnya sehingga proses pengambilan keputusan dilakukan secara bertahap.

**c. Multiple Levels of Nesting**

Nested If dapat memiliki beberapa tingkat percabangan sesuai kebutuhan. Namun, penggunaan terlalu banyak tingkat percabangan dapat membuat kode menjadi lebih sulit dibaca.

**d. Nested If vs Logical Operators**

Dalam beberapa kondisi, Nested If dapat disederhanakan menggunakan operator logika seperti and.

**Nested If:** Digunakan ketika kondisi di bagian dalam lebih kompleks atau bergantung pada kondisi luar. **Operator and:** Digunakan ketika kedua kondisi sederhana dan sama-sama penting.

Kedua cara tersebut dapat menghasilkan hasil yang sama. Pemilihannya bergantung pada logika yang digunakan dalam program.

## Example
###  code snipet 1
```python
angka = 15

if angka > 0:
    print("Angka positif")
    if angka > 10:
        print("Angka lebih dari 10")
```
Program memeriksa apakah angka lebih besar dari 0. Jika benar, program melanjutkan pemeriksaan apakah angka lebih besar dari 10. Karena kedua kondisi benar, kedua pesan ditampilkan.
###  code snipet 2
```python
umur = 19
punya_tiket = True

if umur >= 17:
    if punya_tiket:
        print("Boleh masuk")
    else:
        print("Harus membeli tiket")
else:
    print("Usia belum cukup")
```
Program memeriksa apakah umur minimal 17 tahun. Jika benar, program akan memeriksa apakah orang tersebut memiliki tiket. Karena kedua kondisi terpenuhi, program menampilkan "Boleh masuk".
###  code snipet 3
```python
nilai = 85
hadir = True
tugas = True

if nilai >= 75:
    if hadir:
        if tugas:
            print("Lulus")
        else:
            print("Tugas belum selesai")
    else:
        print("Tidak hadir")
else:
    print("Nilai belum cukup")
```
Program memeriksa nilai, kehadiran, dan tugas secara bertahap. Karena nilai minimal 75, siswa hadir, dan tugas sudah selesai, program menampilkan "Lulus".
###  code snipet 4
```python
saldo = 100000
harga = 50000

if saldo >= harga:
    if harga > 0:
        print("Pembelian berhasil")
```
Program memeriksa apakah saldo mencukupi harga barang. Jika benar, program melanjutkan pemeriksaan apakah harga lebih besar dari 0. Karena kedua kondisi terpenuhi, program menampilkan "Pembelian berhasil".
###  code snipet 5
```python
nilai = 88
tugas = True

if nilai >= 85:
    if tugas:
        print("Nilai A")
    else:
        print("Tugas belum selesai")
elif nilai >= 70:
    print("Nilai B")
else:
    print("Nilai C")
```
Program memeriksa apakah nilai minimal 85. Jika benar, program memeriksa apakah tugas sudah selesai. Karena nilai bernilai 88 dan tugas bernilai True, program menampilkan "Nilai A".

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
None

## Reference
- W3Schools. (n.d.). Python nested if. https://www.w3schools.com/python/python_if_nested_if.asp (Diakses pada 27 Desember 2026).