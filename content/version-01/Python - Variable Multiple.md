---
date: 2026-12-24T09:00:00+07:00
title: "Python Multiple Variables value"
group: ""
sorts: 1
terms: "programing"
owner: Rafiq Febrian
description: "Berisikan tentang penjelasan variables sekaligus di python"
---

## General
`Variables berguna untuk menampung isi data, mudahnya itu seperti gelas yang menampung isinya, biasanya menggunakan x y z dan mengisinya harus menggunakan tanda kutip 1 ataupun 2.`

## Attribute
`Ini sangat mudah untuk dimengerti karena simple, hanya dengan menggunakan variable dan diisi dengan '', "" atau [].`

## Example

###  code snipet 1
    x, y = "kita", "Bisa"   # Catatan: Jika ingin print harus sesuai urutan, agar tidak memunculkan error
    print(x)
    print(y) # Jika di jalankan kodenya akan menampilkan hasil yaitu Kita Bisa
###  code snipet 2
    x = y = z = 'Jeruk'
    print(x)
    print(y)
    prinz(z)  # Output yang akan muncul adalah Jeruk Jeruk Jeruk, karena ketiga variable tersebut isinya sama
###  code snipet 3
     x, y = 4, 5   # Catatan: Jika ingin print harus sesuai urutan, agar tidak memunculkan error
    print(x)
    print(y) # Jika di jalankan kodenya akan menampilkan hasil yaitu 4 5

###  code snipet 4
    Nama ["ali", "Jaki", "Aziz"]
    x, y, z = Nama
    print(x)
    print(y)
    print(z) # Tambahan: kita bisa dengan metode unpack, yaitu dengan mengeluarkan nama nama yang ada di dalam kurung menjadi variable yang bisa kita tampilkan dengan alur seperti itu, dan outputnya akan tampil 3 nama tersebut
###  code snipet 5
     Nama ["ali", "Jaki", "Aziz"]
    x, y, z = Nama
    print(x)
    print(y) # Outputnya yang hanya keluar adalah ali Jaki, karena kita hanya print x dan z saja

## Security and Privacy

Tidak mengandung informasi keamanan dan privasi

## Technical Summary
TIdak menganddung technical summary


## Spesifications

Tidak ada

## Compability

Tidak ada

## Reference

`W3Schools. (n.d.). Python variables - assign multiple values. W3Schools. https://www.w3schools.com/python/python_variables_multiple.asp`



