---
date: 2026-12-28T22:20:00+07:00
title: "python dsa - selection sort"
group: "python dsa"
sorts: 248
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python dsa - selection sort on w3schools website."
---

## General
Selection Sort adalah algoritma pengurutan yang mencari nilai terkecil dalam sebuah daftar, kemudian memindahkannya ke bagian depan daftar yang belum terurut. 

Proses tersebut dilakukan berulang kali sampai seluruh nilai berada dalam urutan yang benar.

**Cara kerja:**
1. Telusuri daftar untuk menemukan nilak terkecil.
2. Pindahkan nilai terkecil  ke bagian depan dari daftaf yang belum terurut.
3. Ulangi proses pada bagian daftar yang tersisa sampai semua nilai terurut.


## Attribute

- **Nama:** Selection Sort
- **Jenis:** Algoritma pengurutan (Sorting Algorithm)
- **Cara kerja:** Mencari nilai terkecil dan menempatkannya di posisi yang sesuai.
- **Urutan:** Contoh dibawah menggunakan urutan menaik (ascending).

## Example

###  code snipet 1 - Mengurutkan Angka
```
mylist = [64, 34, 25, 5, 22, 11, 90, 12] 

n = len(mylist)
for i in range (n-1):
  min_index = i 
  for j in range(i+1, n): 
    if mylist[j] < mylist[min_index]:
      min_index = j 
  min_vqlue = mylist.pop(min_index)
  mylist.insert(i, min_value)

print(mylist) 
```
**Output:**
```
[5, 11, 12, 22, 25, 34, 64, 90] 
```
**Penjelasan:** Program mencari nilai terkecil pada setiap putaran, kemudia  menghapus dan memasukkannya ke posisi depan bagian daftar yang belum terurut.

###  code snipet 2 - Mengurutkan Nilai Siswa 
```
mylist = [85, 70, 95, 60, 80] 

n = len(mylist)
for i in range(n):
  min_index = i
  for j in range(i+1, n): 
    if mylist[j] < mylist[min_index]:
      min_index = j 
  mylist[i], mylist[min_index] = mylist[min_index], mylist[i] 

print(mylist) 
```
**Output:**
```
[60, 70, 80, 85, 95]
```
**Penjelasan:** Nilai siswa diurutman dari yamg terendah hingga tertinggi. Program menggunakan pertukaran nilai (swap) unyuk menempatkan nilai terkecil.

###  code snipet 3 - Mengurutkan Harga Barang
```
mylist = [25000, 10000, 50000, 15000, 30000]

n = len(mylist)
for i in range(n):
  min_index = i
  for j in range(i+1, n): 
    if mylist[j] < mylist[min_index]:
      min_index = j 
  mylist[i], mylist[min_index] = mylist[min_index], mylist[i] 

print(mylist) 
```
**Output:**
```
[10000, 15000, 25000, 30000, 50000] 
```
**Penjelasan:** Program mengurutkan harga barang dari yang paling murah hingga paling mahal.

###  code snipet 4 - Mengurutkan Nomor Peserta
```
mylist = [108, 103, 105, 101, 104, 102]

n = len(mylist)
for i in range(n):
  min_index = i
  for j in range(i+1, n): 
    if mylist[j] < mylist[min_index]:
      min_index = j 
  mylist[i], mylist[min_index] = mylist[min_index], mylist[i] 

print(mylist) 
```
**Output:**
```
[101, 102, 103, 104, 105, 108] 
```
**Penjelasan:** Nomor peserta diurutkan dari nomor terkecil hingga terbesar menggunakan Selection Sort.

###  code snipet 5 - Mengurutkan Jumlah Stok
```
mylist = [45, 20, 60, 10, 35, 15]

n = len(mylist)
for i in range(n):
  min_index = i
  for j in range(i+1, n): 
    if mylist[j] < mylist[min_index]:
      min_index = j 
  mylist[i], mylist[min_index] = mylist[min_index], mylist[i] 

print(mylist) 
```
**Output:**
```
[10, 15, 20, 35, 45, 60] 
```
**Penjelasan:** Program mengurutkan jumlah stok barang dari jumlab paling sedikit hingga paling banyak.

## Security and Privacy
Tidak ada.

## Technical Summary

Selection Sort menggunakan dua perulangan (nested loops). Perulangan bagian dalam mencari indeks nilai terkecil, sedangkan perulangan bagian luar menentukan posisi nilai tersebut. 

Pada implementasi yang ditingkatkan, nilai terkecil ditukar dengan nilai pada posisi awal bagian yang belum terurut. Cara ini untuk menghinar operasi penghapusan dan penyisipan elemen yang menyebabkan pergeseran elemen lainnya. 
Time Complexity: O(n²)


## Spesifications
- Menggunakan list Python sebagai tempat penyimpanan data.
- Membandingkan nilai untuk menemukan nilai terkecil.
- Menggunakan indeks untuk menentukan posisi nilai.
- Dapat menggunakan operasi pop() dan insert() atau pertukaran nilai (swap).

## Compability

| Teknologi / Komponen | Hubungan dengan Selection Sort | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menerapkan algoritma Selection Sort. |
| Python List | Struktur data | Menyimpan kumpulan elemen yang akan diurutkan. |
| len() | Fungsi bawaan python | Digunakan untuk mengetahui jumlah elemen dalam list. |
| range() | Fungsi bawaan python | Menghasilkan urutan indeks untuk mengatur proses perulangan. |
| Nested Loop | Struktur perulangan | Digunakan untuk mencari nilai terkecil pada bagian list yang belum terurut. |
| pop() | Metode list | Menghapus dan mengambil elemen dari indeks tertentu. |
| insert() | Metode list | Menyisipkan elemen pada posisi indeks tertentu. |
| Swap | Operasi pertukaran nilai | Menukar posisi dua elemen untuk menempatkan nilai terkecil pada posisi yang sesuai. |

## Reference

- W3Schools. (n.d.). Selection sort with Python. https://www.w3schools.com/python/python_dsa_selectionsort.asp
