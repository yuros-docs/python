---
date: 2026-12-29T14:42+07:00
title: "python-dsa-Binary-search"
group: "DSA"
sorts: 245
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA - Linear search Translation"
---

## General

## DSA- Binary search 
  Sebuah Algoritma Pencarian Binary Mencari Melalui Sebuah Array Tersortir Dan Mengembalikan Indeks Sebuah Data Yang Dicari.
  * Gambar Simulasi 
  ### Jalankan Simulasi Untuk Melihat Bagaimana Sebuah Algoritma Pencarian Binary Bekerja.

Pencarian Binary Lebih Cepat Daripada Peencarian Linear,Tetapi Membutuhkan Sebuah Array Tersortir Untuk Berjalan

Sebuah Algoritma Pencarian Binary Bekerja Dengan Cara Memeriksa Sebuah Nilai Di Tengah Array. Jika Sebuah Target Data Nilainya Lebih Kecil, Data Selanjutnya Yang Akan Diperiksa Ada Di Sebuah Area Tengah Dari Sebuah Bagian Kiri Array. Cara Pencarian Ini Mengartikan Bahwa Sebuah Pencarian Area Itu Selalu Setengah Dari Pencarian Area Sebelumnya, Dan Inilah kenapa Sebuah Algoritma  Pencarian Itu Sangat Cepat.

Proses Membagi Dua Area Pencarian Ini Terjadi Sampai Sebuah Data Target Ditemukan, Atau Sampai Area Pencarian Sebuah Array Itu Kosong.

Bagaimana Cara Bekerjanya:
1. Periksa Sebuah Nilai Di Tengah Sebuah Array 
2. Jika Sebua Data Target Itu Lebih Kecil, Cari Setengah Kiri Dari Sebuah Data Array. Jika Sebuah Data Target Lebih Besar, Cari Setengah Array Kanan.
3. Lanjutkan Langkah 1 Dan 2 Untuk Sebuah Bagian Berkurang Baru Dari Sebuah Array Sampai Nilai Data Target Ditemukan Atau Sampai Sebuah rea Pencarian Itu Kosong.
4. Jika Sebuah Nilai Itu Ditemukan, Kembalikan Sebuah Index Data Target. Jika Sebuah Target Data Tidak Ditemukan , Kembalikan Nilai -1.

  ### Panduan Langkah Manual 

Mari Coba Lakukan Sebuah Pencarian Secara Manual, Hanya Untuk Mendapatkan Sebuah Pemahaman Lebih Baik Bagaimana Pencarian Binary Bekerja Sebelum Diiplementasikan Langsung Di Dalam Program Python. Kita Akan Mencari Nilai 11.

Langkah 1: Kita Mulai Dari Sebuah Array.
  [ 2, 3, 7, 7, 11, 15, 25]
Langkah 2: Sebuah Data Di Tengah Sebuah Array Di Index 3, Apakah Sama Dengan 11?
  [ 2, 3, 7, *7, 11, 15, 25]
Langkah 3: Adalah Kurang Dari  11, Jadi Kita Harus Mencari  11 Ke Kanan Indeks 3. Sebuah Nilai Yang Ke Kanan Indeks 3 Adalah [11, 15, 25]. Sebuah Data Selanjutnya Yang Diperiksa Adalah Data Tengah 15, Di Indeks 5.
  [ 2, 3, 7, 7, 11, *15, 25]
Langkah 4: 15 Lebih Besar Daripada 11, Jadi Kita Perlu Mencari Ke Kiri Dari Indeks 5. Kita Telah Memeriksa Indeks 0-3, Jadi Data Yang tersisa Untuk Diperiksa Hanya Indeks 4.
  [ 2, 3, 7, 7, *11, 15, 25]
  Kita Telah Menemukannya!
  Data 11 Ditemukan Di Indeks 4
  Mengembalikan Indeks Posisi 4.
  Pencarian Binary Telah Selesai.

  ### Implementasi Pencarian Binary Di Python
Untuk Mengimplementasikan Seuah Pencarian Binary Kita Butuh:
1. Sebuah Array Dengan Data-Data Untuk Dicari Melaluinya.
2. Sebuah Data Target Untuk Dicari.
3. Sebuah Loop Yang Jalan Selama Indeks Kiri Itu Kurang, Sama Dari Indeks Kanan.
4. Sebuah if-Statement Yang Membandingkan Data Tengah Dengan Data Target, Dan Mengembalikan Indeks Jika Data Target Ditemukan.
5. Sebuah if-Statement Yang Memeriksa Jika Sebuah Data Target Itu Kurang Dari Atau Lebih Besar Dari Dari Sebuah Data Tengah, Dan Pembaruan Sebuah "Kiri" Atau "Kanan" Variabel Untuk Mempersempit Area Pencarian.
6. Setelah Sebuah Loop, Kembali -1, Karena Di Titik Ini Kita Tahu Sebuah Data Target Belum Ditemukan.

