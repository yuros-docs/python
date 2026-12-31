---
date: 2026-12-29T09:00:00+07:00
title: "python-dsa-Radix-Sort"
group: "DSA"
sorts: 251
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA -Radix-Sort Translation"
---

## General


Sebuah Algoritma Radix Sort Menyusun Sebuah Array Dengan Digit Individu, Dimulai Dengan Digit Paling Tidak Signifikan (Yang Paling Kanan).
Sebuah Radix (Atau Basis) Adalah Nomor Digit Unik Di Sistem Nomor. Di Sistem Desimal Yang Kita Biasa Pakai, Ada 10 Digit Berbeda Dari 0 Sampai 9.
Radix Sort Menggunakan Basis (Radix) Untuk Menempatkan Nilai-Nilai Desimal Ke Dalam 10 Wadah (Atau Kontainer) Berbeda, Yang Disesuaikan Dengan Digit Yang Sedang Diproses, 
Lalu Mengembalikannya Ke Dalam Array Sebelum Beralih Ke Digit Berikutnya.
Radix Sort Adalah Algoritma Non-Komparatif Yang Hanya Dapat Digunakan Untuk Bilangan Bulat Non-Negatif.

Algoritma Radix Sort Dapat Dijelaskan Sebagai Berikut:
    Bagaimana Cara Kerjanya 
1. Mulai Dengan Digit Paling Tidak Signifikan (Paling Kanan)
2. Susun Nilai-Nilainya Berdasarkan Sebuah Digit Yang Sedang Ditinjau Dengan Cara Menempatkan Setiap Nilai Ke Dalam Grup (Bucket) Yang Sesuai Dengan Digit Tersebut, Lalu Kembalikan Nilai-Nilai Itu Ke Dalam Array Dengan Susunan Yang Tepat
3. Pindahkan Ke digit Selanjutnya, Dan Susun Ulang Lagi, Seperti Langkah Diatas Sampai Tidak Ada Digit Tersisa
### Stable Sorting/Penyusunan Stabil 
Radix Sort Harus Menyusun Elemen-Elemen Di Cara yang Stabil Untuk Hasil Yang Tersusun Dengan Tepat.
Sebuah Algoritma Sorting Yang Stabil Adalah Algoritma Yang Menjaga Urutan Elemen Dengan Nilai Sama Sebelum Dan Sesudah Penyusunan. Mari Kita Katakan Kita Punya Dua Elemen 'K' Dan 'L', Dimana 'K' Masuk Sebelum 'L', Keduanya Mempunyai Nilai "3". Sebuah Algoritma Sorting Itu Dikatakan Stabil Jika Elemen 'K' Masih Masuk Pertama Sebelum 'L' Setelah Array Disusun.

Membahas Tentang Algoritma Pengurutan Stabil Untuk Algoritma-Algoritma Yang Telah Kita Pelajari Sebelumnya Sedikit Masuk Akal, Karena Hasilnya Akan Tetap Sama Terlepas Dari Apakah Algoritma Tersebut Stabil Atau Tidak. Namun, Bagi Radix Sort, Sifat Stabil Dalam Pengurutan Menjadi Sangat Penting Karena Elemen-Elemen Diurutkan Berdasarkan Satu Digit Demi Satu Digit.

Oleh Karena Itu, Setelah Elemen-Elemen Diurutkan Berdasarkan Digit Yang Paling Tidak Signifikan Dan Proses Berlanjut Ke Digit Berikutnya, Kita Harus Memastikan Bahwa Urutan Yang Telah Terbentuk Pada Posisi Digit Sebelumnya Tidak Rusak. Inilah Alasan Mengapa Radix Sort Harus Melakukan Pengurutan Pada Setiap Posisi Digit Secara Stabil.

