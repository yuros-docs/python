---
date: 2026-12-29T09:00:00+07:00 
title: "Remove items"
group: "Python dictionaries"
sorts: 8
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Remove items Translation"
---

## General
1. **Metode pop()**: Metode pop() digunakan untuk menghapus elemen dari dictionary berdasarkan nama key yang ditentukan.

2. **Metode popitem()**: Metode popitem() digunakan untuk menghapus elemen terakhir yang dimasukkan ke dalam dictionary.

3. **Kata Kunci del**: Kata kunci del digunakan untuk menghapus elemen berdasarkan nama key tertentu. 

4. **Metode clear()**: Metode clear() digunakan untuk mengosongkan seluruh elemen dalam dictionary. 

## Attribute
Isinya sama seperti di bagian General. 

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17,
    "kelas": 11
}

siswa.pop("umur")

print(siswa)
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Merah",
    "harga": 5000
}

buah.popitem()

print(buah)
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000,
    "stok": 20
}

del barang["stok"]

print(barang)
```
###  code snipet 4
```Python
mahasiswa = {
    "nama": "Rina",
    "jurusan": "Informatika"
}

del mahasiswa
```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil",
    "harga": 2000,
    "stok": 15
}

produk.clear()

print(produk)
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
- W3Schools. (n.d.). Python - remove dictionary items. https://www.w3schools.com/python/python_dictionaries_remove.asp (Diakses pada 29 Desember 2026).
