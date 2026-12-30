---
date: 2026-12-29T09:00:00+07:00
title: "Access items"
group: "Python dictionaries"
sorts: 92
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Access items"
---

## General
Access items menyediakan beberapa cara untuk mengakses elemen dalam dictionary, yaitu menggunakan nama key, metode get(), keys(), values(), items(), serta kata kunci in.

- **Accessing Items**: Elemen dalam dictionary dapat diakses dengan menggunakan nama key yang ditulis di dalam tanda kurung siku [].

    Selain itu, metode get() juga dapat digunakan untuk mengambil nilai dari key tertentu dengan hasil yang sama apabila key tersebut tersedia.

- **Get Keys**: Metode keys() digunakan untuk mendapatkan semua key yang terdapat dalam dictionary.

    Hasil dari metode keys() merupakan view dari dictionary. Artinya, jika terdapat perubahan pada dictionary, daftar key yang dihasilkan juga akan ikut diperbarui.

- **Get Values**: Metode values() digunakan untuk mendapatkan semua nilai yang terdapat dalam dictionary.

    Hasil dari metode values() juga merupakan view. Jika nilai dalam dictionary diubah atau terdapat elemen baru yang ditambahkan, hasil values() akan ikut diperbarui.

- **Get Items**: Metode items() digunakan untuk mendapatkan semua pasangan key:value dalam dictionary. Setiap pasangan ditampilkan dalam bentuk tuple.

    Hasil dari metode items() merupakan view dari elemen dictionary. Jika dictionary mengalami perubahan atau penambahan elemen, hasil items() juga akan ikut diperbarui.

- **Check if Key Exists**: Kata kunci in digunakan untuk memeriksa apakah suatu key terdapat dalam dictionary.

    Pemeriksaan ini dilakukan dengan menyebutkan nama key yang ingin diperiksa menggunakan in.

## Attribute
1. **[]**: Mengakses nilai berdasarkan nama key.
2. **get()**: Mengambil nilai dari key tertentu.
3. **keys()**: Mendapatkan semua key dalam dictionary.
4. **values()**: Mendapatkan semua nilai dalam dictionary.
5. **items()**: Mendapatkan pasangan key dan value dalam bentuk tuple.
6. **in**: Memeriksa keberadaan key dalam dictionary.

## Example
###  code snipet 1
```python
siswa = {
    "nama": "Dina",
    "umur": 17
}

print(siswa["nama"])
```
###  code snipet 2
```python
buah = {
    "nama": "Apel",
    "warna": "Merah"
}

print(buah.get("warna"))
```
###  code snipet 3
```python
buku = {
    "judul": "Python Dasar",
    "halaman": 100
}

print(buku.keys())
```
###  code snipet 4
```Python
barang = {
    "nama": "Pensil",
    "harga": 3000
}

print(barang.values())
```
###  code snipet 5
```Python
mahasiswa = {
    "nama": "Rina",
    "jurusan": "Informatika"
}

if "nama" in mahasiswa:
    print("Key nama tersedia")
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
- W3Schools. (n.d.). Python - access dictionary items. https://www.w3schools.com/python/python_dictionaries_access.asp (Diakses pada 29 Desember 2026).