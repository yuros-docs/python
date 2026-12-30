---
date: 2026-12-29T13:39:00+07:00
title: "python-dsa-bubble-sort"
group: "DSA"
sorts: 246
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA -- Bubble Sort Translation"
---

## General


  DSA- Bubble Sort
Bubble Sort Adalah Sebuah Algoritma Yang Menyortir Sebuah Array Dari Sebuah Nilai Terkecil Menuju Sebuah Nilai Terbesar.
  
  Bagamiana Itu Bekerja:
1. Pergi Melalui Sebuah Array, Satu Data Untuk Satu Waktu.
2. Untuk Setiap Data, Bandingkan Sebuah Data Dengan Data Selanjutnya.
3. Jika Sebuah Data Itu Lebih Besar Daripada Selanjutnya, Tukar Sebuah Data  Menjadikan Data Terbesar Keluar Terakhir.
4. Pergi Menuju Sebuah Array Dengan Waktu Sebanyak Data Yang Ada Di Sebuah Array.
    Panduan Langkah Manual 
Sebelum Kita Mengimplementasikan Sebuah Algoritma Bubble Sort Di Sebuah Bahasa Pemograman, Mari JalankanSecara Manual Melalui Sebuah Array Pendek Untuk Sekali, Untuk Memahaminya.
Langkah 1: Kita Mulai Dengan Array Yang Belum Disortir
[7, 12, 9, 11, 3]
Langkah 2: Kita Lihat Di Dua Data Pertama, Apakah Sebuah Data Terendah Keluar Terlebih Dahulu? Ya, Jadi Kita Tidak Perlu Menukarnya.  
[*7, *12, 9, 11, 3]
Langkah 3:Ambil  Sat Lnagkah Kedepan Dan Lihat Di Data 12 Dan 9. Apakh Sebuah Data Terkecil Keluar Pertama>Tidak.
[7, *12, *9, 11, 3]
Langkah 4: Jadi Kita Peru Menukar Mereka Menjadikan *9 Keluar Pertama
[7, *9, *12, 11, 3]
Langkah 5: Ambil Satu Langkah Ke Depan, Lihat Ke 12 Dan 11.
[7, 9, *12, *11, 3]
Langkah 6: Kita Harus Menukarnya, Menjadikan 11 Keluar Sebelum 12.
[7, 9, *11, *12, 3]
Langkah 7: Lihat Ke 12 dan 3, Apakah Kita Perlu Menukar Mereka? Ya.
[7, 9, 11, *12, *3]
Langkah 8: Menukar 12 Dan 3 Menjadikan 3 Keluar Terlebih Dahulu.
[7, 9, 11,3, 12]
Ulangi Sampai Tidak Ada Penukaran Yang Dibutuhkan Dan Kamu Akan Mendapatkan Sorted Array. 
  Implementasi Bubble Sort Di Python
Untuk Mengimplementasikan Sebuah Algoritma Bubble Sort, Kita Butuh:
1.  Sebuah Array Dengan Data-Data untuk Disortir.
2. Sebuah Inner Loop Yang Berjalan Melalui Sebuah Array Dna Menukar-nukar Data Jika Sebuah Data Pertama itu Lebih besar Daripada Sebuah Data Selanjutnya. Loop Ini Harus Melalui Satu nilai Setiap Kali Itu Berjalan.
3. Sebuah Outer Loop Yang Mengontrol Berapa Kali Sebuah Inner Loop Harus Berjalan, Untuk Sebuah Array Dengan Nilai n, Outer Loop Harus Jalan Setiap Tipe Data Dikurang 1 (n-1 Times).
Sebuah Hasil Kodenya Terlihat Seperti Ini:
  mylist = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(mylist)
for i in range(n-1):
  for j in range(n-i-1):
    if mylist[j] > mylist[j+1]:
      mylist[j], mylist[j+1] = mylist[j+1], mylist[j]

print(mylist)
    Peningkatan Bubble Sort
Sebuah Algoritma Bubble Sort Dapat Ditingkatkan Sedikit.
Bayangkan Bahwa Sebuah Array Itu Hampir Selesai Disortir, Dengan Angka Terkecil Di Awal, Seperti Contoh Berikut:
Mylist= [7, 3, 9, 12, 11]

