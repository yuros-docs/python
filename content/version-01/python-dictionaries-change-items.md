---
date: 2026-12-29T09:00:00+07:00
title: "Change items"
group: "Python dictionaries"
sorts: 93
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Change items Translation"
---

## General
- **Change Values**: Nilai dari elemen tertentu dalam dictionary dapat diubah dengan menggunakan nama key yang ditulis di dalam tanda kurung siku []. Pengguna cukup menentukan key yang ingin diubah, kemudian memberikan nilai baru pada key tersebut.

- **Update Dictionary**: Metode update() digunakan untuk memperbarui dictionary dengan elemen dari argumen yang diberikan. Argumen tersebut harus berupa dictionary atau objek yang dapat diiterasi *(iterable)* dan memiliki pasangan key:value.

## Attribute
1. **[]**: Mengubah nilai elemen dengan menggunakan nama key.
2. **update()**: Memperbarui dictionary menggunakan elemen dari argumen yang diberikan.

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 16
}

siswa["umur"] = 17

print(siswa)
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Hijau"
}

buah["warna"] = "Merah"

print(buah)
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000
}

barang.update({"harga": 15000})

print(barang)
```
###  code snipet 4
```Python
murid = {
    "nama": "Andi",
    "kelas": 10
}

murid.update({"kelas": 11})

print(murid)
```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil",
    "harga": 2000,
    "stok": 10
}

produk["harga"] = 3000
produk["stok"] = 15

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
- W3Schools. (n.d.). Python - change dictionary items. https://www.w3schools.com/python/python_dictionaries_change.asp (Diakses pada 29 Desember 2026).