Simulasi Di Sumber Terkait Ini Memperlihatkan Bagaimana Proses Pengurutan Ke Dalam Kelompok-Kelompok (Buckets) Dilakukan. Untuk Memahami Lebih Dalam Cara Kerja Pengurutan Stabil, Anda Juga Dapat Mencoba Melakukan Pengurutan Secara Tidak Stabil/Unstable Sorting, Yang Nantinya Akan Menghasilkan Urutan Yang Keliru. Pengurutan Menjadi Tidak Stabil Jika Elemen-Elemen Dimasukkan Ke Dalam Bucket Mulai Dari Bagian Akhir Array, Bukan Dari Bagian Awalnya.
### Cara Kerja Manual 
Mari Coba Lakukan Penyusunan Manual, Hanya Untuk Mendapatkan Pemahaman Lebih Baik Tentang Bagaimana Radix Sort Bekerja Sebelum Diimplementasikan Di Bahasa Pemograman 
Langkah 1: Kita Mulai Dengan Array Yang Belum Disusun, Dan Sebuah Array kosong Untuk Menampung Nilai Dengan Basis (Radix) Yang Cocok, Dari 0 Hingga 9. 
myArray = [ 33, 45, 40, 25, 17, 24]
radixArray = [ [], [], [], [], [], [], [], [], [], [] ]
Langkah 2: Kita Mulai Menyusun Dengan Fokus Ke Digit Paling Tidak Signifikan.
myArray = [ 33, 45, 4*0, 25, 17, 24]

radixArray = [ [], [], [], [], [], [], [], [], [], [] ]
Langkah 3: Sekarang Kita Pindahkan Elemen-Elemen Ke Posisi Tepat Di RadixArray Menurut Digit Yang Sedang Ditinjau. Elemen -Elemen Diambil Dari Awal 'MyArray' Lalu Ditempatkan Ke Posisi Yang Sesuai Di Dalam RadixArray. 
myArray = [ ]
radixArray = [ [40], [], [], [33], [24], [45, 25], [], [17], [], [] ]
Langkah 4: Kita Pindahkan Elemen-Elemen Tersebut Kembali Ke Dalam Array Awal, Dan Dengan Demikian Proses Pengurutan Untuk Digit Yang Paling Tidak Signifikan Telah Selesai. Elemen-Elemen Diambil Dari Bagian Akhir `Radixarray` Lalu Ditempatkan Ke Bagian Awal `Myarray`.
myArray = [ 40, 33, 24, 45, 25, 17 ]
radixArray = [ [], [], [], [], [], [], [], [], [], [] ]
Langkah 5: Kita Beralih Ke Digit Berikutnya. Perhatikan Bahwa Nilai 45 Dan 25 Tetap Berada Dalam Urutan Yang Sama Satu Sama Lain Seperti Saat Awal, Karena Kita Melakukan Pengurutan Dengan Cara Yang Stabil.
myArray = [ 40, 33, 24, 45, 25, 17 ]
radixArray = [ [], [], [], [], [], [], [], [], [], [] ]
Langkah 6: Kita Pindahkan Elemen-Elemen Ke Radix Array Menurut Digit Yang Sedang Ditinjau.
myArray = [ ]
radixArray = [ [], [17], [24, 25], [33], [40, 45], [], [], [], [], [] ]
Langkah 7: Kita Pindahkan Kembali Ke Awal Dari Array MyArray, Dari Bagian Belakang RaddixArray.
myArray = [ 17, 24, 25, 33, 40, 45 ]
radixArray = [ [], [], [], [], [], [], [], [], [], [] ]
Sortingnya Selesai!

