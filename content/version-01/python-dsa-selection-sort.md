---
date: 2026-12-29T14:37:00+07:00
title: "python-dsa-Selection-Sort"
group: "DSA"
sorts: 247
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA - Selection Sort Translation"
---

## General
Sebuah Algoritma Selection Sort ( Penggolongan Pilihan) Menemukan Data Terkecil Di Dalam Sebuah Array Dan Memindahkannya Ke Baris Depan Sebuah Array 
Seuah Algoritma Dilihat Mmelalui Sebuah Array Lagi Dan Lagi, Memindahkan Dana Terkecil Selanjutnya Ke Depan, Sampai Array Terkelompok Atau Tersortir.

      Bagaimana Cara Kerjanya; 
  1. Berjalan Melalui Sebuah Array Untuk Menemukan Sebuah Data Terkecil.
  2. Memindahkan Data Terkecil Ke Depan Bagian Array Yang Belum Disortir  
  3. Berjalan Melalui Sebuah Array Lagi Selama Masih Ada Data-Data Di Dalam Array
     Panduan Langkah Manual
Sebelum Kita Mengimpelementasikan Sebuah Algoritma Selection Sort Di Program Python, Mari Secara Manual Menjalankannya Melalui Sebuah Array pendek Sekali, Hanya Untuk Mendapatkan Sebuah Pemahaman.
Langkah 1: Kita Mulai Dengan Array Yang Belum Tersortir.
[7, 12, 9, 11, 3]
Langkah 2: Melalui Sebuah Array, Satu Data Sekali. Dimana Data Terkecil? 3, Bukan?
[7, 12, 9, 11, *3]
Langkah 3: Pindah Sebuah Nilai Terkecil (3) Ke Bagian Depan Sebuah Array.
[*3, 7, 12, 9, 11]
Langkah 4: Lihat Melalui Seluruh Data Yang Ada, Dimulai Dari 7. 7 Merupakan Data Terkecil Dan Sudah Ada Di Bagian Depan Array Jadi Kita Tidak Perlu Memindahkannya
[3, *7, 12, 9, 11]
Langkah 5:Lihat Keseluruh Sebuah Array Tersebut: 12, 9 Dan 11. 9 Merupakan Data Terkecil.
[ 3, 7, 12, *9, 11]
Langkah 6: Pindah 9 Ke Depan
[ 3, 7, 9, 12, 11]
Langkahh 7: Lihat Ke 12 Dan 11, 11 Yang Terkecil
[ 3, 7, 9, 12, *11]
Langkah 8:Pindahkan Ke Bagian Depan
[ 3, 7, 9,11, 12]
Akhirnya Array tersebut Teresotir
      Implementasi Selection Sort Di Python
Untuk Mengimplementasikan Sebuah Algoritma Selection Sort Di Python, Kita Butuh:
1. Sebuah Array Dengan Data-Data Untuk Disortir
2. Sebuah Inner Loop Ynag Berjalan Melalui Sebuah Array. Loop Ini Harus Memutar Melalui Sekurangnya 1 Data untuk Setiap Kali Berjalan.
4, Sebuah Outer Loop Yang Mengendalikan Seberapa Banyak Waktu Harus Berjalan, Untuk Sebuah Array Dengan Nilai N, Outer Loop Harus Berjalan  -1 Kali.
Sebuah Hasil Kode Terlihat Seperti Ini:
```python
Mylist = [64, 34, 25, 5, 22, 11, 90, 12]

n = len(mylist)
for i in range(n-1):
  min_index = i
  for j in range(i+1, n):
     if mylist[j] < mylist[min_index]:
       min_index = j
  min_value = mylist.pop(min_index)
  mylist.insert(i, min_value)

print(mylist)
```
      Masalah Shifting Selection Sort
Sebuah Algoritma Selection Sort Dapat Dikembangkan Sedikit
Di Kode Di Atas, Sebuah Nilai Terkecil Dihapus Dan Lalu Dimasukkan Di  Bagian Depan Array.
Setiap Kali Elemen Data Terkecil Selanjutnya Dihapus, Seluruh Elemen Yang Mengikutinya Harus Dipindah Satu Tempat Menurun Untuk Mengganti Penghapusan Tersebut.
Operasi Pemindahan Ini Membutuhkan Banyak Waktu, Dan Kita Bahkan Belum Selesai! Setelah Data Terkecil {5} Ditemukan Dan Dihapus, Itu Dimasukkan Di Bagian Depan Mulainya Array, membuat Semua Data Yang Mengikutinya Untuk Berpindah Satu Posisi Untuk Memberi Tempat Untuk Data Baru
#### Catatan: Kamu Tidak Akan Menemukan Operasi Perpindahan Ini Di Kode Jika Kmau Menggunakan Bahasa Pemograman Tingkat Atas Seperti Python Atau Java Tetapi, Sebuah Operasi Perpindahan Masih Terjadi Di Latar Belakang. Operasi Perpindahan Seperti Berikut Membutuhkan Waktu Lebih Untuk Komputer Melakukannya, Dimana Dapat Menjadi Sebuah Masalah.
      Solusi: Tukar Data/Nilai
