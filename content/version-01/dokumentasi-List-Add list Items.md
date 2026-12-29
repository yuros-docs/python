| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:47:00 +0700 |  
| **title** | add list items |  
| **group** | python list |  
| **sorts** | 49 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | menambahkan item ke dalam daftar |  

# General  
## Add list Items (menambahkan item ke daftar)  

### Tambahkan Item  
penambahan item baru secara sederhana dilakukan di ujung list memakai metode append(), sehingga panjang daftar bertambah tanpa menggeser atau menimpa item yang sudah ada.  

### Sisipkan Item  
Jika append() hanya menambah item di paling akhir, insert() memberi kendali posisi dengan menyisipkan item baru pada indeks tertentu, memperpanjang list, dan menggeser item di posisi tersebut beserta setelahnya ke kanan tanpa menimpa nilai lama.  

### Perluasan daftar  
Metode extend() memperluas list di bagian akhir menggunakan isi dari koleksi lain, sehingga setiap elemennya ikut masuk satu per satu tanpa menjadikan koleksi tersebut sebagai satu item bersarang.  

### Tambah Iterable apa saja  
Metode extend() tidak harus menambahkan list/daftar, anda bisa menambahkan objek iterable apa pun (tuple, sets, dictionaries, dll).  

# Attribute
* Tipe data: list bawaan Python
* Metode utama: append(), insert(), extend(iterable)
  
# Example  
## code snipet 1  
menggunakan append() metode untuk menambahkan item.

        thislist = ["apple", "banana", "cherry"]
        thislist.append("orange")
        print(thislist)

## code snipet 2  

        antrean_kopi = ["Espresso", "Latte", "Matcha"]
        antrean_kopi.append("Americano")
        antrean_kopi.insert(1, "Cappuccino")
        
        print(antrean_kopi)

## code snipet 3  
Sisipkan sebuah item sebagai posisi kedua.

        thislist = ["apple", "banana", "cherry"]
        thislist.insert(1, "orange")
        print(thislist)

## code snipet 4  
tambahkan elemen-elemen dari tropical ke thislist.

        thislist = ["apple", "banana", "cherry"]
        tropical = ["mango", "pineapple", "papaya"]
        thislist.extend(tropical)
        print(thislist)

## code snipet 5  
menambahkan elemen-elemen dari sebuah tuple ke dalam sebuah list/daftar.

        thislist = ["apple", "banana", "cherry"]
        thistuple = ("kiwi", "orange")
        thislist.extend(thistuple)
        print(thislist)

#  Security and Privacy  
Risiko unbounded growth / DoS: Menambahkan data dari stream atau input pengguna ke list tanpa batas ukuran dapat menghabiskan memori.  

# Technical Summary  
* append() menambahkan satu referensi objek di akhir kapasitas alokasi (dengan over-allocation periodik).  
* insert() menggeser elemen setelah indeks target sehingga kurang ideal untuk penyisipan berulang pada list besar.

# Spesifications  
Bahasa & runtime: Python 3.x  
  
Input/Output: Memodifikasi list secara in-place dan mengembalikan None.  

Batasan: extend() membutuhkan objek iterable yang valid (TypeError jika bukan).  

# Compability  
Windows	: append(), insert(), dan extend() didukung penuh, batas memori bergantung kapasitas RAM/proses.  
macOS & Linux : append(), insert(), dan extend() didukung penuh di Python 3.x.  
  
  
# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  