### Implementasi Radix Sort Di Python 
Untuk Mengimplementasikan Radix Sort Kita Butuh: 
1. Sebuah Array Dengan Integer-Integer Non-Negatif Ynag Perlu Disusun
2. Sebuah Array Dua Dimensi Dengan Indeks Dari 0 Sampai 9 Untuk Menyimpan Nilai Dengan Basis Yang Sedang Diurus.
3. Sebuah Loop/Perulangan Yang Mengambil nilai Dari Array Tak Tersortir Dan Menaruhnya Di Posisi Tepat Di Array Radix Dua Dimensi.
4. Sebuah Loop Yang Menyimpan Nilai Kembali Ke Array Asal Dari Radix Array
5. Sebuah Outer Loop Yang Berjalan Sebanyak Jumlah Digit Di Nilai Tertinggi.
Hasil Kodenya Seperti Ini:
```python 
mylist = [170, 45, 75, 90, 802, 24, 2, 66]
print("Original array:", mylist)
radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1

while maxVal // exp > 0:

  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
      val = bucket.pop()
      mylist.append(val)

  exp *= 10

print(mylist)
```
Di Baris 7(while maxVal // exp > 0:): Kita Gunakan Pembagian Bulat ("//") Untuk Membagi Nilai Maksimum 802 Dengan 1 Pada Saat Perulangan `While` Dijalankan Untuk Pertama Kalinya; Pada Perulangan Berikutnya, Nilai Tersebut Dibagi Dengan 10, Dan Pada Perulangan Terakhir, Dibagi Dengan 100. Saat Menggunakan Pembagian Bulat ("//"), Angka Apa Pun Di Belakang Titik Desimal Akan Diabaikan, Dan Hasilnya Berupa Bilangan Bulat.
Di Baris 11( radixIndex = (val // exp) % 10): Ditentukan Dimana Harusnya Sebuah Nilai Ditaruh Di Dalam Radix Array Berdasarkan Basisnya Atau Digit Yang Ditinjau. Untuk Contoh, pada iterasi kedua dari perulangan `while` luar, nilai `exp` adalah 10. Nilai 170 jika dibagi dengan 10 akan menghasilkan 17. Operasi `% 10` membagi angka dengan 10 dan mengembalikan sisanya. Dalam kasus ini, 17 dibagi dengan 10 menghasilkan satu kali pembagian dengan sisa 7. Dengan demikian, nilai 170 ditempatkan pada indeks 7 di Dalam `radixArray`.
### Radix Sort Menggunakan Algoritma Sorting Lainnya.
Radix Sort Dapat Sebenarnya Diimplementasikan Bersama Dengan Algoritma Sorting lainnya Selama Stabil. Ini Berarti Saat Berurusan Dengan Penyusunan Digit Spesifik, Segala Algoritma Stable Sorting Dapat Bekerja, Seperti Counting Sort Atau Bubble  Sort.
Implementasi Radix Sort Ini Yang Menggunakan Bubble Sort Untuk Menyusun Digit Individual: 
### Contoh: Sebuah Algoritma Radix Sort Yang Menggunakan Bubble Sort:
```python
def bubbleSort(arr):
  n = len(arr)
  for i in range(n):
    for j in range(0, n - i - 1):
      if arr[j] > arr[j + 1]:
        arr[j], arr[j + 1] = arr[j + 1], arr[j]

def radixSortWithBubbleSort(arr):
  max_val = max(arr)
  exp = 1

  while max_val // exp > 0:
    radixList = [[],[],[],[],[],[],[],[],[],[]]

    for num in arr:
      radixIndex = (num // exp) % 10
      radixList[radixIndex].append(num)

    for bucket in radixList:
      bubbleSort(bucket)

    i = 0
    for bucket in radixList:
      for num in bucket:
        arr[i] = num
        i += 1

    exp *= 10

mylist = [170, 45, 75, 90, 802, 24, 2, 66]

radixSortWithBubbleSort(mylist)

print(mylist)
```
### Kompleksitas Waktu Radix Sort
Sebuah kompleksitas Waktu Untuk Radix Sort Adalah O(n*k)
Ini Berarti Radix Sort Bergantung Pada Nilai-Nilai Yang Perlu Disusun (n) Dan Nomor Digit Di Nilai Tertinggi(k).

Sebuah Skenario Terbaik Untuk Radix Sort Adalah jika Ada Banyak Nilai-Nilai Yang Perlu Disusun Tetapi Nilainya Hanya Mempunyai Sedikit Digits. Untuk Contoh Jika Ada Lebih Dari Sejuta Nilai Untuk Disusun, Dan Nilai Terbesar Itu 999, Hanya dengan 3 Digit, Untuk Hal Seperti Itu Kompleksitas Waktunya O(n*k) Dapat Di Sederhanakan Jadi O(n).
Sebuah Skenario Terburuk  Untuk Radix Sort Akan Menjadi Jika Jumlah Digit Pada Nilai Terbesar Sama Dengan Jumlah Nilai Yang Akan Diurutkan. Skenario Ini Mungkin Tidak Umum, Namun Dalam Kasus Tersebut, Kompleksitas Waktunya Adalah O(n2).
Paling Umum Atau Rata Ratanya Mungkin Saja Jika Nomor Digit (K) Adalah Seperti K(n)=Log n. Jika ya, Kompleksitas Waktu Radix Sort Adalah O(n*Log n). Sebuah Contoh Dari Kejadian ini Akan Terjadi Jika Ada 1.000.000 Nilai Untuk Disusun Dan Nilainya Punya 6 Digits. 

## Attribute
Komponen | Keterangan |
|:--- |:--- |
| radixSortWithBubbleSort(mylist) | pemanggilan fungsi algoritma Radix Sort yang menggunakan Bubble Sort sebagai metode pengurutan di setiap digit angkanya |
## Example
###  code snippet 1

```python
def bubbleSortDesc(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n - i - 1):
            if arr[j] < arr[j + 1]:  # Diubah menjadi lebih kecil (<)
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

def radixSortDesc(arr):
    max_val = max(arr)
    exp = 1
    while max_val // exp > 0:
        radixList = [[] for _ in range(10)]
        for num in arr:
            radixIndex = (num // exp) % 10
            radixList[radixIndex].append(num)

        for bucket in radixList:
            bubbleSortDesc(bucket)

        i = 0
        # Membaca bucket dari indeks 9 turun ke 0
        for bucket in reversed(radixList):
            for num in bucket:
                arr[i] = num
                i += 1
        exp *= 10

mylist = [170, 45, 75, 90, 802, 24, 2, 66]
radixSortDesc(mylist)
print(mylist)
# Output: [802, 170, 90, 75, 66, 45, 24, 2]

```
###  code snippet 2

```python
def insertionSort(arr):
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1
        while j >= 0 and arr[j] > key:
            arr[j + 1] = arr[j]
            j -= 1
        arr[j + 1] = key

def radixSortWithInsertion(arr):
    max_val = max(arr)
    exp = 1
    while max_val // exp > 0:
        radixList = [[] for _ in range(10)]
        for num in arr:
            radixList[(num // exp) % 10].append(num)

        for bucket in radixList:
            insertionSort(bucket)

        arr[:] = [num for bucket in radixList for num in bucket]
        exp *= 10

mylist = [170, 45, 75, 90, 802, 24, 2, 66]
radixSortWithInsertion(mylist)
print(mylist)
# Output: [2, 24, 45, 66, 75, 90, 170, 802]

```
###  code snippet 3
```python
def bubbleSortStr(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

def radixSortKata(arr):
    if not arr:
        return
    panjang_kata = len(arr[0])
    # Iterasi dari huruf paling belakang ke depan
    for pos in range(panjang_kata - 1, -1, -1):
        buckets = [[] for _ in range(26)]
        for kata in arr:
            idx = ord(kata[pos].lower()) - ord('a')
            buckets[idx].append(kata)

        for bucket in buckets:
            bubbleSortStr(bucket)

        arr[:] = [kata for bucket in buckets for kata in bucket]

kode = ["cat", "bat", "rat", "car", "bar", "ant"]
radixSortKata(kode)
print(kode)
# Output: ['ant', 'bar', 'bat', 'car', 'cat', 'rat']

```
###  code snipet 4

```Python
def bubbleSort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

def radixSortTrace(arr):
    max_val = max(arr)
    exp = 1
    while max_val // exp > 0:
        radixList = [[] for _ in range(10)]
        for num in arr:
            radixList[(num // exp) % 10].append(num)

        for bucket in radixList:
            bubbleSort(bucket)

        arr[:] = [num for bucket in radixList for num in bucket]
        print(f"Digit ke-{exp}: {arr}")
        exp *= 10

radixSortTrace([170, 45, 75, 90, 802, 24, 2, 66])

```
###  code snippet 5
```python
def bubbleSort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

def radixSortTrace(arr):
    max_val = max(arr)
    exp = 1
    while max_val // exp > 0:
        radixList = [[] for _ in range(10)]
        for num in arr:
            radixList[(num // exp) % 10].append(num)

        for bucket in radixList:
            bubbleSort(bucket)

        arr[:] = [num for bucket in radixList for num in bucket]
        print(f"Digit ke-{exp}: {arr}")
        exp *= 10

radixSortTrace([170, 45, 75, 90, 802, 24, 2, 66])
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
- W3Schools. (n.d.). Python - Radix Sort. https://www.w3schools.com/python/python_dsa_radixsort.asp (Diakses pada 29 Desember 2026).