Sebuah Hasil Kode Untuk Pencarian Binary Terlihat Seperti Ini:
```python 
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

mylist = [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]
x = 11
result = binarySearch(mylist, x)
if result != -1:
  print("Found at index", result)
else:
  print("Not found")
  ```
  ### Kompleksitas Waktu Binary Search 
Setiap Kali Pencarian Binary Memeriksa Sebuah Data Baru Untuk Memeriksa Jika Itu Adalah Data Target, Sebuah Area Pencarian DDibagi Dua.
Ini Berarti, Meskipun Di Kasus Terburuk Dimana Pencarian Binary Tidak Dapat Menemukan Sebuah Data Target, Itu Cuma Butuh Perbandingan log2n Untuk Melihat Melalui Sebuah Array Tersortir Dari Nilai n.
Kompleksitas Waktu Untuk Pencarian Binary Adalah: O(log2n)

#### Catatan: Saat Menulis Kompleksitas Waktu Menggunakan Notasi Big O Kita Juga Bisa Hnay aMenuliskan 0(Log n), Tetapi O(log2 n) Mengingatkan Kita Bahwa Sebuah Array Area Pencarian Itu Dibagi Dua Untuk Setiap Perbandingan Baru,  Dimana Merupakan Konsep Dsar Pencarian Binary, Jadi Kita Tetap Akan Menyimpan 2 Petunjuk Di Kasus Ini. 

Jika Kita Menggambarkan Seberapa Lama Pencarian Binary Membutuhkan Waktu Untuk Menemukan Sebuah Data Di Sebuah Array Dengan Nilai n, Dibandingkan Dengan Pencaran Linear, Kita Akan Mendapatkan Grafik Berikut.

## Attribute
Komponen | Keterangan |
|:--- |:--- |
|  binarySearch(arr, targetVal) | Deklarasi Fungsi Binary Search Yang Menerima 2 Parameter  |
| left = 0  right = len(arr) - 1 | Menenntukan Indeks Batas AWal Dan Akhir Array (Right) |



## Example
###  code snipet 1
Pencarian Berisi Listing
```python
def search_name(names, target):
    left, right = 0, len(names) - 1
    while left <= right:
        mid = (left + right) // 2
        if names[mid] == target:
            return mid
        elif names[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    return -1

mahasiswa = ["Andi", "Budi", "Citra", "Dewi", "Eko"]
print(search_name(mahasiswa, "Dewi")) # Output: 3
```
###  code snipet 2
Pencarian Meenurun/Descending
```python
def binary_search_desc(arr, target):
    left, right = 0, len(arr) - 1
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] > target:
            left = mid + 1   # Geser ke kanan jika nilai tengah lebih besar
        else:
            right = mid - 1
    return -1

data = [90, 75, 60, 45, 30, 15]
print(binary_search_desc(data, 60)) # Output: 2
```
###  code snipet 3
Mencari Kemunculan Pertama Data Duplikat
```python
def find_first(arr, target):
    left, right, result = 0, len(arr) - 1, -1
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            result = mid
            right = mid - 1  # Terus cari ke sebelah kiri
        elif arr[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    return result

data = [1, 2, 4, 4, 4, 7, 9]
print(find_first(data, 4)) # Output: 2
```
###  code snipet 4
Pencarian Tetapi Menggunakan Modul Bisect Python
```Python
import bisect

data = [2, 4, 6, 8, 10, 12]
target = 8
idx = bisect.bisect_left(data, target)

if idx < len(data) and data[idx] == target:
    print(f"Ditemukan di indeks {idx}")
else:
    print("Tidak ditemukan")
```
###  code snipet 5
Pencarian Rekursif
```Python
def binary_search_recursive(arr, left, right, target):
    if left > right:
        return -1
    mid = (left + right) // 2
    if arr[mid] == target:
        return mid
    elif arr[mid] < target:
        return binary_search_recursive(arr, mid + 1, right, target)
    else:
        return binary_search_recursive(arr, left, mid - 1, target)

data = [10, 20, 30, 40, 50]
print(binary_search_recursive(data, 0, len(data) - 1, 40)) # Output: 3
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
- W3Schools. (n.d.). Python - Binary Search  . https://www.w3schools.com/python/python_dsa_binarysearch.asp(Diakses pada 29 Desember 2026).
