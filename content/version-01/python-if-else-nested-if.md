---
date: 2026-12-27T22:30:00+07:00
title: "python nested if"
group: "python"
sorts: 70
terms: "programing"
owner: harsya firmansyah
description: "details on python nested if"
---

## General
Sebuah blok kode dapat memiliki pernyataan if di dalam pernyataan if. Ini disebut pernyataan if bersarang. Setiap tingkat penestingan menciptakan tingkat pengambilan keputusan yang lebih dalam. Kode tersebut mengevaluasi kondisi dari yang terluar ke dalam. Blok kode dapat dibuat dalam struktur bertingkat sedalam yang dibutuhkan, tetapi perlu diingat bahwa terlalu banyak tingkatan dapat membuat kode lebih sulit dibaca. Terkadang, pernyataan if bersarang dapat disederhanakan menggunakan operator logika seperti and. Pilihannya tergantung pada logika tertentu.

## Attribute
Catatan: Nesting yang terlalu dalam (misalnya 3 tingkat atau lebih) menyulitkan pembacaan, sehingga sering dianjurkan disederhanakan lewat guard/flattening atau pemecahan ke fungsi.

## Example

###  code snipet 1
```
x = 41

if x > 10:
  print("Above ten,")
  if x > 20:
    print("and also above 20!")
  else:
    print("but not above 20.")
```
Dalam contoh ini, pernyataan if bagian dalam hanya akan dijalankan jika kondisi luar ( x > 10 ) benar.

###  code snipet 2 - Memeriksa beberapa kondisi dengan penestingan
```
age = 25
has_license = True

if age >= 18:
  if has_license:
    print("You can drive")
  else:
    print("You need a license")
else:
  print("You are too young to drive")
```
Mengecek syarat mengemudi secara bertingkat—usia minimal 18 terlebih dahulu, baru kepemilikan SIM (has_license).

###  code snipet 3 - Tiga tingkatan penestingan
```
score = 85
attendance = 90
submitted = True

if score >= 60:
  if attendance >= 80:
    if submitted:
      print("Pass with good standing")
    else:
      print("Pass but missing assignment")
  else:
    print("Pass but low attendance")
else:
  print("Fail")
```
Menentukan status kelulusan berjenjang berdasarkan nilai, kehadiran, dan pengumpulan tugas secara berurutan.

###  code snipet 4
```
temperature = 25
is_sunny = True

if temperature > 20:
  if is_sunny:
    print("Perfect beach weather!")
```
Menampilkan pesan cuaca pantai hanya jika suhu di atas 20 dan kondisi sedang cerah (is_sunny).

###  code snipet 5 - Validasi login dengan pemeriksaan bertingkat
```
username = "Emil"
password = "python123"
is_active = True

if username:
  if password:
    if is_active:
      print("Login successful")
    else:
      print("Account is not active")
  else:
    print("Password required")
else:
  print("Username required")
```
Memvalidasi proses login secara bertahap dengan mengecek keterisian username, password, lalu status aktif akun (is_active).

## Security and Privacy
Tidak ada dampak langsung

## Technical Summary
-

## Spesifications
Tidak ada spesifikasi khusus

## Compability
| Alat Bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| PyCharm | Ya |
| OpenAPI | Ya |

## Reference
- W3schools. (n.d.) [Python Nested If]. https://www.w3schools.com/python/python_if_nested_if.asp

