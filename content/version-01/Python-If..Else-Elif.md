---
date: 2026-12-27
title: "Python Elif"
group: "Python If...Else"
sorts: 2
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python If..Else -- Elif Translation"
---

## General
elif merupakan kata kunci dalam Python yang digunakan untuk memeriksa kondisi lain ketika kondisi sebelumnya tidak terpenuhi.

Pernyataan elif memungkinkan program memeriksa beberapa kondisi secara berurutan. Ketika salah satu kondisi bernilai True, program akan menjalankan blok kode yang sesuai.

Python memeriksa kondisi dari atas ke bawah dan berhenti ketika menemukan kondisi pertama yang bernilai True. Setelah itu, kondisi berikutnya akan dilewati.

Dengan menggunakan elif, program dapat menentukan tindakan berdasarkan beberapa kondisi tanpa harus menggunakan banyak pernyataan if secara terpisah

## Attribute
**a. Kata Kunci elif**

Kata kunci elif digunakan untuk memeriksa kondisi tambahan apabila kondisi if atau elif sebelumnya bernilai *False*.

Jika kondisi elif bernilai True, program akan menjalankan blok kode yang sesuai.

**b. Multiple Elif Statements**

Python memungkinkan penggunaan beberapa pernyataan elif dalam satu rangkaian percabangan.

Setiap kondisi akan diperiksa secara berurutan hingga ditemukan kondisi pertama yang bernilai True.

**c. Cara Kerja elif**

Saat menggunakan `Elif`, Python akan mengevaluasi dari atas hingga bawah. Apabila hasil ditemukan, program tersebut akan dieksekusi dan program sisanya akan dibiarkan saja. 

**d. Penggunaan elif**

Elif digunakan apabila kita memiliki beberapa kondisi yang lebih rinci untuk diperiksa. *Pernyataan if kurang praktis dikarenakan pernyataan tersebut langsung terbaca dan berhenti memeriksa setelah menemukan kondisi yang benar.*

## Example
###  code snipet 1
```python
m = 67
n = 67
if m > n: 
    print("m are bigger than n")
elif m == n:
    print("m and n are same")
```
###  code snipet 2
```python
baterai = 50

if baterai >= 100:
    print("Baterai penuh")
elif baterai >= 75:
    print("Baterai hampir penuh")
elif baterai >= 50:
    print("Baterai cukup")
elif baterai >= 25:
    print("Baterai hampir habis")
```
###  code snipet 3
```python
cuaca = "cerah"

if cuaca == "mendung"
    print("Siapkan payung!")
elif cuaca == "hujan"
    print("Gunakan payung!")
elif cuaca == "cerah"
    print("Selamat tinggal payung!")
```
###  code snipet 4
```python
umur = 20 

if umur < 50:
    print("lansia")
elif umur < 25:
    print("dewasa")
elif umur < 15: 
    print("remaja")
```
###  code snipet 5
```python
ukuran = "medium"

if ukuran = "small":
    print("Harga minuman Rp.15.000")
elif ukuran = "medium":
    print("Harga minuman Rp.20.000")
elif ukuran = "regular":
    print("Harga minuman Rp.25.000")
elif ukuran = "large":
    print("Harga minuman Rp.30.000")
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
- W3Schools. (n.d.). Python elif statement. https://www.w3schools.com/python/python_if_elif.asp (Diakses pada 27 Desember 2026). 