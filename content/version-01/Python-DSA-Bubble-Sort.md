---
date: 2026-12-28T22:20:00+07:00
title: "python dsa - bubble sort"
group: "python dsa"
sorts: 247
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python dsa - bubble sort on w3schools website."
---

## General
Bubble Sort adalah algoritma pengurutan yang digunakan untuk mengurutkan elemen dalam sebuah array dari nilai terkecil hingga terbesar. 

Nama "Bubble" berasal dari cara kerja algoritma ini, yaitu membuat nilai terbesar secara bertahap bergerak ke bagian akhir array seperti gelembung yang naik ke permukaan.

Cara kerja Bubble Sort: 
1. Memeriksa elemen dalam array satu per satu.
2. Membandingkan setiap elemen dengan elemen berikutnya.
3. Jika elemen pertama lebih besar daripada elemen berikutnya, kedua nilai tersebut ditukar.
4. Proses dilakukan berulang kali sampai seluruh elemen berada dalam urutan yang benar.

Pada setiap putaran, nilai terbesar yang belum berada di posisi akhir akan berpindah ke bagian paling kanan array.

**Peningkatan Bubble Sort**

Bubble Sort dapat ditingkatkan dengan menggunakan variabel swapped. Variabel tersebut digunakan untuk mengetahui apakah terjadi pertukaran nilai selama satu putaran. Jika tidak ada nilai yang ditukar, berarti array sudah terurut sehingga proses dapat dihentikan lebih Bubble Sort dapat ditingkatkan dengan menggunakan variabel swapped.

Variabel tersebut digunakan untuk mengetahui apakah terjadi pertukaran nilai selama satu putaran. Jika tidak ada nilai yang ditukar, berarti array sudah terurut sehingga proses dapat dihentikan lebih awal.

## Attribute
Karakteristik Bubble Sort: 
1. Mengurutkan data dari nilai terkecil ke terbesar.
2. Membandingkan dua elemen yang berdekatan.
3. Menukar posisi elemen jika urutannya salah.
4. Menggunakan perulangan bersarang (nested loop).
5. Setiap putaran menempatkan nilai terbesar yang belum terurut ke bagian akhir array.
6. Dapat ditingkatkan menggunakan variabel swapped untuk menghentikan proses lebih awal.

## Example

###  code snipet 1 - Mengurutkan Kumpulan Angka 
```
my_array = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(my_array)

for i in range(n-1):
    for j in range(n-i-1):
        if my_array[j] > my_array[j+1]:
            my_array[j], my_array[j+1] = my_array[j+1], my_array[j]

print("Sorted array:", my_array)
```
**Output:**
```
Sorted array: [5, 11, 12, 22, 25, 34, 65, 90]
```
**Penjelasan:** Program membandingkan angka yang berdekatan dan menukar posisinya jika angka pertama lebih besar. Proses dilakukan sampai seluruh angka terurut.

###  code snipet 2 - Mengurutkan Nilai Siswa
```
my_array = [85, 70, 95, 60, 80]

n = len(my_array)

for i in range(n-1):
    for j in range(n-i-1):
        if my_array[j] > my_array[j+1]:
            my_array[j], my_array[j+1] = my_array[j+1], my_array[j]

print("Sorted grades:", my_array)
```
**Output:**
```
Sorted grades: [60, 70, 80, 85, 95]
```
**Penjelasan:** Program mengurutkan nilai siswa dark nilai terendah hingga tertinggi menggunakan metode Bubble Sort.

###  code snipet 3 - Mengurutkan Harga Barang
```
my_array = [25000, 10000, 50000, 15000, 30000]

n = len(my_array)

for i in range(n-1):
    for j in range(n-i-1):
        if my_array[j] > my_array[j+1]:
            my_array[j], my_array[j+1] = my_array[j+1], my_array[j]

print("Sorted prices:", my_array)
```

**Output:**
```
Sorted prices: [10000, 15000, 25000, 30000, 50000]
```
**Penjelasan:** Program mengurutkan harga barang dari yang paling murah hingga paling mahal.

###  code snipet 4 - Mengurutkan Data dengan Bubble Sort Improvement
```
my_array = [7, 3, 9, 12, 11]

n = len(my_array)

for i in range(n-1):
    swapped = False

    for j in range(n-i-1):
        if my_array[j] > my_array[j+1]:
            my_array[j], my_array[j+1] = my_array[j+1], my_array[j]
            swapped = True 
          
    if not swapped: 
        break 

print("Sorted array:", my_array) 
```
**Output:**
```
Sorted array: [3, 7, 9, 11, 12]
```
**Penjelasan:** Program menggunakan variabel swapped untuk mengetahui apakah terjadi pertukaran nilai. Jika tidak ada pertukaran, proses pengurutan langsung dihentikan.

###  code snipet 5 - Mengurutkan Nomor Produk 
```
my_array = [105, 102, 108, 101, 104, 103]

n = len(my_array)

for i in range(n-1):
    for j in range(n-i-1):
        if my_array[j] > my_array[j+1]:
            my_array[j], my_array[j+1] = my_array[j+1], my_array[j]

print("Sorted product codes:", my_array)
```
**Output:**
```
Sorted product codes: [101, 102, 103, 104, 105, 108]
```
**Penjelasan:** Program mengurutkan nomor produk berdasarkan angka dari yang terkecil hingga terbesar menggunakan perbandingan elemen yang berdekatan.

## Security and Privacy

Tidak ada.

## Technical Summary

Bubble Sort merupakan algoritma pengurutan yang membandingkan dua elemen berdekatan dan menukarnya jika urutannya tidak sesuai. 

Algoritma ini menggunakan dua perulangan, yaitu perulangan luar dan perulangan dalam. Perulangan luar mengatur jumlah putaran, sedangkan perulangan dalam membandingkan dan menukar elemen. 

Kompleksitas waktu Bubble Sort secara umum adalah O(n²). Algoritma ini dapat ditingkatkan dengan menggunakan variabel swapped agar proses berhenti ketika tidak ada pertukaran nilai.

## Spesifications

Untuk menerapkan Bubble Sort diperlukan: 
1. Array yang berisi nilai untuk diurutkan.
2. Fungsi len() untuk mengetahui jumlah elemen array.
3. Perulangan luar untuk mengatur jumlah putaran.
4. Perulangan dalam untuk membandingkan elemen yang berdekatan.
5. Kondisi if untuk memeriksa urutan elemen.
6. Pertukaran nilai menggunakan teknik assignment.
7. Variabel swapped untuk versi Bubble Sort yang telah ditingkatkan.

## Compability

| Teknologi / Komponen | Hubungan dengan Bubble Sort | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menerapkan algoritma Bubble Sort. |
| Python List | Struktur data | Menyimpan kumpulan elemen yang akan diurutkan. |
| Array | Struktur data | Menjadi kumpulan elemen yang diperiksa dan diurutkan secara berurutan. |
| len() | Fungsi bawaan python | Digunakan untuk mengetahui jumlah elemen dalam array atau list. |
| Nested Loop | Struktur perulangan | Digunakan untuk mengatur putaran pengurutan dan membandingkan elemen yang berdekatan. |
| Assignment | Operasi penugasan | Digunakan untuk menukar posisi dua elemen ketika urutannya salah. |
| swapped | Variabel kontrol | Digunakan pada versi peningkatan Bubble Sort untuk mengetahui apakah terjadi pertukaran sehingga proses dapat dihentikan lebih awal. |
## Reference

- W3Schools. (n.d.). Bubble sort with Python. https://www.w3schools.com/python/python_dsa_bubblesort.asp
   
