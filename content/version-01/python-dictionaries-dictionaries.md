---
date: 2026-12-29T09:00:00+07:00
title: "Dictionaries"
group: "Python dictionaries"
sorts: 91
terms: "Python"
owner: Nadaa Rifdah Humaida 
description: "Python dictionaries -- Dictionaries Translation"
---

## General
Dictionary digunakan untuk menyimpan data dalam bentuk pasangan key:value (kunci dan nilai). Dictionary merupakan kumpulan data yang memiliki urutan (*ordered*), dapat diubah (*changeable*), dan tidak mengizinkan duplikasi key. Dictionary ditulis menggunakan tanda kurung kurawal {} serta memiliki key dan value.

- **Dictionary Items**: Elemen dalam dictionary disimpan dalam pasangan key:value. Setiap nilai dapat diakses menggunakan nama key yang sesuai.

- **Ordered or Unordered**: Sejak Python versi 3.7, dictionary memiliki urutan yang tetap (ordered). Sementara itu, pada Python versi 3.6 dan sebelumnya, dictionary tidak memiliki urutan tertentu (unordered).

    `Ordered` berarti elemen memiliki urutan yang sudah ditentukan dan urutan tersebut tidak berubah. `Unordered` berarti elemen tidak memiliki urutan tertentu sehingga tidak dapat diakses menggunakan indeks.

- **Changeable**:  Dictionary dapat diubah setelah dibuat. Artinya, pengguna dapat mengubah, menambahkan, atau menghapus elemen di dalamnya.

- **Duplicates Not Allowed**: Dictionary tidak dapat memiliki dua elemen dengan key yang sama. Jika terdapat key yang sama, nilai yang baru akan menggantikan nilai sebelumnya.

- **Dictionary Length**: Fungsi len() digunakan untuk mengetahui jumlah elemen yang terdapat dalam dictionary.

- **Dictionary Items - Data Types**: Nilai dalam dictionary dapat menggunakan berbagai tipe data, seperti:

        1. String
        2. Integer
        3. Boolean
        4. List
        5. type()

Dalam Python, dictionary memiliki tipe data dict. Fungsi type() dapat digunakan untuk mengetahui tipe data tersebut.

- **The dict() Constructor**: 
Selain menggunakan tanda kurung kurawal {}, dictionary juga dapat dibuat menggunakan konstruktor dict().

- **Python Collections (Arrays)**

    Python memiliki empat jenis tipe data koleksi:

    1. List: Koleksi yang memiliki urutan, dapat diubah, dan mengizinkan elemen duplikat.
    2. Tuple: Koleksi yang memiliki urutan, tidak dapat diubah, dan mengizinkan elemen duplikat.
    3. Set: Koleksi yang tidak memiliki urutan, tidak dapat diubah pada tingkat elemennya, tidak memiliki indeks, dan tidak mengizinkan elemen duplikat. Namun, elemen set dapat ditambahkan atau dihapus.
    4. Dictionary: Koleksi yang memiliki urutan, dapat diubah, dan tidak mengizinkan key duplikat.

## Attribute
Informasi pelengkap dari General: 

1. **Ordered**: Memiliki urutan sejak Python 3.7.
2. **Changeable**: Elemen dapat ditambahkan, diubah, atau dihapus.
3. **Duplicates**: Tidak mengizinkan key yang sama.
4. **Data Type**: dict
5. **Key dan Value**: Data disimpan dalam pasangan key:value.
6. **Length**: Jumlah elemen dapat dihitung menggunakan len().

## Example
###  code snipet 1
```python
mahasiswa = {
    "nama": "Rina",
    "umur": 20,
    "jurusan": "Informatika"
}

print(mahasiswa)
```
###  code snipet 2
```python
buah = {
    "nama": "Mangga",
    "warna": "Kuning"
}

print(buah["warna"])
```
###  code snipet 3
```python
barang = {
    "nama": "Buku",
    "harga": 10000
}

barang["harga"] = 15000

print(barang)
```
###  code snipet 4
```Python
siswa = {
    "nama": "Andi",
    "kelas": 10,
    "umur": 16
}

print(len(siswa))
```
###  code snipet 5
```Python
hewan = dict(
    nama="Kucing",
    kaki=4,
    warna="Putih"
)

print(hewan)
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
- W3Schools. (n.d.). Python dictionaries. https://www.w3schools.com/python/python_dictionaries.asp (Diakses pada 29 Desember 2026).