Daripada Seluruh Data Berpindah, Tukar Sebuah Data Tekeci(5) Dengan Data Pertama (64) Seperti Dibawah 
[*64, 34, 25, *5, 22, 11, 90, 12] Menjadi [5, 34, 25, 64, 22, 11, 90, 12]
Kita Dapat Menukar Data Seperti Data Diatas Karena Data Terkecil Berakhir Di Posisi Yang Benar, Dan Tidak Masalah Dimana Kita Menaruh Data Lain Yang Kita Telah Tukar Karena Datanya Belum Disortir Juga.
Kita Akan Memasukkan Perkembangan Di Dalam Algoritma Selection Sort: 
```python
mylist = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(mylist)
for i in range(n):
  min_index = i
  for j in range(i+1, n):
     if mylist[j] < mylist[min_index]:
       min_index = j
  mylist[i], mylist[min_index] = mylist[min_index], mylist[i]

print(mylist)
```
      Kompleksitas Waktu Selection Sort 
Selection Sort Menyortir Sebuah Array Dari Data-Data N.
Rata-Rata, Sekitar n/2 Elemen Dibandingkan Untuk Menemukan Sebuah Data Terkecil Di setiap Putara/Loop.
Dan Selection Sort Harus Menjalankan Sebuah Loop Untuk Menemukan Data Terkecil Kira-Kira n Kali
Kita Mendapatkan Kompleksitas Waktu: O(n/2xn)=O(n2)
Sebuah Kompleksitas Waktu Untuk Algoritma Selection Sort Dapat Ditampilkan Dalam Sebuah Grafik Dengan Arah Garis Menunjukkan Waktu Yang Terus Bertambah Selaras Dengan Jumlah Data Yang Disortir.

## Attribute
Komponen | Keterangan |
|:--- |:--- |
|n= len(mylist)|Menghitung Dan Meenyimpan Jumlah Total Elemen Dalam Mylist |

## Example
###  code snippet 1
Pencarian Basic
```python
nilai_mahasiswa = [("Andi", 78), ("Budi", 92), ("Citra", 65), ("Dina", 85)]
n = len(nilai_mahasiswa)

for i in range(n - 1):
    min_index = i
    for j in range(i + 1, n):
        if nilai_mahasiswa[j][1] < nilai_mahasiswa[min_index][1]:
            min_index = j
    nilai_mahasiswa[i], nilai_mahasiswa[min_index] = nilai_mahasiswa[min_index], nilai_mahasiswa[i]

print(nilai_mahasiswa)  # Output: [('Citra', 65), ('Andi', 78), ('Dina', 85), ('Budi', 92)]
```
###  code snippet 2

```python
mylist = [64, 34, 25, 12, 22, 11, 90, 5]
n = len(mylist)

for i in range(n - 1):
    min_index = i
    for j in range(i + 1, n):
        if mylist[j] < mylist[min_index]:
            min_index = j
    mylist[i], mylist[min_index] = mylist[min_index], mylist[i]
    print(f"Putaran ke-{i+1} (tukar {mylist[i]}): {mylist}")
```
###  code snippet 3
```python
def selection_sort(arr):
    n = len(arr)
    for i in range(n - 1):
        min_index = i
        for j in range(i + 1, n):
            if arr[j] < arr[min_index]:
                min_index = j
        if min_index != i:  # Tukar hanya jika posisi berubah
            arr[i], arr[min_index] = arr[min_index], arr[i]
    return arr

skor = [45, 12, 89, 33, 71]
print(selection_sort(skor))  # Output: [12, 33, 45, 71, 89]
```
###  code snippet 4

```python
kota = ["Jakarta", "Bandung", "Surabaya", "Denpasar", "Ambon"]
n = len(kota)

for i in range(n):
    min_index = i
    for j in range(i + 1, n):
        if kota[j] < kota[min_index]:
            min_index = j
    kota[i], kota[min_index] = kota[min_index], kota[i]

print(kota)  # Output: ['Ambon', 'Bandung', 'Denpasar', 'Jakarta', 'Surabaya']
```
###  code snippet 5
```python
angka = [64, 34, 25, 12, 22, 11, 90, 5]
n = len(angka)

for i in range(n):
    max_index = i
    for j in range(i + 1, n):
        if angka[j] > angka[max_index]:  # Diubah menjadi '>'
            max_index = j
    angka[i], angka[max_index] = angka[max_index], angka[i]

print(angka)  # Output: [90, 64, 34, 25, 22, 12, 11, 5]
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
- W3Schools. (n.d.). Python - Selection Sort.https://www.w3schools.com/python/python_dsa_selectionsort.asp (Diakses pada 29 Desember 2026).
