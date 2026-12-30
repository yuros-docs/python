---
date: 2026-12-29T09:00:00+07:00
title: "python-dsa-merge-sort"
group: "DSA"
sorts: 252
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA -merge-sort Translation"
---

## General



Sebuah Algoritma Merge Sort Itu Sebuah Algoritma Bagi Dan Taklukkan/ Merge And Conquer Yang Mengurutkan Sebuah Array Dengan Cara Memecahkanya Terlebih Dahulu Menjadi Beberapa Array Lebih Kecil, Dan Lalu Membangun Sebuah Array Kembali D Cara Yang Tepat Menjadikan Hasilnya Terurut.
  Divide: Sebuah Algoritma Dimulai Dengan Memecah Sebuah Array Menjadi Lebih Kecil Sampai Salah Satu Array Kecil Hanya Berisikan Satu Elemen.
Conquer:
 Sebuah Penggabungan Algoritma Yang Menggabungkan Potongan Array Kecil Kembali Dengan Menaruh Nilai Terkecil Terdahulu, Menghasilkan Sebuah Array Tersusun.
 Proses Penguraian Dan Penyusunan Kembali Array Untuk Mengurutkan Array Tersebut Dilakukan Secara Rekursif.
 Di Animasi Sumber Terkait, Setiap Kali Batang-Batang Didorong Kebawah Menyimbolkan Sebuah Panggilan Rekursif, Membagi Sebuah Array Menjadi Bagian Kecil. Saat Batangan-Batangan DiNaikkan, Itu Berarti Dua Array Potongan Utama Telah Digabungkan.
 Sebuah Algoritma Merge Sort Dapat Dideskripsikan Seperti Ini: 
     Cara Bagaimana Kerjanya:
 1. Bagi Sebuah Array Tak Tersortir Menjadi 2 Sub-Array, Setengah Ukuran Dari Ukuran Asli.
 2. Lanjutkan Membagi Sub-Array Selama Potongan Array Yang Diurus Masih Memiliki Lebih Dari Satu Elemen.
 3. Gabungkan 2 Sub-Array Bersama Dengan Selalu Menaruh Nilai Terkecil Pertama.
 4. Terus Gabung Sampai Tidak Ada Sub-Array Tersisa.

 Lihat Di SSebuah Gambaran Sumber Terkait, Untuk Melihat Bagaimana Merge Sort Bekerja Dari Sebuah Sudut Pandang Berbeda,  Saat Dilihat Sebuah Array Terbagi Menjadi Lebih Kecil Dan Kecil Potongan Sampai Tergabung Kembali. Dan Saat Penggambungan Terjadi, Nilai Dari Setiap Sub-Array Dibandingkan  Menjadikan Nilai Terkecil Masuk Pertama Kali.
     Cara Kerja Manual 
 Mari Coba Melakukan Sorting Manual, Agar Bisa Lebih Memahami Cara Kerja Merge Sort Sebelum Benar-Benar Mengimplementasikannya Ke Dalam Program Python.
 Langkah 1: Kita Mulai Dengan Array Yang Belum Tersortir, Dan Kita Tahu Bahwa Array Tersebut Terbagi Menjadi Dua Bagian Hingga Sub-Array Hanya Terdiri Dari Satu Elemen. Fungsi Merge Sort Memanggil Dirinya Sendiri Sebanyak Dua Kali, Satu Kali Untuk Setiap Bagian Dari Array Tersebut. Artinya, Sub-Array Pertama Akan Terbagi Menjadi Bagian-Bagian Terkecil Terlebih Dahulu.
 [ 12, 8, 9, 3, 11, 5, 4]
[ 12, 8, 9] [ 3, 11, 5, 4]
[ 12] [ 8, 9] [ 3, 11, 5, 4]
[ 12] [ 8] [ 9] [ 3, 11, 5, 4]

 Langkah 2: Pemisahan Dari Sub-Array Pertama Selesai Dan Sekarang Waktunya Untuk Menggabungkan. 8 Dan 9 Adalah 2 Elemen Pertama Untuk Digabungkan. 8 Terkecil, Jadi Masuk Duluan Sebelum 9 Di Penggabungan Pertama Sub-Array.
