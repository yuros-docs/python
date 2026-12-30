---
date: 2026-12-29T09:00:00+07:00
title: "Add items"
group: "Python dictionaries"
sorts: 7
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Add items Translation"
---

## General
- **Adding Items**: Menambahkan elemen ke dalam dictionary dilakukan dengan membuat key baru dan memberikan nilai pada key tersebut. Key baru ditulis menggunakan tanda kurung siku [], kemudian diikuti dengan nilai yang ingin ditambahkan.

- **Update Dictionary**: Metode update() digunakan untuk memperbarui dictionary dengan elemen dari argumen yang diberikan. Jika elemen yang diberikan belum ada dalam dictionary, elemen tersebut akan ditambahkan. Argumen pada metode update() harus berupa dictionary atau objek yang dapat diiterasi (*iterable*) dan memiliki pasangan key:value.

## Attribute
1. **[]**: Menambahkan elemen baru dengan membuat key dan memberikan nilai.
2. **update()**: Memperbarui dictionary dan menambahkan elemen jika belum tersedia..

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17
}

siswa["kelas"] = 11

print(siswa)
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "harga": 5000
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

barang.update({"stok": 20})

print(barang)
```
###  code snipet 4
```Python
mahasiswa = {
    "nama": "Rina",
    "semester": 3
}

mahasiswa.update({"jurusan": "Informatika"})

print(mahasiswa)
```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil"
}

produk["harga"] = 2000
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
- W3Schools. (n.d.). Python - add dictionary items. https://www.w3schools.com/python/python_dictionaries_add.asp (Diakses pada 29 Desember 2026).
