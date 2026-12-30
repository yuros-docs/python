---
date: 2026-12-29T09:00+07:00
title: "Dictionary methods"
group: "Python dictionaries"
sorts: 12
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Dictionary methods Translation"
---

## General
Python memiliki berbagai metode bawaan (built-in methods) yang dapat digunakan pada dictionary. 
1. **clear()**: Menghapus semua elemen dari dictionary.
2. **copy()**: Menghasilkan salinan dari dictionary.
3. **fromkeys()**: Menghasilkan dictionary dengan key dan value yang ditentukan.
4. **get()**: Menghasilkan nilai dari key yang ditentukan.
5. **items()**:	Menghasilkan daftar yang berisi tuple untuk setiap pasangan key dan value.
6. **keys()**: Menghasilkan daftar yang berisi seluruh key dalam dictionary.
7. **pop()**: Menghapus elemen berdasarkan key yang ditentukan.
8. **popitem()**: Menghapus pasangan key dan value yang terakhir dimasukkan.
9. **setdefault()**: Menghasilkan nilai dari key yang ditentukan. Jika key tidak ada, key tersebut akan ditambahkan dengan nilai yang ditentukan.
10. **update()**: Memperbarui dictionary menggunakan pasangan key dan value yang ditentukan.
11. **values()**: Menghasilkan daftar seluruh value dalam dictionary.

## Attribute
(hanya terdapat metode yang dapat digunakan pada python sets)

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17
}
siswa.clear()
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Merah"
}
salinan = buah.copy()
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000
}
harga_barang = barang.get("harga")
```
###  code snipet 4
```Python
mahasiswa = {
    "nama": "Rina",
    "semester": 3,
    "jurusan": "Informatika"
}
mahasiswa.pop("semester")
```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil",
    "harga": 2000
}
produk.update({"harga": 3000})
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
- W3Schools. (n.d.). Python - dictionary methods. https://www.w3schools.com/python/python_dictionaries_methods.asp (Diakses pada 29 Desember 2026).
