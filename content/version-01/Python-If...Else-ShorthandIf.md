---
date: 2026-12-27
title: "Python Shorthand If"
group: "Python If...Else "
sorts: 4
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python If...Else -- Shorthand If Translation"
---

## General
Apabila hanya memiliki satu pernyataan untuk diletakkan, bisa disimpan menjadi satu baris dengan pernyataan If. Masih dibutuhkannya colon (:) setelah pernyataan tersebut.

## Attribute
**a. Short Hand If**

Shorthand If digunakan untuk menuliskan pernyataan if dalam satu baris ketika hanya terdapat satu perintah yang akan dijalankan.

Meskipun ditulis dalam satu baris, **tanda titik dua (:) tetap diperlukan setelah kondisi if.**

**b. Short Hand If...Else**

Shorthand If...Else digunakan untuk menuliskan pernyataan if dan else dalam satu baris.

Penulisan ini menggunakan conditional expression atau ternary operator untuk menentukan tindakan berdasarkan kondisi yang diperiksa.

**c. Assign a Value With If...Else**

Shorthand If...Else dapat digunakan untuk memilih suatu nilai dan menyimpannya ke dalam variabel berdasarkan hasil pemeriksaan kondisi.

Bentuk penulisannya adalah:
```python
variable = value_if_true if condition else value_if_false
```
Jika kondisi bernilai True, variabel akan menerima nilai pertama. Jika kondisi bernilai False, variabel akan menerima nilai setelah else.

**d. Multiple Conditions on One Line**

Python memungkinkan beberapa conditional expression digabungkan dalam satu baris untuk menangani lebih dari dua kemungkinan hasil.

Namun, *penulisannya sebaiknya tetap singkat agar kode mudah dibaca.*

**e. Kapan menggunakan Shorthand If**

Shorthand If dan ternary operator sebaiknya digunakan ketika:

Kondisi dan tindakan yang dilakukan sederhana.
Penulisannya membuat kode lebih mudah dibaca.
Diperlukan pemberian nilai secara cepat berdasarkan suatu kondisi.

*Meskipun dapat membuat kode lebih singkat, Shorthand If sebaiknya tidak digunakan secara berlebihan pada kondisi yang kompleks.*

Untuk kode yang terdiri dari beberapa baris atau memiliki logika yang rumit, penggunaan pernyataan if-else biasa lebih disarankan agar kode tetap mudah dipahami.

## Example
###  code snipet 1
```python
stok = 0

print("Buku tersedia") if stok > 0 else print("Buku habis")
```
###  code snipet 2
```python
saldo = 75000

print("Saldo cukup") if saldo >= 50000 else print("Saldo tidak cukup")
```
###  code snipet 3
```python
kehadiran = "hadir"

print("Mahasiswa hadir") if kehadiran == "hadir" else print("Mahasiswa tidak hadir")
```
###  code snipet 4
```python
stok = 15

if stok > 0: print("Barang tersedia")
```
###  code snipet 5
```python
suhu = 38

if suhu > 37: print("Suhu tubuh tinggi")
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
- W3Schools. (n.d.). Python shorthand if. https://www.w3schools.com/python/python_if_shorthand.asp (Diakses pada 27 Desember 2026).