[ 12] [ 8, 9] [ 3, 11, 5, 4]
Langkah 3: Sub Array Selanjutnya Yang Digabungkan Adalah [12] Dan [8, 9]. Nilai Di Kedua Array Dibandingkan Dri Awal. 8 Lebih Kecil Dibandingkan 12, Jadi 8 Masuk pertama Dan 9 Juga Lebih Kecil Dibandingkan 12.
[ 8, 9, 12] [ 3, 11, 5, 4]
Langkah 4: Sekarang Sub Array Terbesar Kedua Di Bagi Secara Rekursif.
[ 8, 9, 12] [ 3, 11, 5, 4]
[ 8, 9, 12] [ 3, 11] [ 5, 4]
[ 8, 9, 12] [ 3] [ 11] [ 5, 4]
Langkah 5: 3 Dan 11 Digabungkan Kembali Bersama Di Urutan Yang Sama, Karena 3 Lebih Kecil Daripada 11.
[ 8, 9, 12] [ 3, 11] [ 5, 4]
Langkah 6: Sub-Array Dengan Nilai 5 Dan 4 Dibagi, Lalu Digabung Jadi 4 Masuk Sebelum 5.
[ 8, 9, 12] [ 3, 11] [ 5] [ 4]
[ 8, 9, 12] [ 3, 11] [ 4, 5]
Langkah 7: Dua Sub-Array Di Kanan Digabung. Perbandingan Selesai Untuk Membuat Elemen Di Array Tergabung Baru:
1. 3 Lebih Kecil Daripada 4
2. 4 Lebih Kecil Daripada 11 
3. 5 Lebih Kecil Daripada 11
4. 11 Adalah Nilai yang Tersisa.
[ 8, 9, 12] [ 3, 4, 5, 11]
Langkah 8: 2 Sub-Array Terakhir Yang Tersisa Digabungkan. Mari Lihat Bagaimana Perbandingan Diselesaikan Secara lebih Detail Untuk Membuat Array Baru Yang Tergabung Dan Tersusun:
3 Lebih Kecil Daripada 8:
Sebelum [ 8, 9, 12] [ 3, 4, 5, 11]
Sesudah: [ 3, 8, 9, 12] [ 4, 5, 11]
Langkah 9: 4 Lebih Kecil Daripada 8; 
Sebelum: [ 3, 8, 9, 12] [ 4, 5, 11]
Sesudah:[ 3, 4, 8, 9, 12] [ 5, 11]
Langkah 10: 5 Lebih Kecil Daripada 8
Sebelum: [ 3, 4, 8, 9, 12] [ 5, 11]
Sesudah: [ 3, 4, 5, 8, 9, 12] [ 11]
Langkah 11: 8 Dan 9 Lebih Kecil Daripada 11: 
Sebelum:[ 3, 4, 5, 8, 9, 12] [ 11]
Sesudah: [ 3, 4, 5, 8, 9, 12] [ 11]
Sortingnya Selesai!
    Implementasi Merge Sort Di Python 
Untuk Mengimplementasikan Merge Sort Kita Butuh:
1. Sebuah Array Dengan Nilai Yang Perlu Disusun
2. Sebuah Fungsi Yang Mengambil Array, Membaginya Menjadi 2, Dan Memanggil Dirinya Sendiri Dengan Setiap Setengah Dari Array, Jadi Array-Array Dibagi Lagi Dan Lagi Secara Rekursif Sampai Sebuah Sub-Array Hanya Berisi Satu Nilai.
3. Fungsi Lain Yang Menggabungkan Berbagai Sub Array Kembali Dengan cara tersusun.

Hasil Kodenya Terlihat Seperti Ini:
```python
def mergeSort(arr):
  if len(arr) <= 1:
    return arr

  mid = len(arr) // 2
  leftHalf = arr[:mid]
  rightHalf = arr[mid:]

  sortedLeft = mergeSort(leftHalf)
  sortedRight = mergeSort(rightHalf)

  return merge(sortedLeft, sortedRight)

def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [3, 7, 6, -10, 15, 23.5, 55, -13]
mysortedlist = mergeSort(mylist)
print("Sorted array:", mysortedlist)
```

Di Baris 6, Arr[:mid] Mengambil Semua Nilai Dari Array, Tetapi Tidak Termasuk Nilai Indeks 'Mid'
Di Baris 7, Arr[mid:] Mengambil Semua Nilai Dari Array, Dimulai Dari Nilai Di Indeks "Mid" Dan Seuruh Nilai Selanjutnya.
Di Baris 26-27, Penggabungan Pertama Selesai, Di Titik Ini Nilai 2 Sub-Array Dibandingkan, Dan Tiada Yang Tersisa, Di Sub-Array Kiri Atau Sub-Array Kanan Kosong, Jadi Array Hasil Dapat Diisi Dengan Nilai Tersisa Bak Dari Kiri Atau Kanan Sub-Array. Barisan ini Dapat Ditukar, Dan Hasinya Akan Sama.
    Merge Sort Tanpa Rekursif
