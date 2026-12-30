| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:42:00 +0700 |  
| **title** | list comprehension |  
| **group** | python list |  
| **sorts** | 52 |  
| **terms** | programming|  
| **owner** | Hilya Sulalatil Husna | 
| **description** | membangun list baru secara ringkas |  

# General  

### List Comprehension  
list comprehension menyatukan iterasi, penyaringan kondisi, dan penambahan elemen ke daftar baru dalam satu ungkapan ringkas, sehingga pola perulangan bercabang yang biasanya panjang dapat digantikan secara lebih padat.  

### Sintaksi  

      newlist = [expression for item in iterable if condition == True]  
      
Nilai yang dikembalikan adalah daftar baru, tanpa mengubah daftar lama.  

#### Kondisi  
Kondisi ini seperti filter yang hanya menerima item yang dievaluasi menjadi True.  

#### Dapat diiterasi / iterable  
Objek yang dapat diitersi dapat berupa objek apapun seperti list, tuple, set, dan sebagainya.  

#### Ekspresi  
Ekspresi merupakan item saat ini dalam iterasi, tetapi juga merupakan hasilnya, yang dapat Anda manipulasi sebelum akhirnya menjadi item daftar dalam daftar baru.  
Ekspresi juga dapat berisi kondisi, bukan seperti filter, tetapi sebagai cara untuk memanipulasi hasilnya.  
  
# Attribute  
* Tipe data: Menghasilkan list baru (shallow copy dari elemen hasil ekspresi)
* Keterbacaan: Cocok untuk logika ringkas, hindari bersarang terlalu dalam.  
  
# Example  
## Code snipet 1  

fruits = ["apple", "banana", "cherry", "kiwi", "mango" newlist = []
        for x in fruits:
          if "a" in x:
            newlist.append(x)
        
        print(newlist)  

## Code snipet 2  

        fruits = ["apple", "banana", "cherry", "kiwi", "mango"]

        newlist = [x for x in fruits if "a" in x]

        print(newlist)

## code snipet 3  

        newlist = [x for x in fruits if x != "apple"]

## code snipet 4  

        newlist = [x for x in range(10)]

## code snipet 5  

       newlist = [x.upper() for x in fruits]


# Spesifications  
Bahasa & runtime: Python 3.x (sintaks display bawaan).  
  
Input/Output: Mengembalikan objek list baru; tidak memodifikasi iterable sumber.  
  
Batasan: Urutan klausa for dan if harus mengikuti aturan tata bahasa Python.  
  
# Compatibility. 
Mirip Array.prototype.map().filter() di JS/TS; tidak ada padanan sintaks langsung di JSON/SQL. 

Windows, macOs dan Linux: Sintaks list comprehension standar Python 3.x berjalan penuh.  
  
  
# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  

