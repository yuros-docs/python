---
date: 2026-12-29T09:00:00+07:00
title: "python-dsa-Counting Sort"
group: "DSA"
sorts: 250
terms: "Python Documentation"
owner: Tiara Nurul Ajri
description: "Python DSA -Counting Sort-Translation"
---

## General


    Sebuah Algoritma Counting Sort Menyusun/Mensortir Sebuah Array Dengan Menghitung Berapa Kali Setiap Data muncul.
Counting Sort Tidak Membandingkan Berbagai data Seperti Algoritma Sorting Sebelumnya Yang Telah Kita Lihat, Dan Hanya Bekerja Di Integer Non-Negatif.
Lebih Jauhnya, Counting Sort Itu Cepat Saat Jangkauan Data Memungkinkan (K) Itu Lebih Kecil Daripada Jumlah Data  (N).
Bagaimana Cara Bekerjanya: 
1. Membuat Sebuah Array Baru Untuk Menghitung Seberapa Banyak Data berbeda Di Dalamnya.
2. Berjalan Melalui Sebuah Array Yang Butuh Disortir.
3. Untuk Setiap Data, Dihitung Dengan Menambahkan Data Pada Indeks Yang Bersesuaian Di Dalam Array Penghitung.
4. Setelah Menghitung Semua Data, Array Penghitung Ditelusuri Untuk Menyusun Array Yang Telah terurut.
5. Untuk Setiap jumlah Dalam Penghitung, Buat Elemen Sebanyak Jumlah Tersebut Dengan Data Yang Sesuai Dengan Indeks Pada Array Penghitung.

     Syarat-Syarat Untuk Counting Sort
Inilah Alasan Kenapa Counting Sort Dibilang Hanya Berjalan Untuk Cakupan Terbatas Dari Data Integer Non-Negatif.
- Data Integer: Counting Sort Mengandalkan Kemunculan Perhitungan Dari Data Tertentu, Jadi Mereka Harus Berbentuk Integer. Dengan Integer, Setiap Data Cocok Dengan Indeks ( Untuk Data non negatif), Dan Terdapat Sejumlah Data Berbeda Yang Terbatas, Sehingga Banyaknya Kemungkinan Data Yang Berbeda (k) Itu Tidak Terlalu Besar Dibandingkan Dengan Jumlah Data n.
- Nilai Non Negatif: Counting Sort Itu Biasanya Diimplementasikan Dengan Membuat Sebuah Array Untuk Dihitung. Saat Sebuah Algoritma Berjalan Melalui Sebuah Data Untuk Disortir, Data x Itu Dihitung Dengan Meningkatkan Sebuah Array Data Yang Terhitung Di Indeks X. Jika Kita Mencoba Menyortir Data Negatif, Kita Dapat Mendapatkan Masalah Dalam Menyortir Data -3, Karena Indeks -3 Akan Ada Di Luar Array Yang Dihitung.
- Cakupan Data Terbatas: Jika Jumlah Kemungkinan Data Berbada Akan Diurutkan (k) Lebih Besar Daripada Julah Nilai Yang Akan Diurutkan (n), Maka Array Perhitungan Yang Diperlukan Untuk Proses Pengurutan Akan Lebih Besar Daripada Array Asli Yang Akan Diurutkan, Sehingga Algoritma Tersebut Menjadi Tidak Efektif.

     Cara Kerja Manual 
