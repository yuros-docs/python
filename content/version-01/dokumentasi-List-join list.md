| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:37:00 +0700 |  
| **title** | join list |  
| **group** | python list |  
| **sorts** | 55 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | menggabungkan daftar |  

# General. 

### Gabungkan dua daftar. 
Ada beberapa cara untuk menggabungkan atau menyatukan, dua atau lebih daftar di Python.  
Salah satu cara termudah adalah dengan menggunakan operator + . cara lain untuk menggabungkan dua daftar adalah dengan menambahkan semua item dari daftar2 ke daftar1, satu persatu, atau dapat juga menggunakan metode extend() yang tujuannya adalah untuk menambahkan elemen dari satu daftar ke daftar lain.  

# Attribute  
* Operasi utama: `a + b`, `a.extend(b)`, `[*a, *b]`  
* Sifat hasil: `+` dan `[*a, *b]` menghasilkan `list` baru; `extend()` mengubah `a`  

# Example.  
### code snipet 1. 
gabungkan dua daftar.

     list1 = ["a", "b", "c"]
     list2 = [1, 2, 3]
     
     list3 = list1 + list2
     print(list3)

### code snipet 2. 

    list1 = ["a", "b" , "c"]
    list2 = [1, 2, 3]
     
    for x in list2:
      list1.append(x)
  
    print(list1)

### code snipet 3. 
gunakan metode extend() untuk menambhakan list2 di akhir list1.  
  
     list1 = ["a", "b" , "c"]
     list2 = [1, 2, 3]
      
     list1.extend(list2)
     print(list1)

# Technical Summary  
Menggabungkan banyak list memakai + di dalam loop bisa berbiaya kuadratik karena penyalinan berulang.  
  
extend() atau comprehension lebih efisien.  

Penyalinan elemen tetap bersifat shallow.
  
# Specification. 
* menggabungkan sequence/iterable yang kompatibel sesuai operasi.  
* Input/Output: + dan [*a, *b] mengembalikan list baru; extend() mengembalikan None.

# Compability  
pada Windows, MacOS, dan Linux : +, extend(), dan unpacking [*a, *b] didukung penuh di Python 3.x.  
  
  
# Reference. 
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com
