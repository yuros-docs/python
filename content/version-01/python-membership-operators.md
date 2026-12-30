---
date : 2026-12-29T23:00:21+07:00
title: python-operators
group: membership-operators
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Membership Operators yang membahas penggunaan operator in dan not in untuk memeriksa keberadaan suatu nilai dalam objek atau urutan.
---

## General 
Membership Operators (Operator Keanggotaan)
Operator keanggotaan digunakan untuk menguji apakah suatu urutan terdapat dalam suatu objek
| Operator | Deskripsi                                                                  | Contoh    |
| :------- | :------------------------------------------------------------------------- | :-------- |
| in       | Mengembalikan True jika nilai yang ditentukan terdapat dalam objek        | x in y    |
| not in   | Mengembalikan True jika nilai yang ditentukan tidak terdapat dalam objek  | x not in y |


## Attribute
Membership Operators  
IN Operator (`in`)  
NOT IN Operator (`not in`)  
Membership Testing  
Sequence Objects  
String  
List  
Boolean Values (`True` dan `False`)

## Example
Contoh penggunaan Python Membership Operators dalam Python meliputi pemeriksaan keberadaan suatu nilai dalam list dan string menggunakan operator `in` dan `not in`.

### Code Snipet 1
```python
buah = ["mangga", "jeruk", "anggur"]
         print("jeruk" in buah)
         hasil :
         True
```

### Code Snipet 2
```python
      buah = ["apel", "pisang", "ceri"]
         print("nanas" not in buah)
         hasil :
         True
```
### Code Snipet 3
```python
teks = "Halo Dunia"
      print("H" in teks)
      print("halo" in teks)
      print("z" not in teks)
      hasil :
      True
      False
      True
```
### Code Snipet 4
```python
teks = "Perpustakaan"
         print("P" in teks)
         print("buku" in teks)
         print("z" not in teks)
         hasil :
         True
         False
         True
```

### Code Snipet 5
```python
teks : "Bunga Mawar"
         print("M" in teks)
         print("melati" in teks)
         print("z" not in teks)
         hasil :
         True
         False
         True
```
## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Python Membership Operators digunakan untuk memeriksa apakah suatu nilai terdapat atau tidak terdapat dalam sebuah objek atau urutan. Operator yang digunakan adalah `in` dan `not in`. Hasil pemeriksaan berupa nilai Boolean, yaitu `True` atau `False`.

## Spesifications
Menggunakan operator keanggotaan `in` dan `not in`, objek list dan string, variabel, nilai teks, serta fungsi `print()` untuk menampilkan hasil pemeriksaan keanggotaan.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Operator | Membership Operators |
| Operator IN | `in` |
| Operator NOT IN | `not in` |
| Fungsi IN | Memeriksa keberadaan nilai dalam objek |
| Fungsi NOT IN | Memeriksa ketidakberadaan nilai dalam objek |
| Tipe Objek | List dan String |
| Tipe Hasil | Boolean (`True` dan `False`) |
| Fungsi Pendukung | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python membership operators*. https://www.w3schools.com/python/python_operators_membership.asp
