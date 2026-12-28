---
date: 2026-12-24T09:00:00+07:00
title: "Python Output Variables"
group: ""
sorts: 1
terms: "programing"
owner: Rafiq Febrian
description: "Berisikan tentang penjelasan Output variables di python"
---

## General
`Variables berguna untuk menampung isi data, mudahnya itu seperti gelas yang menampung isinya, biasanya menggunakan x y z dan mengisinya harus menggunakan tanda kutip 1 ataupun 2.`

## Attribute
`Menjelaskan apa saja yang akan menjadi output / hasil jika kita menggunakan variable.`

## Example

###  code snipet 1
    x, y = "kita", "Bisa"   # Catatan: Jika ingin print harus sesuai urutan, agar tidak memunculkan error
    print(x)
    print(y) # Jika di jalankan kodenya akan menampilkan hasil yaitu Kita Bisa,
###  code snipet 2
    x = y = z = 'Jeruk'
    print(x)
    print(y)
    prinz(z)  # Output yang akan muncul adalah Jeruk Jeruk Jeruk, karena ketiga variable tersebut isinya sama
###  code snipet 3
    x = "Python"
    y = "itu"
    z = "seru"
    print(x, y, z) # Hasilnya akan muncul Python itu seru, # Berbeda jika kita menggunakan tanda +, karena akan memunculkan hasil Pytonituseru tanpa ada spasi

###  code snipet 4
    x = "Python"
    y = "itu"
    z = "seru"
print(x + y + z) # Akan menampilkan hasil Pythonituseru
###  code snipet 5
    x = 5
    y = 10
    print(x + y) # Akan menampilkan hasilnya yaitu 15, karena operator + berlaku untuk angka dan semua operator matematika bisa, tetapi jika operator + digunakan diantara angka dan huruf, akan menampilkan hasil error.

## Security and Privacy

Tidak mengandung informasi keamanan dan privasi

## Technical Summary
Harus paham tentang variable matematika, karena dasarnya dari sana


## Spesifications

Tidak ada

## Compability

Tidak ada

## Reference

`W3Schools. (n.d.). Python - output variables. W3Schools. https://www.w3schools.com/python/python_variables_output.asp`



