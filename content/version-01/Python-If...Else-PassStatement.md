---
date: 2026-12-27
title: "Python Pass Statement"
group: "Python If...Else "
sorts: 7
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Mentranslasi Python If...Else -- Pass Statement"
---

## General
*Pernyataan if tidak boleh dibiarkan kosong*. Namun, jika dalam kondisi tertentu tidak ada perintah yang ingin dijalankan di dalamnya, **gunakan pernyataan pass agar program tidak menghasilkan kesalahan.**

Pernyataan pass merupakan perintah kosong yang tidak menjalankan tindakan apa pun saat dieksekusi. Perintah ini digunakan sebagai pengisi sementara dalam kode.

## Attribute
**a. Penggunaan pass**

Pernyataan pass dapat digunakan dalam beberapa keadaan, yaitu:

- Ketika struktur kode sudah dibuat, tetapi logikanya belum ditambahkan.
- Ketika suatu blok kode harus memiliki pernyataan, tetapi tidak memerlukan tindakan.
- Sebagai pengisi sementara untuk kode yang akan dibuat kemudian.
- Dalam fungsi atau kelas kosong yang akan dilengkapi nantinya.

**b. Pass in Development**

Saat mengembangkan program, pass memungkinkan pembuatan struktur kode terlebih dahulu sebelum seluruh perintah ditambahkan.

Dengan menggunakan pass, struktur program yang belum selesai tetap dapat ditulis tanpa menyebabkan kesalahan sintaks.

**c. Pass vs Comments**

Komentar akan diabaikan oleh Python, sedangkan pass merupakan pernyataan yang dijalankan tetapi tidak melakukan tindakan apa pun.

Jika suatu blok kode hanya berisi komentar tanpa pernyataan, program dapat mengalami kesalahan. Penggunaan pass dapat mencegah kesalahan tersebut.

**d. Pass with Multiple Conditions**

Pernyataan pass dapat digunakan pada setiap bagian dalam rangkaian percabangan if, elif, dan else.

Penggunaannya memungkinkan suatu kondisi tidak menjalankan tindakan apa pun tanpa menyebabkan kesalahan sintaks.

**e. Pass in Other Contexts**

Selain digunakan dalam pernyataan if, pass juga dapat digunakan pada perulangan, fungsi, dan kelas.

Dalam konteks tersebut, pass berfungsi sebagai pengisi sementara ketika blok kode belum memiliki perintah yang akan dijalankan.

## Example
###  code snipet 1
```python
angka = 10

if angka > 5:
    pass
```
Program memeriksa apakah angka lebih besar dari 5. Karena kondisi benar, pernyataan pass dijalankan tanpa melakukan tindakan apa pun.
###  code snipet 2
```python
umur = 16

if umur >= 18:
    pass
else:
    print("Belum dewasa")
```
Program memeriksa apakah umur minimal 18 tahun. Jika benar, pass tidak melakukan tindakan apa pun. Karena umur bernilai 16, program menjalankan bagian else dan menampilkan "Belum dewasa".
###  code snipet 3
```python
nilai = 70

if nilai >= 80:
    pass  # Tambahkan perintah nanti

print("Pemeriksaan selesai")
```
Program memeriksa apakah nilai minimal 80. Pernyataan pass digunakan agar blok if tidak kosong, sedangkan komentar hanya memberikan keterangan. Program kemudian menampilkan "Pemeriksaan selesai".
###  code snipet 4
```python
angka = 0

if angka > 0:
    print("Positif")
elif angka == 0:
    pass
else:
    print("Negatif")
```
Program memeriksa apakah angka positif, nol, atau negatif. Karena angka bernilai 0, program menjalankan pass pada bagian elif tanpa melakukan tindakan apa pun.
###  code snipet 5
```python
def hitung_total():
    pass
```
Pernyataan pass digunakan sebagai pengisi sementara dalam fungsi hitung_total. Fungsi tersebut sudah dibuat, tetapi belum memiliki perintah untuk menghitung total.

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
None

## Reference
- W3Schools. (n.d.). Python pass statement. https://www.w3schools.com/python/python_if_pass.asp (Diakses pada 27 Desember 2026).