---
date: 2026-12-29T09:00:00+07:00
title: "python-dsa-quick-sort"
group: "DSA"
sorts: 249
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA-quick-sort-Translation"
---

## General


   DSA- Quick Sort 
Sesuai Dengan Namanya, Quicksort Adalah Salah Satu Algoritma Sorting Tercepat.
Sebuah Algoritma Quicksort Mengambil Sebuah Array Data-Data, Memilih Salah Satu Data Sebagai Elemen 'Pivot' Dan Memindahkan Data Lain Menjadikan Data yang Lebih Kecil Berada Di Kiri Elemen Pivot, Dan Data Yang Lebih Besar Berada Di Kanannya.
Di Tutorial Sumber Terkait, Elemen Terakhir  Dari Sebuah Array Itu Dipilih Menjadi Elemen Pivot, Tetapi, Kita Juga Dapat Memilih Sebuah Elemen Pertama Dari Sebuah Array, Atau Elemen Manapun Di Sebuah Array Itu.
Lalu, Algoritma Quicksort Melakukan Operasi Rekursif Yang Sama Di Dalam Sub-array Ke Sisi Kiri Dan Kanan Dari Elemen pivot. Ini Berlanjut Sampai Sebuah Array Tersebut Tersortir.
   Catatan: Recursion Adalah Saat Sebuah Fungsi Memanggil Dirinya Sendiri.
Setelah Sebuah Algoritma Quicksort Telah Menaruh Sebuah Elemen Pivot Di Antara Sebuah Sub-Array Dengan Data-Data  terkecil Di Sisi Kiri Dan Sebuah Sub-Array Dengan Data-Data terbesar Di Sisi Kanan, Sebuah Algoritma Memanggil Dirinya Sendiri Dua Kali , Menjadikan Quicksort Berjalan Lagi Untuk Sub-Array  Yang Ada Di Sisi Kiri, Dan Untuk Sub-Array Di Sisi Kanan Algoritma Quicksort Lanjut Memanggil Dirinya Sendiri Sampai Sub-Sub-Array Terlalu Kecil Untuk Disortir. 
     Bagaimana Itu Bekerja 
1. Memilih Sebuah Data Di Dalam Array Untuk Menjadi Elemen Pivot.
2. Susun Data-Data Array lainnya Sehingga Data Yang lebih Rendah Dari Elemen Pivot Berada Di Sebelah Kiri, Dan Data Yang Lebih Tinggi Berada Di Sebelah Kanan.
3. Menukarkan Elemen Pivot Dengan Elemen Pertama Dari Data-Data Lebih Besar Menjadikan Sebuah pivot Elemen Berada Di Antara Data-Data Besar Dan Kecil.
4. Lakukan Operasi Yang Sama (Rekursif) untuk Sub-Sub-Array Di Sisi Kiri Dan Kanan Elemen Pivot.  
      Cara Kerja Manual 
Langkah 1: Kita Mulai Dengan Array Yang Belum tersortir:
[ 11, 9, 12, 7, 3]
Langkah 2: Kita pilih Data Terakhir (3) Sebagai Elemen Pivot
[ 11, 9, 12, 7, *3] 
Langkah 3: Sisa Data-Data Di Array Yang Lebih Besar Dari 3 Harus Ada Di Sisi Kanan 3. Tukar 3 Dengan 11.
[ *3, 9, 12, 7, *11]
Langkah 4: Data (3) Sekarang Di Posisi Tepat. Kita Perlu Menyortir  Data-Data Ke Kiri Data 3. Kita Pilih Data Terakhir (11) Sebagai Elemen Pivot Baru.
[ 3, 9, 12, 7, *11]
Langkah 5: Data 7 Harus Ke Kiri Data Pivot 11 Dan 12 Harus Ke Kanan. Pindahkan 7 Dan 12.
[ 3, 9, *7, *12, 11]
Langkah 6: Tukarkan 11 Dengan 12 Jadi Data Lebih Kecil 9 Dan 7 Ada Di Sisi Kiri 11, Dan 12 Di Sisi Kanan.
[ 3, 9, 7, 11, 12]
Langkah 7: 11 Dan 12 Ada Di Posisi Tepat, Kita Pilih 7  Sebagai Elemen Pivot Di Sub-Array [9, 7], Ke Kiri (11)
[ 3, 9, *7, 11, 12]
Langkah 8: Kita Harus Tukar 9 Dengan 7
[ 3, 7, *9, *11, 12]
Dan Sekarang Array Sudah Tersortir
   Implementasi QuickSort Di Python
