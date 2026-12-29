---
date: 2026-12-29T09:00:00+07:00
title: "Loop dictionaries"
group: "Python dictionaries"
sorts: 9
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Loop dictionaries Translation"
---

## General
Ketika melakukan perulangan langsung pada dictionary, hasil yang diperoleh adalah key dari dictionary tersebut. Namun, terdapat beberapa cara untuk menampilkan value maupun key dan value secara bersamaan. 
1. **Perulangan Menggunakan for**: Perulangan for dapat digunakan untuk menampilkan seluruh nama key dalam dictionary satu per satu. Selain menampilkan key, perulangan for juga dapat digunakan untuk menampilkan value dengan mengakses nilai berdasarkan key menggunakan tanda kurung siku [].

2. **Perulangan Menggunakan values()**: Metode values() digunakan untuk mengambil seluruh value dalam dictionary.
Dengan menggabungkan metode values() dan perulangan for, setiap value dapat ditampilkan satu per satu.

3. **Perulangan Menggunakan keys()**: Metode keys() digunakan untuk mengambil seluruh key dalam dictionary. Metode ini dapat digunakan bersama perulangan for untuk menampilkan setiap key secara berurutan.

4. **Perulangan Menggunakan items()**: Metode items() digunakan untuk mengambil key dan value dari dictionary secara bersamaan. Dengan menggunakan perulangan for, setiap pasangan key dan value dapat ditampilkan dalam satu perulangan.

## Attribute
1. **for**: Melakukan perulangan pada dictionary.
2. **for dengan []**: Menampilkan value berdasarkan key dalam perulangan.
3. **values()**: Mengambil seluruh value dalam dictionary.
4. **keys()**: Mengambil seluruh key dalam dictionary.
5. **items()**: Mengambil key dan value secara bersamaan.

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17
}

for x in siswa:
    print(x)
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Merah"
}

for x in buah:
    print(buah[x])
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000
}

for x in barang.values():
    print(x)
```
###  code snipet 4
```Python
mahasiswa = {
    "nama": "Rina",
    "jurusan": "Informatika"
}

for x in mahasiswa.keys():
    print(x)
```
###  code snipet 5
```Python
produk = {
    "nama": "Pensil",
    "harga": 2000
}

for x, y in produk.items():
    print(x, y)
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
- W3Schools. (n.d.). Python - loop dictionaries. https://www.w3schools.com/python/python_dictionaries_loop.asp (Diakses pada 29 Desember 2026).