Di Kasus Ini, Sebuah Array Akan Disortir Setelah Percobaan Pertama, Tetapi Sebuah Algoritma Bubble Sort Akan Lanjut Untuk Berjalan Tanpa Menukar Elemen Dan Itu Tidak Efisien.
Jika Sebuah Algoritma Berjalan Melalui Sebuah Array Sekali Tanpa Meenukar Menukar Data Apa pun, Sebuah Array Harus Selesai Disortir, Dan Kita Dapat Menghentikan Algoritmanya, Seperti Berikut:
```python
  mylist = [7, 3, 9, 12, 11]

n = len(mylist)
for i in range(n-1):
  swapped = False
  for j in range(n-i-1):
    if mylist[j] > mylist[j+1]:
      mylist[j], mylist[j+1] = mylist[j+1], mylist[j]
      swapped = True
  if not swapped:
    break

print(mylist)
```
   Kompleksitas Waktu Bubble Sort
Sebuah Loop Algoritma Bubble Sort Melalui Setiap Data Di dalam Array, Membandingkannya Ke Sebuah Nilai Di Sampingnya. Jadi Untuk Sebuah Array Bernilai n, Harus ada n untuk Perbandingan Di Satu Loop.
Dan Setelah Satu Loop, Sebuah Array Akan Berjalan Memutar Lagi Dan Lagi Dengan n Waktu.
ini Berarti  Ada Perbandingan N * N Ynag Telah Selesai Secara Keseluruhan, Jadi Sebuah kompleksitas Waktu Untuk Bubble Sort Adalah : O(n2)
Sebuah Grafik Mndeskripsikan Sebuah Kompleksitas Waktu Bubble Sort Terlihat Seperti Ini:

## Attribute
Komponen | Keterangan |
|:--- |:--- |
| mylist[j], mylist[j+1] = mylist[j+1], mylist[j] | Menukar posisi kedua elemen jika kondisi if terpenuhi (angka yang lebih besar digeser ke kanan). |
|Swapped = True | Mengubah penanda menjadi True sebagai bukti bahwa ada pertukaran data pada putaran tersebut|

## Example
###  code snippet 1
Pencarian Basic
```python
produk = [
    {"nama": "Mouse", "harga": 150000},
    {"nama": "Keyboard", "harga": 350000},
    {"nama": "Kabel USB", "harga": 50000}
]
n = len(produk)

for i in range(n - 1):
    swapped = False
    for j in range(n - i - 1):
        if produk[j]["harga"] > produk[j + 1]["harga"]:
            produk[j], produk[j + 1] = produk[j + 1], produk[j]
            swapped = True
    if not swapped:
        break

print(produk)
```
###  code snippet 2

```python
mylist = [7, 3, 9, 12, 11]
n = len(mylist)

for i in range(n - 1):
    swapped = False
    for j in range(n - i - 1):
        if mylist[j] > mylist[j + 1]:
            mylist[j], mylist[j + 1] = mylist[j + 1], mylist[j]
            swapped = True
    print(f"Putaran ke-{i+1}: {mylist}")
    if not swapped:
        print("Sudah terurut, berhenti lebih awal!")
        break
```
###  code snippet 3
```python
def bubble_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        swapped = False
        for j in range(n - i - 1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
                swapped = True
        if not swapped:
            break
    return arr

data_nilai = [85, 70, 95, 60, 80]
print(bubble_sort(data_nilai))  # Output: [60, 70, 80, 85, 95]
```
###  code snippet 4

```python
buah = ["Mangga", "Apel", "Jeruk", "Pisang", "Anggur"]
n = len(buah)

for i in range(n - 1):
    swapped = False
    for j in range(n - i - 1):
        if buah[j] > buah[j + 1]:
            buah[j], buah[j + 1] = buah[j + 1], buah[j]
            swapped = True
    if not swapped:
        break

print(buah)  # Output: ['Anggur', 'Apel', 'Jeruk', 'Mangga', 'Pisang']
```
###  code snippet 5
```python
angka = [7, 3, 9, 12, 11]
n = len(angka)

for i in range(n - 1):
    swapped = False
    for j in range(n - i - 1):
        if angka[j] < angka[j + 1]:  # Diubah menjadi '<'
            angka[j], angka[j + 1] = angka[j + 1], angka[j]
            swapped = True
    if not swapped:
        break

print(angka)  # Output: [12, 11, 9, 7, 3]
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
- W3Schools. (n.d.). Python - Bubble Sort As Part Of DSA .https://www.w3schools.com/python/python_dsa_bubblesort.asp