Karena Merge Sort Adalah Algoritma 'Bagi Dan Taklukan', Rekursif Adalah Kode Paling Intuitif Yang Digunakan Dalam Implementasi, Implementasi Rekursif Dari Merge Sort Itu Juga Lebih Mudah Dipahami, Dan Menggunakan Baris Kode Lebih Sedikit Secara Umum.
Tetapi, Merge Sort Dapat juga Diimplementasikan Tanpa Penggunaaan Rekursif, Jadi Tidak Ada Fungsi Yang Memanggil Dirinya Sendiri. 
Coba Lihat Di Implementasi Merge Sort Dibawah, Yang Tidak Menggunakan Rekursif:
```Python
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

def mergeSort(arr):
  step = 1 # Starting with sub-arrays of length 1
  length = len(arr)

  while step < length:
    for i in range(0, length, 2 * step):
      left = arr[i:i + step]
      right = arr[i + step:i + 2 * step]

      merged = merge(left, right)

      # Place the merged array back into the original array
      for j, val in enumerate(merged):
        arr[i + j] = val

    step *= 2 # Double the sub-array length for the next iteration

  return arr

mylist = [3, 7, 6, -10, 15, 23.5, 55, -13]
mysortedlist = mergeSort(mylist)
print(mysortedlist)
```

Kamu Mungkin Dapat Menyadari Bahwa Fungsi Merge Sama Dengan Implementasi Merge Sort Diatas, Tetapi Implementasi Diatas Langsung ini Digunakan 'While Loop' Di Dalam Fungsi Merge Sort Untuk Menggantikan Rekursif. 'While Loop' Melakukan Pembagian Dan Penggabungan Array Di Tempat, Dan Membuat Kodenya Sedikit Lebih Sulit untuk Dipahami.
Secara Sederhananya, 'While Loop' Di Dalam Fungsi MergeSort Menggunakan Langkah Pendek Untuk Menyususn Potongan Kecil Atau Sub-Array Dari Array Awal Menggunakan  Fungsi Merge, Lalu Panjang Langkah Ditingkatkan Untuk Menggabungkan Dan Menyusun Potongan Lebih Besar Sebuah Array Sampai Seluruh Array Tersusun.
### Kompleksitas Waktu Merge Sort
Kompleksitas Waktu Untuk Merge Sort Adalah O(n*log n)
Dan Kompleksitas Waktunya Lumayan Sama Dengan Berbagai Tipe Array. Sebuah Algoritma Butuh Untuk Memisah Array Dan Mengabungkannya Kembali Baik Jika Sudah Di susun Atau Masih Benar-Benar Acak. 
Di Gambar Sumber Terkait Ditunjukkan Kompleksitas Waktu Untuk Merge Sort Ynag Menampilkan Waktu Yang Bertambah  Sepanjang Jumlah Nilai Yang Ikut Bertambah.
Merge Sort Bekerja Hampir Sama Seriap Saat Karen aArraynay Dipisah, Dan Digabung Menggunakan Perbandingan, Baik Jika Arraynya Sudah Disusun Atau Belum.

## Attribute
Komponen | Keterangan |
|:--- |:--- |
| result = [] | menampung hasil akhir penggabungan |
|i | penunjuk indeks (pointer) yang melacak posisi elemen di dalam list left|
| j | melacak posisi di dalam list right |
## Example
###  code snippet 1

```python
def irisan(left, right):
    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        if left[i] < right[j]:
            i += 1
        elif left[i] > right[j]:
            j += 1
        else:
            result.append(left[i])
            i += 1
            j += 1

    return result

print(irisan([1, 2, 4, 6, 8], [2, 3, 6, 7, 8]))
# Output: [2, 6, 8]

```
###  code snippet 2

```python
def selisih_kiri(left, right):
    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        if left[i] < right[j]:
            result.append(left[i])
            i += 1
        elif left[i] > right[j]:
            j += 1
        else:
            i += 1
            j += 1

    result.extend(left[i:])
    return result

print(selisih_kiri([1, 2, 4, 6, 9], [2, 4, 5]))
# Output: [1, 6, 9]

```
###  code snippet 3
```python
def gabung_bergantian(left, right):
    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        result.append(left[i])
        result.append(right[j])
        i += 1
        j += 1

    result.extend(left[i:])
    result.extend(right[j:])
    return "".join(result)

print(gabung_bergantian("abc", "12345"))
# Output: a1b2c345

```
###  code snippet 4

```Python
def tambah_polinomial(left, right):
    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        if left[i][0] < right[j][0]:
            result.append(left[i])
            i += 1
        elif left[i][0] > right[j][0]:
            result.append(right[j])
            j += 1
        else:
            result.append((left[i][0], left[i][1] + right[j][1]))
            i += 1
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])
    return result

# Format: (pangkat, koefisien)
print(tambah_polinomial([(1, 2), (3, 4)], [(1, 5), (2, 3)]))
# Output: [(1, 7), (2, 3), (3, 4)]

```
###  code snippet 5
```Python
def merge_by_length(left, right):
    result = []
    i = j = 0

    while i < len(left) and j < len(right):
        if len(left[i]) <= len(right[j]):
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])
    return result

print(merge_by_length(["a", "cat", "apple"], ["to", "dog", "banana"]))
# Output: ['a', 'to', 'cat', 'dog', 'apple', 'banana']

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
- W3Schools. (n.d.). Python - Merge sort. https://www.w3schools.com/python/python_dsa_mergesort.asp (Diakses pada 29 Desember 2026).
