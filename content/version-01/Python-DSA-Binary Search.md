---
date: 2026-12-28T22:20:00+07:00
title: "python dsa - binary search"
group: "python dsa"
sorts: 246
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python dsa - binary search on w3schools website."
---

## General
Binary Search atau pencarian biner adalah algoritma yanh digunakan untuk mencari nilai dalam sebuah array yang sudah terurut dan mengembalikan indeks dari nilai yanh dicari.

Binary Search jauh lebih ceoat dibandingkan Linear Search, tetapi membutuhkan array yang sudah diurutkan agar daoat bekerja.

Algoritma ini bekerja dengan memeriksa nilai yang berada di tengah array. Jika nilai target lebib kecil, pencarian dilanjutkan ke bagian kiri array. Jika nilai target lebih besar, pencarian akan dilanjutkan ke bagian kanan array.

Proses pembagian area pencarian menjadi dua bagian terus dilakukan sampai nilai target ditemukan atau area pencarian menjadi kosong.

Cara kerja Binary Search:
1. memeriksa nilai yang berada di tengah array.
2. jika nilai target lebih kecil, mencari pada bagian kiri array. Jika lebih besar, mencari pada bagian kanan.
3. mengulangi proses tersebut pada bagian array yang lebih kecil.
4. jika nilai ditemukan, mengembalikan indeksnya. Jika tidak ditemukan, mengembalikan -1.

## Attribute
Karakteristik Binary Search: 
1. membutuhkan array yang sudah terurut.
2. memeriksa elemen yanh berada di tengah array.
3. membagi area pencarian menjadi dua bagian pada setiap proses.
4. menggunakan variabel left dan right untuk menentukan batas pencarian.
5. menggunakan variabel mid untuk menentukan posisi tengah.
6. mengenbalikan indeks jika nilai ditemukan dan -1 jika tidak ditemukan.

## Example

###  code snipet 1 - mencari angka dalam array
```
def binarySearch(arr, targetVal):
    left = 0
    right = len(arr) - 1

    while left <= right:
         mid = (left + right) // 2

         if arr[mid] == targetVal:
             return mid

         if arr[mid] < targetVal:
             left = mid + 1
         else:
             right = mid - 1

    return -1

mylist = [2, 4, 6, 8, 10, 12, 14]
x = 10

result = binarySearch(mylist, x)

if result != -1:
    print("Ditemukan oada indeks", result)
else:
    print("Tidak ditemukan")
```
**Output:**
```
Ditemukan pada indeks 4
```
**Penjelasan:** Program mencari angka 10 dalam array yang sudah terurut. Pencarian dilakukan dengan memeriksa elemen tengah dan mempersempit area pencarian.
             
###  code snipet 2 - mencari nomor mahasiswa
```
def binarySearch(arr, targetVal):
    left = 0
    right = len(arr) - 1

    while left <= right:
         mid = (left + right) // 2

         if arr[mid] == targetVal:
             return mid

         if arr[mid] < targetVal:
             left = mid + 1
         else:
             right = mid - 1

    return -1

mylist = [1001, 1002, 1003, 1004, 1005, 1006]
x = 1004

result = binarySearch(mylist, x)

if result != -1:
    print("Nomor mahasiswa ditemukan pada indeks", result)
else:
    print("Nomor mahasiswa tidak ditemukan")
```
**Output:**
```
Nomor mahasiswa ditemuksn pada indeks 3
```
**Penjelasan:** Program mencari nomor mahasiswa dalam daftar nomor yang sudab diurutkan. Fungsi Binary Search mengembalikan indeks nomor mahasiswa yang ditemukan.