untuk Menulis Sebuah  'QuickSort' Yang Membagi Sebuah Array Menjadi Sub-Array Lebih Pendek Kita Memakai Rekursif. Ini Berarti Sebuah Metode 'Quicksort' Harus Memanggil Dirinya Sendiri Dengan Sub Array Baru Ke Kiri Dan Kanan Elemen Pivot.
Untuk Mengimplementasikan Sebuah Algoritma QuickSort Di Dalam Program Python, Kita Butuh :
1. Sebuah Array Dengan Data-Data Untuk Dipilih
2. Sebuah Metode Quicksort Ynag Memanggil Dirinya Sendiri Jika Sub-Array Memiliki Ukuran Lebih Besar Dari 1.
3. Sebuah Metode Partisi Yang Menerima Sebuah Sub-Array, Menggerakkan Data-Data Ke Sekitar, Menukar Sebuah Elemen Pivot Menuju Sub-Array Dan Mengembalikan Sebuah Elemen  Dimana Perpecahan Berikutnya Terjadi Di Sub-Array.
Hasil Kode Terlihat Seperti Berikut:

```python 
  def partition(array, low, high):
  pivot = array[high]
  i = low - 1

  for j in range(low, high):
     if array[j] <= pivot:
       i += 1
       array[i], array[j] = array[j], array[i]

  array[i+1], array[high] = array[high], array[i+1]
  return i+1

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1

  if low < high:
    pivot_index = partition(array, low, high)
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high)

mylist = [64, 34, 25, 5, 22, 11, 90, 12]
quicksort(mylist)
print(mylist)  
```
   Kompleksitas Waktu Quicksort
Skenario Terburuk Untuk QuickSort Adalah O(n2). Saat Sebuah Elemen Pivot Merupakan Data Terkecil  Atau Tertinggi Di Setiap Sub-Array, Yang Berujung Pada Banyaknya Pemanggilan Rekursif. Dengan implementasi kami di atas, hal ini terjadi ketika array sudah dalam keadaan terurut.
Tapi Dalam Keadaan Rata-Rata, Kompleksitas Waktu Untuk Quicksort Sebenarnya Hanya O(n log n), Dimana Lebih Baik Daripada Algoritma Sorting Sebelumnya Yang Telah Kita Baca. Itulah Kenapa Quicksort Sangat Populer.

Dibawah Kamu Dapat Melihat Perkembangan Signifikan Dalam Kompleksitas Waktu Untuk Algoritma Quicksort Dalam Skenario Rata-Rata O(n log n), Dibandingkan Algoritma Bubble Sorting, Selection Dan Insertion Sort Dengan Kompleksitas O(n2):

Bagian Rekursif Dari Sebuah Algoritma Quicksort Sebenarnya Sebuah Alasan Kenapa Rata-Rata Skenario Sorting Itu Sangat Cepat, Karena Untuk Pilihan Bagus Dari Elemen Pivot, Sebuah Array Akan Dibagi Setengah Yang Kira-Kira Sama Besar Setiap Kali Algoritma Memanggil Dirinya Sendiri. Dengan Demikian, Jumlah Pemanggilan Rekursif Tidak Berlipat Ganda, Bahkan Jika Jumlah Dari Data n Ganda/ Meningkat Dua Kali Lipat.
## Attribute
Komponen | Keterangan |
|:--- |:--- |
|def | bagian inti dari algoritma Quick Sort (pengurutan cepat) yang bertugas membagi daftar (array) menjadi dua bagian |

