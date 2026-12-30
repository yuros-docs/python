---
date: 2026-12-29T09:00:00+07:00
title: "set methods"
group: "Python sets"
sorts: 77
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "mentranslasi python sets -- set methods"
---

## General
Python memiliki berbagai metode bawaan (built-in methods) yang dapat digunakan pada set. Metode-metode ini digunakan untuk menambah, menghapus, menyalin, memperbarui, dan melakukan operasi antara dua set atau lebih.

beberapa metode yang dapat digunakan didalam python sets:

1. add () : Menambahkan elemen ke dalam set.
2. clear() : Menghapus semua elemen dari set.
3. copy() : Menghasilkan salinan dari set.
4. difference() : Menghasilkan set yang berisi perbedaan antara dua set atau lebih.
5. intersection() : Menghasilkan set yang berisi irisan dari dua set.
6. union()  : Menghasilkan set yang berisi gabungan beberapa set.

## Attribute
(hanya terdapat metode yang dapat digunakan pada python sets)

## Example
###  code snipet 1
```python
buah = {"apel", "mangga"}
buah.add("jeruk")

print(buah)
```
###  code snipet 2
```python
angka = {2, 4, 6, 8}
angka.clear()

print(angka)
```
###  code snipet 3
```python
a = {1, 2, 3, 4}
b = {3, 4, 5}

hasil = a.difference(b)
print(hasil)
```
###  code snipet 4
```Python
a = {10, 20, 30}
b = {20, 30, 40}

hasil = a.intersection(b)
print(hasil)
```
###  code snipet 5
```Python
a = {1, 3, 5}
b = {2, 4, 6}

hasil = a.union(b)
print(hasil)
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
- W3Schools. (n.d.). Python - set methods. https://www.w3schools.com/python/python_sets_methods.asp (Diakses pada 29 Desember 2026).
