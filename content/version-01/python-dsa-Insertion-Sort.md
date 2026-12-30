---
date: 2026-12-29T14:35:00+07:00
title: "python-dsa-Insertion Sort"
group: "DSA"
sorts: 248
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA -Insertion Sort- Translation"
---

## General


Sebuah Algoritma Insertion Sort Memakai Satu Bagian Dari Sebuah Array Untuk Menyimpan Sebuah Data Yang Telah Tersortir, Dan Bagian Lain Dari Array Menyimpan Data Yang Belum Disortir.
Sebuah Algoritma Mengambil Satu Data Dalam Sekali Waktu Dari Bagian Array Yang Belum Disortir Dan Menaruhnya Ke Tempat Yang Tepat Di Bagian Array Yang Telah Tersortir, Sampai Sebuah Array Sudah Disortir.
### Bagaimana Itu Bekerja:
1. Mengambil Data Pertama Dari Bagian Array Yang Belum Disortir.
2. Memindahkan Sebuah Data Ke Tempat Tepat Di Bagian Array Yang Tersortir
3. Berjalan Melalui Sebuah Bagian Array Yang Belum Tersortir Lagi Sebanyak Data Yang Ada.
  ###Panduan Langkah Manual
Sebelum Kita Mengimplementasikan Sebuah Algoritma Insertion Sort Di Program Python, Mari Secara Manual menjalankannya Melalui Array Pendek, Untuk Mendapatkan Idenya.
Langkah 1: Kita Memulai Dengan Bagian Array Yang Belum Tersortir.
[7, 12, 9, 11, 3]
Langkah 2: Kita Dapat Memaksudkan Data Pertama Sebagai Bagian Awal Yang Telah Diurutkan. Jika Itu Cuma Satu Data, Itu Harusnya Sudah Disortir, Kan?
[7, 12, 9, 11, 3]
Langkah 3: Data Selanjutnya (12) Sekarang Harus Dipindah Ke Posisi Tepat Di Bagian Array Yang Sudah Disortir. Tetapi 12 Itu Lebih Besar Dari 7, Jadi Sebenarnya Sudah Di Posisi Yang Benar.
[ 7, 12, 9, 11, 3]
Langkah 4: Pertimbangkan Nilai Selanjutnya(9)
Langkah 5: Data 9 Sekarang Harus Dipindah Ke Posisi Tepat Di Dalam Bagian Array Tersortir, Jadi Kita Pindah 9 Di Antara 7 Dan 1 12.
[ 7, 9, 12, 11, 3]
Langkah 6:Sebuah Data Selanjutnya Adalah 11
[ 7, 9, 12, > 11, 3]
Langkah 7: Kita Pindahkan Di Antara 9 Dan 12 Di bagian Array Tersortir.
[ 7, 9, 12, 11, 3]
Langkah 8: Data Terakhir Untuk Dimasukkan Ke Posisi Tepat Adalah 3
[ 7, 9, 11, 12, 3]
Langkah 9: Kita Masukkan 3 Di Depan Dari Seluruh Data Yang Ada Karena Merupakan Yang Terkecil.
[ 3,7, 9, 11, 12]
Akhirnya Sebuah Array Tersortir.
      Implementasi Insertion Sort Di Python
Untuk Mengimplementasikan Sebuah Algoritma  Insertion Sort Di Sebuah Program Python Kita Butuh:
1. Sebuah Array Dengan Data Untuk Disortir.
2. Sebuah Outer Loop Yang Memilih Sebuah Data Untuk Disortir. Untuk Sebuah Array Dengan Nilai n, Outer Loop Melewatkan  Data Pertama Dan Harus Menjalankan n-1 Kali.
3. Sebuah Inner Loop Yang Berjalan Melalui Bagian Array Tersortir, Untuk Menemukan Dimana Sebuah Data Akan Dimasukkan. Jika Sebuah Data Yang Akan Disortir Ada Di Indeks i, Bagian Array Tersortir Mulai Di Indeks 0 Dan Berakhir Di Indeks i-1.
Hasil Kodenya Terlihat Seperti Ini.
Contoh
```python
  mylist = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist.pop(i)
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      insert_index = j
  mylist.insert(insert_index, current_value)
```
print(mylist)
   Pembaruan Insertion Sort
Insertion Sort Dapat Dikembangkan Sedikit.
Cara Kode Diatas Yang Pertama Menghapus Sebuah Data Dan Lalu Memasukkannya Di Tempat lain Itu Intuitif. Begitulah Bagaimana Kamu Melakukan Insertion Sort  Secara Fisik Dengan Segenggam Kartu Sebagai Contoh. Jika Kartu Dengan Data Kecil Disortir Ke Kiri, Kamu Mengambil Sebuah Kartu Baru Yang Belum Tersortir, Dan Memasukkannya Di Tempat Tepat Diantara Kartu Lain Yang Telah Tersortir.
Sebuah Masalah Dengan Cara Pemprograman Ini Adalah Saat Menghapus Sebuah Data Dari Sebuah Array, Seluruh Elemen Diatasnya Harus Dipindah Satu Indeks Menurun. 
Dan Saat Memasukkan Data Yang Dihapus Ke Array Lagi, Disana Juga Banyak  Operasi Perpindahan Yang Harus Diselesaikan: Seluruh Elemen Yang Mengikuti Harus Satu Posisi Naik Agar Memberi Tempat Untuk Nilai Yang Dimasukkan. Operasi Perpindahan Ini Dapat Memakan Banyak Waktu, Terutama Untuk Array Dengan Banyak Elemen.
    Pergeseran memori tersembunyi: Jika Kamu menggunakan bahasa pemrograman tingkat tinggi seperti Python atau JavaScript, Kamu tidak akan melihat operasi pergeseran ini terjadi di dalam kode, namun operasi tersebut tetap berlangsung di latar belakang. Operasi pergeseran semacam itu memerlukan waktu tambahan bagi komputer untuk menyelesaikannya, yang bisa menjadi suatu masalah.
    Solusi Peningkatan 
