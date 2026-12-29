---
date: 2026-12-27T22:31:00+07:00
title: "python pass statement"
group: "python"
sorts: 71
terms: "programing"
owner: harsya firmansyah
description: "details on the python `pass` statement"
---

## General
Pernyataan *pass* adalah operasi null - tidak ada yang terjadi saat dieksekusi. Pernyataan ini berfungsi sebagai tempat penampung. Pernyataan if tidak boleh kosong, tetapi jika karena suatu alasan memiliki if pernyataan tanpa isi, masukkan isi pernyataan pass untuk menghindari kesalahan.

Selama pengembangan, Anda mungkin ingin membuat sketsa struktur program sebelum mengimplementasikan detailnya. Pernyataan *pass*
memungkinkan untuk melakukan hal tersebut tanpa kesalahan sintaks. Komentar diabaikan oleh Python, tetapi *pass* adalah pernyataan sebenarnya yang dieksekusi (meskipun tidak melakukan apa pun). Anda membutuhkan *pass* di tempat Python mengharapkan pernyataan, bukan hanya komentar. Anda dapat menggunakan *pass* di cabang mana pun dari pernyataan *if-elif-else*. Meskipun di sini kita fokus pada penggunaan pernyataan if, *pass* juga umum digunakan dengan perulangan, fungsi, dan kelas.

## Attribute
Pernyataan "pass" berguna dalam beberapa situasi:
- Saat Anda membuat struktur kode tetapi belum mengimplementasikan logikanya.
- Ketika sebuah pernyataan diperlukan secara sintaksis tetapi tidak ada tindakan yang dibutuhkan.
- Sebagai tempat penampung untuk kode di masa mendatang selama pengembangan.
- Dalam fungsi atau kelas kosong yang rencananya akan Anda implementasikan nanti.

## Example

Conain of example of code

###  code snipet 1
```
a = 33
b = 200

if b > a:
  pass
```
Membiarkan blok if kosong tanpa aksi apa pun menggunakan pass meski kondisi b > a bernilai True.

###  code snipet 2 - Tempat penampung untuk implementasi di masa mendatang
```
age = 20

if age < 18:
  pass # TODO: Add underage logic later
else:
  print("Access granted")
```
Mengabaikan kasus di bawah umur untuk sementara dengan pass, lalu mencetak "Access granted" pada cabang else.

###  code snipet 3 - kesalahan Pernyataan (blok kode kosong)
```
score = 85

if score > 90:
  pass # This is excellent
print("Score processed")
```
Melewati aksi khusus untuk nilai di atas 90 dengan pass, lalu tetap mencetak "Score processed" karena baris tersebut berada di luar blok if.

###  code snipet 4 - Menggunakan pass di cabang yang berbeda
```
value = 50

if value < 0:
  print("Negative value")
elif value == 0:
  pass # Zero case - no action needed
else:
  print("Positive value")
```
Menangani nilai negatif dan positif secara eksplisit, sementara kasus 0 dibiarkan tanpa tindakan melalui pass.

###  code snipet 5 - Menggunakan pass dengan fungsi
```
def calculate_discount(price):
  pass # TODO: Implement discount logic

# Function exists but doesn't do anything yet
```
Mendefinisikan kerangka fungsi calculate_discount sebagai placeholder menggunakan pass sebelum logika perhitungannya diimplementasikan.

## Security and Privacy
Tidak berdampak langsung

## Technical Summary
-

## Spesifications
Tidak ada spesifikasi khusus

## Compability
| Alat Bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| PyCharm | Ya |
| Swagger | Ya |

## Reference
- W3schools. (n.d.) [Python Pass Statement]. https://www.w3schools.com/python/python_if_pass.asp



