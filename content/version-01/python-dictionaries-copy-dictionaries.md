---
date: 2026-12-29
title: "Copy dictionaries"
group: "Python dictionaries"
sorts: 10
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Copy dictionaries Translation"
---

## General
Dictionary tidak dapat disalin hanya dengan menggunakan penulisan `dict2 = dict1`. Hal ini karena `dict2` hanya menjadi referensi dari `dict1`, sehingga perubahan yang dilakukan pada `dict1` secara otomatis juga akan terjadi pada `dict2.`

## Attribute
1. **copy()**: Membuat salinan dictionary menggunakan metode bawaan dictionary.
2. **dict()**: Membuat salinan dictionary menggunakan fungsi bawaan Python.
3. **dict2 = dict1**: Membuat referensi ke dictionary asal, bukan salinan dictionary.
## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17
}

salinan = siswa.copy()

print(salinan)
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Merah"
}

salinan = dict(buah)

print(salinan)
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000
}

barang_baru = barang.copy()

print(barang_baru)
```
###  code snipet 4
```Python
mahasiswa = {
    "nama": "Rina",
    "semester": 3
}
 
data_baru = dict(mahasiswa)
 
print(data_baru)

```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil",
    "harga": 2000
}

produk_baru = produk

produk["harga"] = 3000

print(produk_baru)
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
- W3Schools. (n.d.). Python - copy dictionaries. https://www.w3schools.com/python/python_dictionaries_copy.asp (Diakses pada 29 Desember 2026).