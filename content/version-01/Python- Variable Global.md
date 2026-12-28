---
date: 2026-12-24T09:00:00+07:00
title: "Python Variables global"
group: ""
sorts: 1
terms: "programing"
owner: Rafiq Febrian
description: "Berisikan tentang penjelasan Global Variables"
---

## General
`Variables berguna untuk menampung isi data, mudahnya itu seperti gelas yang menampung isinya, biasanya menggunakan x y z dan mengisinya harus menggunakan tanda kutip 1 ataupun 2.`

## Attribute
`Global variable di Python adalah variabel yang dibuat di tingkat modul (di luar fungsi maupun blok kode) sehingga bisa diakses selama program berjalan. Global variable juga terdiri dari global keyword dan lokal, global keyword itu artinya 1 variable bisa diakses semua fungsi, sedangkan lokal, 1 variable hanya bisa diakses oleh fungsi yang memiliki variable tersebut`

## Example

###  code snipet 1
    x = 4 # ini global variabelnya
    def myfunc()
        print(5 + x) # akan memunculkan hasil pertambahan 5 + 4 yaitu 9
###  code snipet 2
 x = "keren" # Ini global variabel ke 2

    def myfunc():
      x = 10  # ini variabel ke 1 tetapi di fungsi yang berbeda
      print(10 * x) # jadi jika dijalankan adalah hasil dari perkalian 10 * 10 yang hasilnya 100

myfunc()

print("Python itu " + x) # Menampilkan hasil dari print python itu + x (keren), jadinya hasilnya python itu keren
###  code snipet 3
    Nama_toko = "Suka Maju" # Variabel Global

    def hitung_belanja() # Ini untuk mendeklarasikan fungsi yang akan memiliki variabel lokal
    total = 50000 # variabel lokal, karena berada di dalam fungsi
    print(Nama_toko) # Ini akan berhasil, dikarenakan Nama_Toko itu variabel global yang bisa diakses fungsi mana saja
    print(total) # ini akan menampilkan total belanja yaitu 50000

    hitung_belanja
    print(nama_toko) # ini akan berhasil dan akan menampilkan nama toko tersebut yaitu Suka Maju
    print(total) # ini akan gagal dikarenakan variabel tersebut berada di dalam fungsi hitung_belanja / def hitung_belanja()


###  code snipet 4
    def myfunc():
     global x # Jika menggunakan kata global di dalam fungsi yang memiliki variabel lokal, maka variabel tersebut akan menjadi global, dan bisa digunakan dimana saja
     x = "fantastic"

    myfunc()

    print("Python is " + x) 

###  code snipet 5
   x = "menyenangkan" # Variabel global

    def myfunc():
    x = "seru" # Variabel lokal
     print("Python tidak " + x) # jika di jalankan akan menampilkan Python tidak seru

    myfunc()

    print("Python itu sangat " + x) # akan mengeprint variabel global, yang akan menampilkan Python itu sangat seru
## Security and Privacy

Tidak mengandung informasi keamanan dan privasi

## Technical Summary
Harus paham tentang perbedaan variabel global dan lokal, serta penggunaannya


## Spesifications

Tidak ada

## Compability

GLobal bisa dipakai dimana saja
Lokal hanya di dalam fungsi itu sendiri / def myfunc()

## Reference

`W3Schools. (n.d.). Python - global variables. W3Schools. https://www.w3schools.com/python/python_variables_global.asp`



