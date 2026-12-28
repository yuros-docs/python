---
date: 2026-12-27
title: "Python Else"
group: "Python If...Else "
sorts: 3
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python If...Else -- Else Translation"
---

## General
Pernyataan else bisa dieksekusi apabila kondisi if (dan kondisi elif lainnya) bernilai False. Else juga bisa digunakan tanpa Elif. 
- **bagaimana Else bekerja?** Perintah else digunakan untuk menjalankan tindakan alternatif ketika kondisi pada pernyataan sebelumnya tidak terpenuhi. Dengan kata lain, else menangani kondisi yang tidak sesuai dengan ketentuan pada if dan elif. Else arus berada diakhir, apabila menggunakan Elif setelah else, itu tidak bisa. 
- **Else sebagai cadangan**: Pernyataan else digunakan sebagai pilihan alternatif yang dijalankan ketika seluruh kondisi sebelumnya tidak terpenuhi. Perintah ini berguna untuk menangani kesalahan, memeriksa validitas data, serta memberikan nilai pengganti secara otomatis.

## Attribute
**a. Kata Kunci else**

Kata kunci else digunakan untuk menjalankan blok kode ketika kondisi if dan seluruh kondisi elif sebelumnya tidak terpenuhi.

**b. Else Without Elif**

*Pernyataan else dapat digunakan tanpa elif.*

Dalam bentuk ini, program memiliki dua pilihan:
```
Jika kondisi if bernilai True, blok kode if dijalankan.
Jika kondisi if bernilai False, blok kode else dijalankan.
```
**c. Cara Kerja else**

Pernyataan else berfungsi sebagai tindakan default ketika tidak ada kondisi sebelumnya yang bernilai True.

Pernyataan *else harus ditempatkan pada bagian terakhir dalam rangkaian percabangan*. Pernyataan elif tidak dapat ditambahkan setelah else.

**d. Complete If-Elif-Else Chain**

Pernyataan if, elif, dan else dapat digabungkan untuk membentuk struktur percabangan yang lengkap.

if digunakan untuk memeriksa kondisi pertama.
elif digunakan untuk memeriksa kondisi tambahan.
else digunakan ketika seluruh kondisi sebelumnya tidak terpenuhi.

**e. Else as Fallback**

Pernyataan else dapat digunakan sebagai tindakan cadangan ketika tidak ada kondisi sebelumnya yang terpenuhi.

Penggunaan ini berguna untuk menangani kesalahan, memvalidasi input, dan memberikan nilai default.

## Example
###  code snipet 1
```python
m = 670
n = 67

if n > m:
    print("n is greater than m")
elif m == n:
    print("m and n are same")
else 
    print("m is greater than n")
```
###  code snipet 2
```python
m = 670
n = 67 

if n > m: 
    print("n is greater than m")
else:
    print("n is not greater than m")
```
###  code snipet 3
```python
lampu = "kuning"

if lampu == "merah":
    print("Berhenti")
elif lampu == "kuning":
    print("Hati-hati")
elif lampu == "hijau":
    print("Jalan")
else:
    print("Warna lampu tidak dikenal")
```
###  code snipet 4
```python
kursi = 0

if kursi > 0:
    print("Kursi masih tersedia")
else:
    print("Kursi sudah penuh")
```
###  code snipet 5
```python
level = 3

if level == 1:
    print("Tidak terlalu pedas")
elif level == 2:
    print("Pedas sedang")
elif level == 3:
    print("Sangat pedas")
else:
    print("Level tidak tersedia")
```

## Security and Privacy
None
## Technical Summary
None
## Spesifications
None
## Compability
None

## Reference
- W3Schools. (n.d.). Python else statement. https://www.w3schools.com/python/python_if_else.asp (Diakses pada 27 Desember 2026).