###  code snipet 3 - mencari harga barang
```
def binarySearch(arr, targetVal):
    left = 0
    right = len(arr) - 1

    while left <= right:
         mid = (left + right) // 2

         if arr[mid] == targetVal:
             return mid

         if arr[mid] < targetVal:
             left = mid + 1
         else:
             right = mid - 1

    return -1

mylist = [5000, 10000, 15000, 20000, 25000, 30000]
x = 20000
result = binarySearch(mylist, x)

if result != -1:
    print("Harga ditemukan:", mylist[result])
    print("Indeks:", result)
else:
    print("Harga tidak ditemukan")
```
**Output:**
```
Harga ditemukan: 20000
Indeks: 3
```
**Penjelasan:** Program mencari harga barang dalam daftar harga yang sudah diurutkan dari nilai terkecil hingga terbesar.

###  code snipet 4 - mencari nilai siswa 
```
def binarySearch(arr, targetVal):
    left = 0
    right = len(arr) - 1

    while left <= right:
         mid = (left + right) // 2

         if arr[mid] == targetVal:
             return mid

         if arr[mid] < targetVal:
             left = mid + 1
         else:
             right = mid - 1

    return -1

mylist = [60, 65, 70, 75, 80, 85, 90, 95]
x = 85

result = binarySearch(mylist, x)

if result != -1:
    print("Nilai ditemukan pada indeks", result)
else:
    print("Nilai tidam ditemukan")
```
**Output:**
```
Nilai ditemukan pada indeks 5
```
**Penjelasan:** Program mencari nilai 85 dalam kumpulan nilai siswa yang sudah diurutkan. Jika ditemukan, program menampilkan posisi indeks nilai tersebut.

###  code snipet 5 - mencari kode produk
```
def binarySearch(arr, targetVal):
    left = 0
    right = len(arr) - 1

    while left <= right:
         mid = (left + right) // 2

         if arr[mid] == targetVal:
             return mid

         if arr[mid] < targetVal:
             left = mid + 1
         else:
             right = mid - 1

    return -1

my list = [101, 103, 105, 107, 109, 111, 113]
x = 109

result = binarySearch(mylist, x)

if result != -1:
    print("Kode produk ditemukan pada indeks", result)
else:
    print("Kode produk tidak ditemukan")
```
**Output:**
```
Kode produk ditemukan pada indeks 4
```
**Penjelasan:** Program mencari kode produk berdasarkan angka dalam daftar yang sudah diurutkan. Proses pencarian menggunakan pembagian area pencarian menjadi dua bagian.

## Security and Privacy

Tidak ada.

## Technical Summary
Binary Search merupakan algoritma pencarian yang bekerja dengan membagi area pencarian menjadi dua bagian pada setiap proses.

Algoritma ini memiliki kompleksitas waktu O(log n), karena jumlah area pencarian selalu dibagi menjadj dua sampai nilai ditemukan atau area pencarian habis.

Binary Search lebih cepat dibandingkan Linear Search untuk data berukuran besar, tetapi membutuhkan data yang sudah terurut.

## Spesifications

Untuk menerapkan Binary Search diperlukan: 
1. Array yang berisi nilai dan sudah diurutkan.
2. Nilai target yang ingin dicari.
3. Variabel left untuk menentukan indeks awal.
4. Variabel right untuk menentukan indeks akhir.
5. Variabel mid untuk menentukan indeks tengah.
6. Perulangan while selama left kurang dari atau sama dengan right.
7. Kondisi untuk memperbarui batas pencarian.
8. Mengembalikan -1 jika nilai tidak ditemukan.

## Compability

| Teknologi / Komponen | Hubungan dengan Linear Search | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menerapkan algoritma Binary Search. |
| Python List | Struktur data | Dapat menyimpan kumpulan elemen yang akan dicari menggunakan Binary Search. |
| Array | Struktur data | Menjadi kumpulan data yang diperiksa berdasarkan indeks. Elemen harus sudah terurut. |
| Sorting Algorithm | Algoritma pengurutan | Digunakan untuk mengurutkan data sebelum Binary Search diterapkan apabila data belum terurut. |
| Linear Search | algoritma pencarian | Dapat menjadi alternatif untuk mencari data yang belum terurut, sedangkan Binary Search membutuhkan data terurut. |

## Reference

- W3Schools. (n.d.). Binary search with Python. https://www.w3schools.com/python/python_dsa_binarysearch.asp
   
