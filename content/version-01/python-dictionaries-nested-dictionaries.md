---
date: 2026-12-29
title: "Nested dictionaries"
group: "Python dictionaries"
sorts: 11
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Nested dictionaries Translation"
---

## General
Nested dictionaries dapat digunakan untuk menyimpan beberapa dictionary di dalam satu dictionary utama.
- **Nested Dictionaries**, Nested dictionaries dapat dibuat dengan dua cara:

    1. Membuat dictionary di dalam dictionary secara langsung. Dictionary utama berisi beberapa key yang masing-masing memiliki dictionary sebagai nilainya.
    2. Menggabungkan dictionary yang sudah dibuat. Beberapa dictionary dibuat terlebih dahulu secara terpisah, kemudian dimasukkan ke dalam dictionary baru.

    Kedua cara tersebut menghasilkan struktur dictionary yang berisi dictionary lainnya.

- **Access Items in Nested Dictionaries**: Elemen dalam nested dictionaries dapat diakses menggunakan nama key, dimulai dari dictionary paling luar. Untuk mengambil nilai tertentu, pengguna perlu menyebutkan key dictionary luar, kemudian key dari dictionary di dalamnya menggunakan tanda kurung siku [].

- **Loop Through Nested Dictionaries**: Perulangan pada nested dictionaries dapat dilakukan menggunakan metode items(). Metode items() digunakan untuk mengakses key dan value dari dictionary utama.

Selanjutnya, perulangan for dapat digunakan untuk mengakses setiap key dan value yang terdapat dalam dictionary di dalamnya.

## Attribute
1. **Nested Dictionary**: Dictionary yang berisi dictionary lainnya.
2. **[]**: Mengakses elemen nested dictionary menggunakan nama key.
3. **items()**: Mengambil pasangan key dan value dari dictionary.
4. **for**: Melakukan perulangan untuk mengakses elemen dalam nested dictionaries.

## Example
###  code snipet 1
```python
siswa = {
    "siswa1": {
        "nama": "Dina",
        "umur": 17
    },
    "siswa2": {
        "nama": "Rina",
        "umur": 16
    }
}
```
###  code snipet 2
```python
buku1 = {
    "judul": "Python Dasar",
    "halaman": 100
}

buku2 = {
    "judul": "Belajar HTML",
    "halaman": 80
}

koleksi = {
    "buku1": buku1,
    "buku2": buku2
}
```
###  code snipet 3
```python
produk = {
    "barang1": {
        "nama": "Pensil",
        "harga": 2000
    },
    "barang2": {
        "nama": "Buku",
        "harga": 10000
    }
}
```
###  code snipet 4
```Python
mahasiswa = {
    "mhs1": {
        "nama": "Andi",
        "semester": 2
    },
    "mhs2": {
        "nama": "Budi",
        "semester": 4
    }
}
mahasiswa["mhs2"]["semester"]
```
###  code snipet 5
```Python
buah = {
    "buah1": {
        "nama": "Apel",
        "warna": "Merah"
    },
    "buah2": {
        "nama": "Pisang",
        "warna": "Kuning"
    }
}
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
- W3Schools. (n.d.). Python - nested dictionaries. https://www.w3schools.com/python/python_dictionaries_nested.asp (Diakses pada 29 Desember 2026)