Langkah 1: Kita Mulai Dengan Sebuah Array Yang Belum Tersortir
myArray = [ 2, 3, 0, 2, 3, 2]
Langkah 2: Kita Buat Array Lain Untuk Menghitung Berapa Banyak Setiap Data Di Sana. Array Ini Punya 4 Elemn, untuk Menyimpan Data 0 Sampai 3.
myArray = [ 2, 3, 0, 2, 3, 2]
countArray = [ 0, 0, 0, 0]
Langkah 3: Sekarang Ayo Hitung, Elemen Pertama Adalah 2, Jadi Kita Harus Menambahkan Nilai Pada Elemen Array Penghitung Di Indeks 2.
myArray = [ 2, 3, 0, 2, 3, 2]
countArray = [ 0, 0, *1, 0]
Langkah 4: Setelah Meenghitung Data, Kita Dapat Menghapusnya Dan Menghitung Data Selanjutnya, Yaitu 3.
myArray = [ 3, 0, 2, 3, 2]
countArray = [ 0, 0, 1, 1]
Langkah 5: Data Selanjutnya Yang Dihitung Adalah 0, Jadi Kita menambahkan  Indeks 0 Di Array Penghitung.
myArray = [ 0, 2, 3, 2]
countArray = [ 1, 0, 1, 1]
Langkah 6: Kita Lanjutkan Seperti Ini Sampai Semua Data Terhitung.
myArray = [ ]
countArray = [ 1, 0, 3, 2]
Langkah 7; SekarangKita Buat Ulang Sebuah Elemen Dari Array Inisial, Dan Kita Akan melakukannya Agar Eelemen-Elemen Disuun Dari Terendah Ke Tertinggi.
Sebuah Elemen Pertama Di Array Penghitung Memberitahu Kita Bahwa Kita Punya Satu Elemen  Dengan Nilai 0. Jadi Kita Dorong 1 Elemen DenganNilai 0 Ke Array,Dan Kita Kurangkan Sebuah Elemen Di Indeks 0 Di Array Peenghitung Dengan 1.
myArray = [ 0]
countArray = [ 0, 0, 3, 2]
Langkah 8: Dari Array Penghitung Kita Dapat Melihat Bahwa Kita Tidak Perlu Membuat Berbagai Elemen Dengan Nilai 1.
myArray = [ 0]
countArray = [ 0, 0, 3, 2]
Langkah 9: Kita Dorong 3 Elemen Dengan Nilai 2 ke Ujung Array. Dan Sebagaimana Kita Membuat Elemen-Elemen Ini Kita Juga Mengurangkan Array Penhitung Di Indeks 2.
myArray = [ 0, 2, 2, 2]
countArray = [ 0, 0, 0, 2]
Langkah 10: Terakhir, Kita Harus Menambahkan 2 Elemen Dengan Nilai 3 Di Ujung Array.
myArray = [0, 2, 2, 2, 3, 3]
countArray = [ 0, 0, 0, 0]
Akhirnya Array Tersortir!
### Implementasi Counting Sort Di Python
Untuk Mengimplementasikan Sebuah Counting Sort Di Program Python Kita Butuh:
1. Sebuah Array Dengan Nilai Untuk Disortir
2. Sebuah metode 'Array Penghitung' Yang Menerima Sebuah Integer Array
3. Sebuah Array Di Dalam Metode Tersebut Untuk Menghitung Jumlah Kemunculan Data-Data.
4. Sebuah Perulangan Atau Loop Di Dalam Metode Yang Menghitung Dan Menghapus Data, Dengan Penambahan Elemen Array Penghitung.
5. Sebuah Perulangan Di Dalam Metode Yang Membuat Ulang Sebuah Array Deengan Menggunakan Array Penghitung, Menjadkan Elemen-Elemen Muncul Di Urutan Yang Tepat.
Satu Hal Lagi: Kita Perlu menemukan Dat terbesar Di array Agar Array Penghitung Dapat Dibuat Dengan Ukuran Benar. Contohnya Jika Data Terbesar Adalah 5, Array Penghitung Harus Memiliki Total 6 Elemen Untuk Dapat Menghitung Semua Kemungkinan Integer Non-Negatif, 0,1, 2, 3, 4, Dan 5.
Hasil Kodenya Terlihat Seperti Ini:
```python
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
    Kompleksitas Waktu Counting Sort
Seberapa Cepat Algoritma Counting Sort Berjalan Bergantung Pada Cakupan Kemungkinan Data k Dan Jumlah Data-Data n
Umumnya, Kompleksitas Waktu Untuk Counting Sort Adalah  O(n+k).
Di Skenario Terbaik, Cakupan Kemungkinan Data Berbeda k Itu Sangat Kecil Dibandingkan Dengan Jumlah Data n Dan Counting Sort Memiliki Kompleksitas  Waktu O(n).
Tetapi Di Skenario Terburuk, Sebuah Cakupan Kemungkinan Data-Data k Itu Sangat Besar Dibandingkan Dengan Jumlah Data-Data Dan Counting Sort Dapat memiliki Kompleksitas Waktu O(N^2) Atau Lebih Buruk.
Sebagaimana Kurva Yang Dapat Dilihat, Penting Untuk Mempertimbangkan Rentang Nilai Dibandingkan Dengan Jumlah Nilai Yang Akan Diurutkan Sebelum Memilih Counting Sort Sebagai Algoritma Anda. Selain Itu, Seperti Yang Telah Disebutkan Di Bagian Atas Halaman, Perlu Diingat Bahwa Counting Sort Hanya Dapat Digunakan Untuk Nilai Bilangan Bulat Non-Negatif.

Seperti Yang Telah Disampaikan Sebelumnya: Jika Nilai Angka-Angka Yang Akan Diurutkan Sangat Bervariasi (Nilai *K* Besar), Sementara Jumlah Angka Yang Akan Diurutkan Sedikit (Nilai *N* Kecil), Maka Algoritma Counting Sort Menjadi Tidak Efektif.

Jika Nilai *N* Dan *K* Disimpan Tetap, Maka Skenario "Acak" (*Random*), "Menurun" (*Descending*), Dan "Meningkat" (*Ascending*) Dalam Simulasi Di Atas Akan Menghasilkan Jumlah Operasi Yang Sama. Hal Ini Dikarenakan Proses Yang Terjadi Pada Ketiga Skenario Tersebut Sama: Sebuah Array Penghitung Disiapkan, Angka-Angka Dihitung Jumlah Kemunculannya, Dan Array Baru Yang Telah Terurut Pun Dibentuk.



## Attribute
Komponen | Keterangan |
|:--- |:--- |
|num = arr.pop(0) | mengambil elemen paling depan lalu menggeser seluruh sisa elemen di belakangnya ke kiri|
|for i in range(len(count))| loop yang mengecek setiap angka dari 0 sampai 6 |
## Example
###  code snippet 1
Counting Sort Dasar
```python
def counting_sort_stable(arr):
    max_val = max(arr)
    count = [0] * (max_val + 1)
    output = [0] * len(arr)

    for num in arr:
        count[num] += 1
  
    for i in range(1, len(count)):
        count[i] += count[i - 1]

    for num in reversed(arr):
        output[count[num] - 1] = num
        count[num] -= 1

    return output