Kita Dapat Menghindari Kebanyakan Operasi Perpindahan ini Dengan Hanya Memindahkan Sebuah Nilai Yang Penting: 
Di Gambar Sumber Terkait, Pertama Data 7 Di Salin Dahulu, Lalu Data 11 Dan 12 Dipindah Satu Tempat Keatas Di Sebuah Array, Dan Terakhir Data 7 Ditaruh Di Tempat Data 11 Berada Sebelumnya.
Sebuah Nomor Dari Operasi Perpindahan Itu Berkurang Dari 12 Ke 2 Di Kasus Ini.
Perkembangan Ini Diimplementasikan Di Contoh Di Bawah:
```python
  mylist = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
     if mylist[j] > current_value:
       mylist[j+1] = mylist[j]
       insert_index = j
     else:
       break
  mylist[insert_index] = current_value

print(mylist)
```
  Yang Juga Selesai Di Kode Diatas Adalah Menyelesaikan Inner Loop. Itu Karena Perbandingan Data Sudah Tidak Diperlukan Saat Kita Sudah Menemukan Sebuah Tempat Tepat Untuk Data Saat ini.
  Kompleksitas Waktu Insertion Sort
Insertion Sort Menyusun Sebuah Array Dari Data-Data n.
Rata Rata, Setiap Data Harus Bisa Dibandingkan Ke Sekitar n/2 Data Lain Untuk Menemukan Sebuah Tempat Tepat Untuk Memasukkannya.
INsertion Sort Harus Menjalankan Sebuah Loop Untuk Memasukkan Sebuah Data Di Tempat Tepatnya Sekitarnya n Kali.
Kita mendapatkan Kompleksitas Waktu Untuk Insertion Sort: O(n/2xn)=O(n2).
     Kompleksitas Waktu untuk Insertion Sort Dapat Ditampilkan Seperti Waktu Yang Terus bertambah Seiring Bertambah Juga Data
Untuk Insertion Sort, Ada Perbedaan Besar Diantara Skenario Terbaik, Rata-rata, Terburuk.

## Attribute
Komponen | Keterangan |
|:--- |:--- |
| mylist | menyimpan daftar angka acak yang akan diurutkan|
| n = len(mylist)| menghitung total elemen (dalam hal ini 8) untuk menentukan batas perulangan|
|mylist[insert_index] = current_value | Penyisipan Akhir |
## Example
###  code snipet 1

```python
mylist = [64, 34, 25, 12, 22, 11, 90, 5]
for i in range(1, len(mylist)):
    insert_index = i
    current_value = mylist[i]
    for j in range(i - 1, -1, -1):
        if mylist[j] < current_value:  # Diubah menjadi lebih kecil (<)
            mylist[j + 1] = mylist[j]
            insert_index = j
        else:
            break
    mylist[insert_index] = current_value

print(mylist)  # Output: [90, 64, 34, 25, 22, 12, 11, 5]
```
###  code snipet 2

```python
nama = ["Andi", "Ara", "Budi", "Citra", "Deni"]
for i in range(1, len(nama)):
    insert_index = i
    current_value = nama[i]
    for j in range(i - 1, -1, -1):
        if nama[j] > current_value:
            nama[j + 1] = nama[j]
            insert_index = j
        else:
            break
    nama[insert_index] = current_value

print(nama)  # Output: ['Andi', 'Budi', 'Citra', 'Deni', 'Ara']

```
###  code snipet 3
```python
def insertion_sort(data):
    for i in range(1, len(data)):
        insert_index = i
        current_value = data[i]
        for j in range(i - 1, -1, -1):
            if data[j] > current_value:
                data[j + 1] = data[j]
                insert_index = j
            else:
                break
        data[insert_index] = current_value
    return data

print(insertion_sort([10, 3, 7, 1]))  # Output: [1, 3, 7, 10]

```
###  code snipet 4

```Python
mylist = [64, 34, 25, 12, 22]
for i in range(1, len(mylist)):
    current_value = mylist[i]
    j = i - 1
    while j >= 0 and mylist[j] > current_value:
        mylist[j + 1] = mylist[j]
        j -= 1
    mylist[j + 1] = current_value

print(mylist)  # Output: [12, 22, 25, 34, 64]

```
###  code snipet 5
```Python
mylist = [25, 12, 22, 11]
for i in range(1, len(mylist)):
    insert_index = i
    current_value = mylist[i]
    for j in range(i - 1, -1, -1):
        if mylist[j] > current_value:
            mylist[j + 1] = mylist[j]
            insert_index = j
        else:
            break
    mylist[insert_index] = current_value
    print(f"Langkah {i}: {mylist}")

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
- W3Schools. (n.d.). Python - Insertion Sort. https://www.w3schools.com/python/python_dsa_insertionsort.asp(Diakses pada 29 Desember 2026).