## Example
###  code snippet 1
Pencarian Basic
```python
def partition_desc(arr, low, high):
    pivot = arr[high]
    i = low - 1
    for j in range(low, high):
        if arr[j] >= pivot:  # Diubah menjadi >= untuk descending
            i += 1
            arr[i], arr[j] = arr[j], arr[i]
    arr[i + 1], arr[high] = arr[high], arr[i + 1]
    return i + 1

def quicksort_desc(arr, low, high):
    if low < high:
        pi = partition_desc(arr, low, high)
        quicksort_desc(arr, low, pi - 1)
        quicksort_desc(arr, pi + 1, high)

data = [10, 7, 8, 9, 1, 5]
quicksort_desc(data, 0, len(data) - 1)
print(data)  # Output: [10, 9, 8, 7, 5, 1]

```
###  code snippet 2
Memakai Random Pivot
```python
import random

def quicksort_random(arr):
    if len(arr) <= 1:
        return arr
    pivot = random.choice(arr)  # Memilih pivot secara acak
    kiri = [x for x in arr if x < pivot]
    tengah = [x for x in arr if x == pivot]
    kanan = [x for x in arr if x > pivot]
    return quicksort_random(kiri) + tengah + quicksort_random(kanan)

print(quicksort_random([1, 2, 3, 4, 5, 6]))
# Output: [1, 2, 3, 4, 5, 6]

```
###  code snippet 3
```python
def quicksort_ringkas(arr):
    if len(arr) <= 1:
        return arr
    pivot = arr[len(arr) // 2]
    kiri = [x for x in arr if x < pivot]
    tengah = [x for x in arr if x == pivot]
    kanan = [x for x in arr if x > pivot]
    return quicksort_ringkas(kiri) + tengah + quicksort_ringkas(kanan)

print(quicksort_ringkas([64, 34, 25, 12, 22, 11, 90, 5]))
# Output: [5, 11, 12, 22, 25, 34, 64, 90]

```
###  code snippet 4

```Python
def quicksort_dict(arr, key):
    if len(arr) <= 1:
        return arr
    pivot = arr[len(arr) // 2][key]
    kiri = [x for x in arr if x[key] < pivot]
    tengah = [x for x in arr if x[key] == pivot]
    kanan = [x for x in arr if x[key] > pivot]
    return quicksort_dict(kiri, key) + tengah + quicksort_dict(kanan, key)

produk = [
    {"nama": "Mouse", "harga": 150000},
    {"nama": "Keyboard", "harga": 350000},
    {"nama": "Kabel USB", "harga": 25000}
]
print(quicksort_dict(produk, "harga"))
# Output: [{'nama': 'Kabel USB', 'harga': 25000}, {'nama': 'Mouse', 'harga': 150000}, {'nama': 'Keyboard', 'harga': 350000}]

```
###  code snippet 5
```Python
def partition(arr, low, high):
    pivot = arr[high]
    i = low - 1
    for j in range(low, high):
        if arr[j] <= pivot:
            i += 1
            arr[i], arr[j] = arr[j], arr[i]
    arr[i + 1], arr[high] = arr[high], arr[i + 1]
    return i + 1

def quicksort_iteratif(arr):
    stack = [(0, len(arr) - 1)]
    while stack:
        low, high = stack.pop()
        if low < high:
            pi = partition(arr, low, high)
            stack.append((low, pi - 1))
            stack.append((pi + 1, high))
    return arr

print(quicksort_iteratif([33, 10, 55, 71, 29, 3]))
# Output: [3, 10, 29, 33, 55, 71]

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
- W3Schools. (n.d.). Python - DSA Quicksort. https://www.w3schools.com/python/python_dsa_quicksort.asp (Diakses pada 29 Desember 2026).
