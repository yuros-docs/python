---
date: 2026-12-29T09:00:00+07:00
title: "python-dsa-linear-search"
group: "DSA"
sorts: 244
terms: "Python"
owner: Tiara Nurul Ajri
description: "Python DSA--Linear Search Translation"
---

## General
DSA- Linear search 

   _Linear Search atau (pencarian sekuensial) merupakan algoritma pencarian terpraktis. dengan cara memeriksa setiap elemen satu per satu.
- Terdapat Simulasi Di Sumber Terkait Untuk Melihat Bagaimana Algoritma Pencarian Linear Bekerja.
Algoritma Ini sangat praktis dan mudah dipahami dan diimplementasikan

   Bagaimana Cara Kerjanya 
1. Dimulai dengan melalui Array Dari Satu Data Ke Data Lain.
2. Bandingkan Setiap Data Untuk Memastikan Apakah Sama Dengan Data Yang Dicari
3. Jika Datanya Ditemukan, Kembali Ke Indeks Data Tersebut.
4. Jika Sudah Sampai Akhir Array Dan Data Tidak Ditemukan, Return -1 Untuk Mengindikasi Bahwa Datanya Tidak Ditemukan.

Jika Sebuah Array Sudah Di Sortir, Lebih Baik untuk Memakai  Algoritma Pencarian Binary Yang Lebih Cepat Yang Akan Diulik Di Halaman Berikutnya.
   Implementasi Pencarian Linear Di Python

Dalam Python, Jalan Tercepat Untuk Memeriksa  Jika Sebuah Data Ada Di Daftar Adalah Dengan Menggunakan Operator *in.
```python
mylist = [3, 7, 2, 9, 5, 1, 8, 4, 6]

if 4 in mylist:
  print("Found!")
else:
  print("Not found!")
Tetapi Jika Kamu Butuh Menemukan Indeks Nilai, Kamu Akan Butuh Mengimplementasikan Sebuah Pencarian Linear:

  ### Contoh
Cari Indeks Sebuah Nilai Data Di Daftar
def linearSearch(arr, targetVal):
  for i in range(len(arr)):
    if arr[i] == targetVal:
      return i
  return -1

mylist = [3, 7, 2, 9, 5, 1, 8, 4, 6]
x = 4

result = linearSearch(mylist, x)

if result != -1:
  print("Found at index", result)
else:
  print("Not found")

``` 
Untuk Mengaplikasikan Sebuah Algoritma Linear Search Kita Butuh:
1. Sebuah Array Dengan Data-Data Yang Dicari Melaluinya 
2. Sebauh Data Target Untuk Dicari.
3. Sebuah Loop Yang Berjalan Melalui Array Dari Awal Sampai Akhir. 
4. Sebuah if-Statement Yang Membandingkan Data Saat Ini Dengan Data Yang Dicari , Dan Kembali Ke Index Sekarang Jika Data Terget Ditemukan. 
5. Setelah Sebuah Loop, Kembali -1, Karena Di Titik Ini Kita Tahu Data Target Sudah Tidak Ditemukan.

    Kompleksitas Waktu Linear Search
Jika Linear Search Jalan Dan Menemukan Data Yang Dicari Sebagai  Sebuah Data Pertam Array Di Sebuah Array Dengan Nilai *n, Hanya Satu Perbandingan Yang Dibutuhkan.
Tetapi, Jika Pencarian Linear Berjalan Melalui Seluruh Array dari Nilai *n, Tanpa Menemukan Nilai Target, Perbandingan *n Dibutuhkan.
Ini Berarti Kompleksitas Untuk Pencarian Linear Adalah: O(n)



## Attribute
Komponen | Keterangan |
|:--- |:--- |
|targetVal | Parameter Dalam Array Fungsi Linear Search Yang Mewakili Daftar Yang Dicari Dan Data Target Yang Ingin Ditemukan |
|i | Variabel Indeks Loop Untuk Mengecek Tiap Posisi Elemen Dari AWal Hingga Akhir |
|x | Variabel Penyimpan Data terget Yang Akan Dicari Dalam Mylist | 
## Example
###  code snippet 1
Pencarian Basic
```python
def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i] == target:
            return i
    return -1

data = [10, 25, 30, 45, 50]
cari = 30
hasil = linear_search(data, cari)
print(f"Ditemukan di indeks: {hasil}" if hasil != -1 else "Tidak ditemukan")
```
###  code snippet 2

```python
Pencarian String
def cari_nama(daftar, nama_target):
    for indeks, nama in enumerate(daftar):
        if nama.lower() == nama_target.lower():
            return indeks
    return -1

mahasiswa = ["Andi", "Budi", "Linus", "Matt"]
print(cari_nama(mahasiswa, "Linus"))  # Output: 2
```
###  code snippet 3
Membuat Dari Data Boolean
```python
def cari_nama(daftar, nama_target):
    for indeks, nama in enumerate(daftar):
        if nama.lower() == nama_target.lower():
            return indeks
    return -1

mahasiswa = ["Andi", "Budi", "Linus", "Matt"]
print(cari_nama(mahasiswa, "citra"))  # Output: 2
```
###  code snippet 4
Pencari Duplikat Data
```python
def cari_semua_indeks(arr, target):
    indeks_ditemukan = []
    for i in range(len(arr)):
        if arr[i] == target:
            indeks_ditemukan.append(i)
    return indeks_ditemukan

angka = [4, 2, 7, 4, 9, 4]
print(cari_semua_indeks(angka, 4))  # Output: [0, 3, 5]
```
###  code snippet 5
```python
def cari_produk(daftar_produk, id_target):
    for produk in daftar_produk:
        if produk["id"] == id_target:
            return produk
    return None

katalog = [
    {"id": 101, "nama": "Keyboard"},
    {"id": 102, "nama": "Mouse"},
    {"id": 103, "nama": "Monitor"}
]
print(cari_produk(katalog, 102))  # Output: {'id': 102, 'nama': 'Mouse'}
```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
|Komponen|Keterangan|
|---|---|
|perangkat|Basic Desktop Computer (Windows, macOS, Linux)|
|runtime|python 3.x|

## Reference
- W3Schools. (n.d.). Python - Linear Search.https://www.w3schools.com/python/python_dsa_linearsearch.asp(Diakses pada 29 Desember 2026).
