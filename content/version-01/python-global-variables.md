---
date: 2026-12-24T09:00:00+07:00
title: "Python Variables global"
group: "python"
sorts: 16
terms: "programing"
owner: Rafiq Febrian
description: "Documentation about global variables in the python languages"
---

## General
`Variables berguna untuk menampung isi data, mudahnya itu seperti gelas yang menampung isinya, biasanya menggunakan x y z dan mengisinya harus menggunakan tanda kutip 1 ataupun 2.`

## Attribute
`Global variable di Python adalah variabel yang dibuat di tingkat modul (di luar fungsi maupun blok kode) sehingga bisa diakses selama program berjalan. Global variable juga terdiri dari global keyword dan lokal, global keyword itu artinya 1 variable bisa diakses semua fungsi, sedangkan lokal, 1 variable hanya bisa diakses oleh fungsi yang memiliki variable tersebut`

## Example

###  code snipet 1
```python 
    x = 4 # ini global variabelnya
    def myfunc()
        print(5 + x) # akan memunculkan hasil pertambahan 5 + 4 yaitu 9
```
### code snipet 2
``` python
     x = "keren" # Ini global variabel ke 2
    def myfunc():
      x = 10  # ini variabel ke 1 tetapi di fungsi yang berbeda
      print(10 * x) # jadi jika dijalankan adalah hasil dari perkalian 10 * 10 yang hasilnya 100
```
### code snipet 3
```python
    poin = 10
    def tambah_poin():
        global poin # untuk menyatakan ke python kalau kita menggunakan variable global
        poin += 5
        print ("DI dalam fungsi:" poin)

    tambah_poin()
    print("Di luar fungsi:" poin)

    #di dalam fungsi, poin akan bertambah dari 10 menjadi 15
    #di luar fungsi, poin akan tetap sama yaitu 10
```


###  code snipet 4
```python
    def myfunc():
     global x # Jika menggunakan kata global di dalam fungsi yang memiliki variabel lokal, maka variabel tersebut akan menjadi global, dan bisa digunakan dimana saja
     x = "fantastic"

    myfunc()
    print("Python is " + x)  # hasilnya adalah Python is fantastic
```
###  code snipet 5
```python
    x = "menyenangkan" # Variabel global
    def myfunc():
    x = "seru" # Variabel lokal
     print("Python tidak " + x) # jika di jalankan akan menampilkan Python tidak seru
    myfunc()
    print("Python itu sangat " + x) # akan mengeprint variabel global, yang akan menampilkan Python itu sangat seru
```
    
## Security and Privacy
None

## Technical Summary
Optimal


## Spesifications
None

## Compability
| Komponen | Status Kompatibilitas | Catatan |
|---|---|---|
|Python| None| None |

## Reference

`W3Schools. (n.d.). Python - global variables. W3Schools. https://www.w3schools.com/python/python_variables_global.asp`



