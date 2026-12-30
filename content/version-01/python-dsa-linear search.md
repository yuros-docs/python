---
date: 2026-12-28T22:20:00+07:00
title: "python dsa - linear search"
group: "python dsa"
sorts: 245
terms: "programing"
owner: muhammad fathir fauzan
description: "documentation about python dsa - linear search on w3schools website."
---

## General
Linear Search atau pencarian linear (pencarian berurutan) adalah algoritma pencarian paling sederhana. Algoritma ini memeriksa setiap elemen satu per satu.

Cara kerja Linear Search:
1. Memeriksa nilai dalam array secara berurutan dari awal.
2. Membandingkan setiap nilai dengan nilai yanh ingin dicari.
3. Kalo nilai ditemukan, mengembalikan indeks dari nilai tersebut.
4. Kalo seluruh array sudah diperiksa tetapi nilai tidak ditemukan, mengembalikan -1

Jika array sudah terurut, lebih disarankan memakai Binary Search karena proses pencariannya jauh lebih cepat.

Dalam Python, cara tercepat untuk memeriksa apakah suatu nilai terdapat dalam list adalah menggunakan operator *in.* Namun, jika ingin mengetahui indeks suatu nilai, kita perlu menggunakan algoritma Linear Search.

## Attribute
Karakteristik Linear Search:
1. Memeriksa elemen satu per satu dari awal sampai akhir.
2. Tidak memerlukan data yang sudah terurut.
3. Mengembalikan indeks jika nilai ditemukan.
4. Mengembalikan -1 jika nilai tidak ditemukan.
5. Proses pencarian berhenti ketika nilai yang dicari sudah ditemukan.

## Example

###  code snipet 1 - mencari angka dalam list
```
numbers = [10, 20, 30, 40, 50]
target = 30

for i in range(len(numbers)):
    if numbers[i] == target:
        print("Angka ditemukan pada indeks:", i)
        break
```
**Output:** 
```
Angka ditemukan pada indeks: 2
```
**Penjelasan:** Program mencari angka 30 dalam list dan menampilkan indeks tempat angka tersebut ditemukan.

###  code snipet 2 - mencari nama dalam daftar
```
names = ["Andi", "Budi", "Citra", "Dina"]
target = "Citra"

for i in range(len(names)):
    if names[i] == target:
        print("Nama ditemukan pada indeks:", i)
        break
```
**Output:**
```
Nama ditemukan pada indeks: 2
```
**Penjelasan:** Program memeriksa daftar nama satu per satu sampai menemukan nama Citra.

###  code snipet 3 - mencari kode barang
```
items = ["BR001", "BR002", "BR003", "BR004"]
target = "BR003"

for i in range(len(items)):
    if items[i] == target:
        print("Barang ditemukan:", items[i])
        print("Posisi indeks:", i)
        break
```
**Output:**
```
Barang ditemukan: BR003
Posisi indeks: 2
```
**Penjelasan:** Program mencari kode barang twrtentu dalam daftar inventaris dan menampilkan posisi barang tersebut.

###  code snipet 4 - mencari nilai siswa
```
grades = [75, 80, 90, 85, 70]
target = 70

for i in range(len(grades)):
    if grades[i] == target:
        print("Nilai ditemukan:", grades[i])
        print("Indeks:", i)
        break
```
**Output:**
```
Nilai ditemukan: 70
Indeks: 4
```
**Penjelasan:** Program mencari nilai 70 dalam kumpulan nilai siswa dan menampilkan posisi indeksnya.

###  code snipet 5 - mencari semua posisi angka
```
numbers = [5, 2, 8, 5, 9, 5, 3]
target = 5

positions = []

for i in range(len(numbers)):
    if numbers[i] == target:
        positions.append(i)

print("Angka ditemukan pada indeks:", positions)
```
**Output:**
```
Angka ditemukan pada indeks: [0, 3, 5]
```
**Penjelasan:** Program memeriksa seluruh elemen dan menyimpan semua indeks yang memiliki nilai 5.

## Security and Privacy
Tidak ada. Karena di materi ini tidak membahas keamanan dan privasi secara khusus dan algoritma ini hanya berfungsi untuk mencari nilai dalam kumpulan data.

## Technical Summary
Linear Search meruapkan algoritma pencarian sederhana yang memeriksa setiap elemen secara berurutan sampai nilai yanh dicari ditemukan atau seluruh elemen berhasil diperiksa.

Kompleksitas waktu Linear Search adalab O(n). Jika nilai ditemukan pada elemen pertama, hanya diperlukan satu perbandingan. Namun, jika nilai tidak ditemukam, seluruh elemen harus diperiksa.

## Spesifications

Untuk menerapkan Linear Search diperlukan:

1. Array atau list yang berisi data untuk dicari.
2. Nilai target yang ingin ditemukan.
3. Perulangan untuk memeriksa elemen dari awal hingga akhir.
4. Pernyataan if untuk membandingkan nilai saat ini dengan nilai target.
5. Pengembalian indeks jika nilai ditemukan atau -1 jika tidak ditemukan.

## Compability

| Teknologi / Komponen | Hubungan dengan Linear Search | Keterangan |
|---|---|---|
| Python | Bahasa pemrograman | Digunakan untuk menerapkan algoritma Linear Search. |
| Python List | Struktur data | Dapat menyimpan kumpulan elemen yang diperiksa secara berurutan. |
| Array | Struktur data | Menjadi kumpulan data yang elemennya diperiksa satu per satu. |
| Binary Search | Algoritma pencarian | Dapat menjadi alternatif ketika data sudah terurut karena proses pencariannya lebih cepat. |

## Reference

- W3Schools. (n.d.). *Linear search with Python.* https://www.w3schools.com/python/python_dsa_linearsearch.asp
   
