---
date: 2026-12-28T22:20:00+07:00
title: "python dsa - counting sort"
group: "python dsa"
sorts: 251
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python dsa - counting sort on w3schools website."
---

## General
Counting Sort adalah algoritma pengurutan yang mengurutkan daftar dengan menghitung berapa kali setiap nilai muncul. 

Algoritma ini tidak membandingkan nilai seperti algoritma pengurutan sebelumnya. Counting Sort menggunakan sebuah daftar tambahan (counting array) untuk menyimpan jumlah kemunculan setiap nilai, kemudian membentuk kembali daftar dalam urutan yang benar. 

**Cara kerja:** 
1. Buat daftar baru untuk menghitung kemunculan setiap nilai.
2. Telusuri daftar yang akan diurutkan.
3. Hitung setiap nilai dengan menambah jumlah pada indeks yang sesuai di counting array.
4. Telusuri counting array setelah semua nilai dihitung.
5. Bentuk kembali daftar berdasarkan jumlah kemunculan setiap nilai.

## Attribute
- Counting Array: Daftar tambahan untuk menyimpan jumlah kemunculan setiap nilai.
- Frequency Count: Proses menghitung berapa kali suatu nilai muncul.
- Non-negative Integers: Hanya dapat digunakan untuk bilangan bulat non-negatif pada implementasi ini.
- Value Range: Rentang nilai yang akan diurutkan memengaruhi ukuran counting array.
- Reconstruction: Proses membentuk kembali daftar berdasarkan hasil perhitungan.
- 
## Example

###  code snipet 1 - Mengurutkan Angka
```
def countingSort(arr):
  max_val = max(arr) 
  count = [0] * (max_val + 1)
  while len(arr) > 0:
    num = arr.pop(0)
    count[num] += 1
  for i in range(len(count)):
    while count[i] > 0:
      arr.append(i)
      count[i] -= 1 
  return arr

mylist = [4, 2, 2, 6, 3, 3, 1, 6, 5, 2, 3] 
mysortedlist = countingSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[1, 2, 2, 2, 3, 3, 3, 4, 5, 6, 6] 
```
**Penjelasan:** Program menghitung kemunculan setiap angka, kemudian membentuk kembali daftar berdasarkan nilai terkecil hingga terbesar.

###  code snipet 2 - Mengurutkan Nilai Siswa
```
def countingSort(arr):
  max_val = max(arr) 
  count = [0] * (max_val + 1)
  while len(arr) > 0:
    num = arr.pop(0)
    count[num] += 1
  for i in range(len(count)):
    while count[i] > 0:
      arr.append(i)
      count[i] -= 1 
  return arr

mylist = [85, 70, 95, 60, 80, 70, 85] 
mysortedlist = countingSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[60, 70, 70, 80, 85, 85, 95]  
```
**Penjelasan:** Program menghitung jumlah kemunculan setiap nilai siswa, kemudian menyusun nilai dari yang terendah hingga tertinggi.

###  code snipet 3 - Mengurutkan Harga Barang
```
def countingSort(arr):
  max_val = max(arr) 
  count = [0] * (max_val + 1)
  while len(arr) > 0:
    num = arr.pop(0)
    count[num] += 1
  for i in range(len(count)):
    while count[i] > 0:
      arr.append(i)
      count[i] -= 1 
  return arr

mylist = [4, 2, 5, 1, 3, 2, 4, 1]  
mysortedlist = countingSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[1, 1, 2, 2, 3, 4, 4, 5]  
```
**Penjelasan:** Angka pada contoh ini mewakili kategori harga dalam satuan tertentu. Program menghitung kemunculan setiap kategori dan mengurutkannya.

###  code snipet 4 - Mengurutkan Jumlah Stok
```
def countingSort(arr):
  max_val = max(arr) 
  count = [0] * (max_val + 1)
  while len(arr) > 0:
    num = arr.pop(0)
    count[num] += 1
  for i in range(len(count)):
    while count[i] > 0:
      arr.append(i)
      count[i] -= 1 
  return arr

mylist = [45, 20, 60, 10, 35, 15, 20, 45] 
mysortedlist = countingSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[10, 15, 20, 20, 35 45, 45, 60] 
```
**Penjelasan:** Program mengurutkan jumlah stok barang dari yang paling sedikit hingga paling banyak, termasuk nilai yang muncul lebih dari satu kali.

###  code snipet 5 - Mengurutkan Nomor urutan
```
def countingSort(arr):
  max_val = max(arr) 
  count = [0] * (max_val + 1)
  while len(arr) > 0:
    num = arr.pop(0)
    count[num] += 1
  for i in range(len(count)):
    while count[i] > 0:
      arr.append(i)
      count[i] -= 1 
  return arr

mylist = [8, 3, 5, 1, 6, 3, 2, 8, 4]  
mysortedlist = countingSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[1, 2, 3, 3, 4, 5, 6, 8, 8] 
```
**Penjelasan:** Program menghitung kemunculan setiap nomor, kemudian menyusun nomor urutan dari yang terkecil hingga terbesar.

## Security and Privacy

Tidak ada.

## Technical Summary
Counting Sort menggunakan fungsi countingSort(arr) untuk mengurutkan daftar. 

- max(arr) digunakan untuk menemukan nilai terbesar.
- count = [0] * (max_val + 1) membuat daftar penghitung.
- arr.pop(0) mengambil dan menghapus nilai pertama dari daftar.
- count[num] += 1 menambah jumlah kemunculan nilai tersebut.
- Perulangan berikutnya menggunakan hasil hitungan untuk membentuk kembali daftar dalam urutan menaik.
-
- **Time Complexity:** Secara umum O(n + k), dengan n sebagai jumlah elemen dan k sebagai rentang nilai yang dihitung. Kinerja dapat menjadi tidak efektif jika rentang nilainya terlalu besar dibandingkan jumlah elemen.


## Spesifications

- Menggunakan list Python untuk menyimpan data.
- Menggunakan counting array untuk menghitung kemunculan nilai.
- Hanya mendukung bilangan bulat non-negatif pada implementasi ini.
- Ukuran counting array ditentukan berdasarkan nilai terbesar.
- Menghasilkan urutan dari nilai terkecil hingga terbesar.

## Compability

| Teknologi / Komponen | Hubungan dengan Counting Sort | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menerapkan algoritma Selection Sort. |
| Python List | Struktur data | Menyimpan kumpulan elemen yang akan diurutkan. |
| max() | Fungsi bawaan python | Digunakan untuk menemukan nilai terbesar sebagai dasar menentukan ukuran counting array. |
| len() | Fungsi bawaan python | Digunakan untuk mengetahui jumlah elemen dalam list. |
| range() | Fungsi bawaan python | Menghasilkan urutan indeks untuk menelusuri counting array. |
| append() | Metode list | Menambahkan kembali nilai ke daftar berdasarkan hasil perhitungan. |
| pop() | Metode list | Menghapus dan mengambil elemen dari daftar yang akan diurutkan. |
| while dan for | Struktur perulangan | Digunakan untuk menghitung frekuensi kemunculan nilai dan membentuk kembali daftar terurut. |
| Counting Array | Struktur data tambahan | Menyimpan jumlah kemunculan setiap nilai berdasarkan indeksnya. |

## Reference

- W3Schools. (n.d.). Counting sort with Python. https://www.w3schools.com/python/python_dsa_countingsort.asp
   
