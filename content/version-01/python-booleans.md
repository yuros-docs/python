---
date : 2026-12-29T23:00:00+07:00
title: python-booleans
group: python-booleans
sorts: 1
terms: Documentation
owner: Eka Resha Agustine
description: Dokumentasi Python Booleans yang membahas nilai True dan False, operator perbandingan, fungsi bool(), serta penggunaan kondisi dalam Python melalui contoh dan latihan kode.
---

# General 
python-booleans
Tipe data Boolean mewakili salah satu dari dua nilai: True atau False.
Boolean Values (Nilai Boolean)
oolean dalam Python adalah tipe data yang digunakan untuk menentukan apakah suatu pernyataan atau kondisi bernilai benar (True) atau salah (False).
Python dapat memeriksa suatu ekspresi, misalnya dengan membandingkan dua nilai. Hasil perbandingan tersebut akan menghasilkan True jika benar dan False jika salah.
Evaluate Values and Variables (Mengevaluasi Nilai dan Variabel)
Fungsi ini bool()memungkinkan Anda untuk mengevaluasi nilai apa pun, dan memberikan hasil berupa nilai Trueatau False sebaliknya
Most Values are True (Sebagian besar nilai adalah benar.)
Python, hampir semua nilai akan menghasilkan True jika memiliki isi atau data, sedangkan nilai yang kosong atau angka 0 akan menghasilkan False. Hal ini berlaku untuk string, angka, list, tuple, set, dan dictionary.
Some Values are False (Beberapa Nilai Salah)
Sebenarnya, tidak banyak nilai yang dievaluasi menjadi False, kecuali nilai kosong, seperti (), [], {}, "", angka 0, dan nilai None. Dan tentu saja nilai tersebut Falsedievaluasi menjadi False.
Functions can Return a Boolean (Fungsi dapat Mengembalikan Nilai Boolean)
Membuat fungsi yang mengembalikan nilai Boolean
Python juga memiliki banyak fungsi bawaan yang mengembalikan nilai boolean, seperti isinstance() fungsi is_boolean_type, yang dapat digunakan untuk menentukan apakah suatu objek memiliki tipe data tertentu
Periksa apakah suatu objek merupakan bilangan bulat atau bukan

# Attribute
python-booleans
Boolean Values (True dan False)
Comparison Operators (>, <, ==)
Boolean Function (bool())
Truthy Values
Falsy Values
Conditional Statements (if dan else)

# Example
python-booleans
Contoh penggunaan Boolean dalam Python meliputi perbandingan dua nilai, penggunaan kondisi if dan else, serta fungsi bool() untuk mengetahui apakah suatu nilai menghasilkan True atau False.

**Code Snipet 1**

   print(15 > 10)
   print(15 == 10)
   print(15 < 10)
   hasil :
   True
   False
   False

**Code Snipet 2**

   a = 50
   b = 30

   if b > a:
   print("b lebih besar dari a")
   else:
   print("b tidak lebih besar dari a")

   hasil : b tidak lebih besar dari a


**Code Snipet 3**

   print(bool("Selamat datang"))
   print(bool(25))

   hasil :
   True
   True

**Code Snipet 4**

   print(bool(""))
   print(bool(0))

   Hasil:
   False
   False

**Code Snipet 5**

   x = "Selamat datang"
   y = 25

   print(bool(x))
   print(bool(y))

   Hasil:
   True
   True

**Code Snipet 6**

   print(bool("halo"))
   print(bool(50))
   print(bool(["apel", "mangga", "jeruk"]))

   Hasil:
   True
   True
   True

**Code Snipet 7**

   print(bool(False))
   print(bool(None))
   print(bool(0))
   print(bool(""))
   print(bool(()))
   print(bool([]))
   print(bool({}))

   Hasil:
   False
   False
   False
   False
   False
   False
   False

**Code Snipet 8**

  class kelasku():
    def __len__(self):
        return 5

   objekk = kelasku()
   print(bool(objekk))

   Hasil:
   True

**Code Snipet 9**

   def fungsiku():
      return True

   print(fungsiku())

   Hasil:
   True

**Code Snipet 10**

   x = 200
   print(isinstance(x, int))

   Hasil:
   True

## Security and Privacy
Contoh kode tidak menggunakan data pribadi atau informasi sensitif.

## Technical Summary
Boolean digunakan untuk menghasilkan nilai benar (True) atau salah (False).

## Spesifications
Menggunakan tipe data Boolean, operator perbandingan, fungsi bool(), dan kondisi if dan else

## Compability
## Compatibility

| Komponen | Keterangan |
|---|---|
| Bahasa Pemrograman | Python |
| Versi | Python 3.x |
| Tipe Data | Boolean |
| Fungsi | bool() |
| Operator | >, <, == |
| Kondisi | if dan else |
| Editor | IDLE, VS Code, PyCharm, dan editor Python lainnya |

## Reference
W3Schools. (n.d.). *Python booleans*. https://www.w3schools.com/python/python_booleans.asp
