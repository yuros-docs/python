---
date: 2026-12-30T08:00:00+07:00
title: python-lists
group: Python-lists
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Lists yang membahas pembuatan daftar, karakteristik list, panjang daftar, tipe data item, fungsi type(), dan konstruktor list().
---

## General

List (Daftar)
List digunakan untuk menyimpan banyak item dalam satu variabel. List merupakan salah satu dari empat tipe data koleksi bawaan Python, yaitu List, Tuple, Set, dan Dictionary.
Daftar dibuat menggunakan tanda kurung siku (`[]`). List merupakan koleksi yang terurut dan dapat diubah (mutable), serta memungkinkan adanya anggota duplikat.

Python Collections (Arrays)
Terdapat empat tipe data koleksi dalam bahasa pemrograman Python:
List adalah koleksi yang terurut dan dapat diubah. Memungkinkan adanya anggota duplikat.
Tuple adalah koleksi yang terurut dan tidak dapat diubah. Memungkinkan adanya anggota duplikat.
Set adalah koleksi yang tidak terurut, tidak dapat diubah, dan tidak memiliki anggota duplikat.
Dictionary adalah koleksi yang terurut dan dapat diubah. Tidak memiliki anggota duplikat berdasarkan key.
*Item dalam Set tidak dapat diubah setelah ditetapkan, tetapi dapat dihapus atau ditambahkan.*
**Mulai Python versi 3.7, Dictionary mempertahankan urutan penyisipan. Pada Python versi 3.6 dan sebelumnya, Dictionary tidak dijamin terurut.**
Saat memilih tipe koleksi, penting untuk memahami karakteristik masing-masing tipe agar dapat menentukan jenis koleksi yang sesuai dengan kebutuhan data.

List Length (Panjang Daftar)
Untuk menentukan jumlah item yang terdapat dalam sebuah daftar, gunakan fungsi `len()`.

List Items - Data Types (Daftar Item - Tipe Data)
Item dalam List dapat memiliki tipe data apa pun, seperti String, Integer, dan Boolean. Satu List juga dapat menyimpan beberapa tipe data sekaligus.
type() Function
Dari sudut pandang Python, List merupakan objek dengan tipe data `list`. Fungsi `type()` digunakan untuk mengetahui tipe data suatu objek.

The list() Constructor
Konstruktor `list()` dapat digunakan untuk membuat daftar baru dengan mengubah iterable menjadi List.

## Attribute

List  
Python Collections  
List Items  
List Length  
List Data Types  
String  
Integer  
Boolean  
type() Function  
list() Constructor  
Mutable Collection  
Ordered Collection  
Duplicate Items

## Example
Contoh berikut menunjukkan pembuatan List, penggunaan item duplikat, fungsi `len()`, berbagai tipe data, fungsi `type()`, dan konstruktor `list()`.

### Code Snipet 1

```python
buah = ["apel", "pisang", "ceri"]
print(buah) 
Hasil: text
['apel', 'pisang', 'ceri']
``` 

### Code Snipet 2

```python
buah = ["apel", "pisang", "ceri", "apel"]
print(buah)
Hasil: text
['apel', 'pisang', 'ceri', 'apel']
```

### Code Snipet 3

```python
buah = ["apel", "pisang", "ceri"]
print(len(buah))
Hasil:text
3
```

### Code Snipet 4

```python
daftar1 = ["apel", "pisang", "ceri"]
daftar2 = [1, 5, 7, 9, 3]
daftar3 = [True, False, False]
print(daftar1)
print(daftar2)
print(daftar3)
Hasil: text
['apel', 'pisang', 'ceri']
[1, 5, 7, 9, 3]
[True, False, False]
```

### Code Snipet 5
```python
daftar = ["abc", 34, True, 40, "laki-laki"]
print(daftar)
Hasil: text
['abc', 34, True, 40, 'laki-laki']
```
### Code Snipet 6
```python
daftar = ["apel", "pisang", "ceri"]
print(type(daftar))
Hasil: text
<class 'list'>
```
### Code Snipet 7
```python
daftar = list(("apel", "pisang", "ceri"))
print(daftar)
Hasil:text
['apel', 'pisang', 'ceri']
```
## Security and Privacy
Contoh kode hanya menggunakan data berupa nama buah, hewan, warna, benda, dan angka. Tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Python Lists digunakan untuk menyimpan beberapa item dalam satu variabel. List bersifat terurut, dapat diubah, dan memungkinkan item duplikat. Pembuatan List dapat menggunakan tanda kurung siku (`[]`) atau konstruktor `list()`. Fungsi `len()` digunakan untuk menghitung jumlah item, sedangkan `type()` digunakan untuk mengetahui tipe objek.

## Spesifications
Menggunakan tanda kurung siku (`[]`), konstruktor `list()`, fungsi `len()`, fungsi `type()`, serta tipe data String, Integer, dan Boolean untuk membuat dan mengelola kumpulan item dalam List.

## Compability
| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Jenis Koleksi | List |
| Pembuatan List | `[]` |
| Konstruktor | `list()` |
| Fungsi Panjang List | `len()` |
| Fungsi Tipe Data | `type()` |
| Tipe Data Item | String, Integer, dan Boolean |
| Karakteristik | Ordered dan Mutable |
| Item Duplikat | Diperbolehkan |
| Fungsi Pendukung | `print()` |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python lists*. https://www.w3schools.com/python/python_lists.asp

