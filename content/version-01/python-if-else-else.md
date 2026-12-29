---
date: 2026-12-27T22:20:00+07:00
title: "python else statement"
group: "python"
sorts: 67
terms: "programing"
owner: harsya firmansyah
description: "details on the python “else” statement"
---

## General
Kata kunci else menangkap apa pun yang tidak tercakup oleh kondisi sebelumnya. Pernyataan else dieksekusi ketika kondisi if 
(dan kondisi elif lainnya) bernilai False. Selain itu juga dapat memiliki else tanpa tanda titik dua elif(:). Pernyataan *else* menyediakan tindakan default ketika tidak ada kondisi sebelumnya yang benar. Anggap saja sebagai "penangkap semua" untuk skenario 
apa pun yang tidak tercakup oleh pernyataan *if* dan *elif*.

Blok kode dapat berisi gabungan if, elif, dan else untuk menciptakan struktur pengambilan keputusan yang komprehensif. Pernyataan *else* 
berfungsi sebagai cadangan yang akan dieksekusi ketika tidak ada satu pun kondisi sebelumnya yang benar. Hal ini membuatnya berguna 
untuk penanganan kesalahan, validasi, dan penyediaan nilai default.

## Attribute
Catatan: Pernyataan else harus berada di akhir. Anda tidak dapat menggunakan elif setelah else.

## Example

Conain of example of code

###  code snipet 1 - Pernyataan else
```
a = 200
b = 33
if b > a:
  print("b is greater than a")
elif a == b:
  print("a and b are equal")
else:
  print("a is greater than b")
```
Dalam contoh ini, a lebih besar dari b , jadi kondisi pertama tidak benar, begitu pula kondisi elif tidak benar, jadi kita beralih ke kondisi else dan mencetak ke layar bahwa "a lebih besar dari b".

###  code snipet 2 - Memeriksa kesesuaian kondisi
```
a = 200
b = 33
if b > a:
  print("b is greater than a")
else:
  print("b is not greater than a")
```
Ini menciptakan pilihan dua arah yang sederhana: jika kondisinya benar, jalankan satu blok; jika tidak, jalankan blok else.

###  code snipet 3 - Memeriksa bilangan genap atau ganjil
```
number = 7

if number % 2 == 0:
  print("The number is even")
else:
  print("The number is odd")
```
Pernyataan else memungkinkan opsi lain yang tidak tercakup oleh pernyataan `if` dan `elif`

###  code snipet 4 - Pengklasifikasi suhu
```
temperature = 22

if temperature > 30:
  print("It's hot outside!")
elif temperature > 20:
  print("It's warm outside")
elif temperature > 10:
  print("It's cool outside")
else:
  print("It's cold outside!")
```
Beberapa kondisi pada contoh blok kode tersebut memungkinkan struktur pengambilan keputusan yang komprehensif.

###  code snipet 5
```
username = "Emil"

if len(username) > 0:
  print(f"Welcome, {username}!")
else:
  print("Error: Username cannot be empty")
```
Pernyataan else tersebut sebagai opsi terakhir karena tidak ada kondisi sebelumnya yang benar.

## Security and Privacy
Tidak ada dampak langsung.

## Technical Summary
-

## Spesifications
Tidak ada spesifikasi khusus.

## Compability
| Alat Bantu | Bisa menjalankan Python |
|---|---|
| VS Code | Ya |
| Sphinx | Ya |
| OpenAPI | Ya |

## Reference
- W3schools. (n.d.) [Python Else Statement]. https://www.w3schools.com/python/python_if_else.asp
