---
date: 2026-12-27
title: "Python If"
group: "Python If...Else"
sorts: 1
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python If...Else -- If Translation"
---

## General
Python mendukung berbagai kondisi logika yang biasa digunakan dalam matematika, seperti sama dengan, tidak sama dengan, lebih kecil, lebih besar, serta perbandingan lainnya.

Kondisi tersebut dapat digunakan dalam berbagai cara, terutama pada pernyataan if dan perulangan.

Pernyataan if digunakan untuk memeriksa suatu kondisi yang menghasilkan nilai True atau False. Jika kondisi bernilai True, blok kode di dalam if akan dijalankan. Sebaliknya, jika kondisi bernilai False, blok kode tersebut akan dilewati.

Dalam Python, pernyataan if ditulis menggunakan kata kunci `if`.

## Attribute
**a. Kondisi Logika (Logical Conditions)**

Python mendukung beberapa operator perbandingan yang digunakan untuk memeriksa kondisi, yaitu:
```
   Sama dengan: a == b
    Tidak Sama Dengan: a != b
    Kurang dari: a < b
    Kurang dari atau sama dengan: a <= b
    Lebih besar dari: a > b
    Lebih besar dari atau sama dengan: a >= b
```
**b. Cara Kerja Pernyataan if**

Pernyataan if memeriksa suatu kondisi untuk menentukan apakah blok kode akan dijalankan.

Jika kondisi bernilai `True`, blok kode dijalankan.
Jika kondisi bernilai `False`, blok kode dilewati.

**c. Indentation (Indentasi)**

Python menggunakan Indentansi *(spasi diawal baris)* untuk menentukan cakupan kode. Apabila Pernyataan `If` tidak menggunakan Indentansi, maka akan menimbulkan *eror/kesalahan*. Penggunaan Identansi juga **harus konsisten** dengan menggunakan tab yang sama.

**d. Multiple Statements in If Block**

Pernyataan if dapat berisi lebih dari satu perintah. Semua perintah di dalam blok if harus menggunakan tingkat indentasi yang sama.

*Jika kondisi if terpenuhi, seluruh perintah dalam blok tersebut akan dijalankan.*

**e. Using Variables in Conditions**

Variabel Boolean dapat digunakan secara langsung dalam pernyataan if tanpa memerlukan operator perbandingan.

Python juga dapat mengevaluasi berbagai jenis nilai sebagai `True` atau `False`.
```python
Angka 0, string kosong (""), None, dan koleksi kosong dianggap False.
Nilai lainnya dianggap True, termasuk angka positif, angka negatif, dan string yang tidak kosong.
```
Sebagai contoh, string *"False"* tetap dianggap *True* karena merupakan string yang tidak kosong.

## Example
###  code snipet 1
```python
m = 67
n = 67
if m == n: 
    print("m dan n bernilai sama!")
```
###  code snipet 2
```python
baterai = 50

if baterai <= 100:
    print("Charge baterainya!")
```
###  code snipet 3
```python
umur = 20 

if umur > 19:
    print("Dewasa")
```
###  code snipet 4
```Python
stok buku  = 20

if stok buku > 5:
    print("Buku tersedia!")
```
###  code snipet 5
```Python
kata sandi = "12345"

if kata sandi == "12345":
    print("Kata sandi benar!")
```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
None 

## Reference
- W3Schools. (n.d.). Python if statement. https://www.w3schools.com/python/python_conditions.asp (Diakses pada 27 Desember 2026).