print(counting_sort_stable([4, 2, 2, 6, 3, 1]))
# Output: [1, 2, 2, 3, 4, 6]

```
###  code snippet 2

```python
def counting_sort_string(teks):
    count = [0] * 256  # Menampung seluruh karakter ASCII
    for huruf in teks:
        count[ord(huruf)] += 1

    hasil = ""
    for i in range(256):
        hasil += chr(i) * count[i]
    return hasil

print(counting_sort_string("algoritma"))
# Output: aagilmort

```
###  code snippet 3
```python
def counting_sort_siswa(data_siswa, max_nilai=100):
    wadah = [[] for _ in range(max_nilai + 1)]
    
    for siswa in data_siswa:
        wadah[siswa["nilai"]].append(siswa)
        
    hasil = []
    for kelompok in wadah:
        hasil.extend(kelompok)
    return hasil

siswa = [
    {"nama": "Budi", "nilai": 85},
    {"nama": "Ani", "nilai": 95},
    {"nama": "Cici", "nilai": 85}
]
print(counting_sort_siswa(siswa))
# Output: [{'nama': 'Budi', 'nilai': 85}, {'nama': 'Cici', 'nilai': 85}, {'nama': 'Ani', 'nilai': 95}]

```
###  code snippet 4

```python
from collections import Counter

def counting_sort_counter(arr):
    if not arr:
        return []
    frekuensi = Counter(arr)
    hasil = []
    for num in range(min(arr), max(arr) + 1):
        hasil.extend([num] * frekuensi[num])
    return hasil

print(counting_sort_counter([4, 2, 2, 6, 3, 3, 1]))
# Output: [1, 2, 2, 3, 3, 4, 6]
```
###  code snippet 5
```python
def counting_sort_trace(arr):
    count = [0] * (max(arr) + 1)
    for num in arr:
        count[num] += 1
    print("Isi array count:", count)

    hasil = []
    for angka, jumlah in enumerate(count):
        if jumlah > 0:
            print(f"Angka {angka} muncul {jumlah}x -> dimasukkan")
            hasil.extend([angka] * jumlah)
    return hasil

print("Hasil akhir:", counting_sort_trace([3, 1, 3, 0, 2]))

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
- W3Schools. (n.d.). Python - Counting Sort. https://www.w3schools.com/python/python_dsa_countingsort.asp (Diakses pada 29 Desember 2026).
