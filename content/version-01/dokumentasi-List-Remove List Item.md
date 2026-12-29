| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:42:00 +0700 |  
| **title** | remove list items |  
| **group** | python list |  
| **sorts** | 50 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | menghapus item, indeks yang ditentukan |  

# General  

### Hapus item yang ditentukan  
penghapusan berbasis nilai dilakukan memakai remove(), yang mencocokkan isi list dari depan dan hanya menghapus kemunculan pertama sehingga duplikat lain tetap bertahan.  

### Hapus Indeks yang ditentukan  
penghapusan berdasarkan indeks yang ditentukan memakai metode pop() untuk mencabut elemen pada indeks tertentu (atau elemen terakhir bila indeks dikosongkan) sekaligus mengembalikannya, sedangkan del menghapus elemen/rentang secara langsung atau memusnahkan seluruh variabel list dari memori.  

### Hapus Daftar  
mengosongkan daftar dapat menggunakan metode clear(), jadi daftar itu masih ada tetapi tidak berisi apapun.  

# Attribute  
* Operasi utama: remove(), pop(), del lst[...], clear().  
* Pengecualian umum: ValueError (remove jika tidak ditemukan), IndexError (pop/del di luar rentang).  
  
# Example  
## code snipet 1. 
hapus "pisang".

        thislist = ["apple", "banana", "cherry"]
        thislist.remove("banana")
        print(thislist)

## code snipet 2. 
hapus kemunculan pertama kata "pisang".

        thislist = ["apple", "banana", "cherry"]
        thislist.pop(1)
        print(thislist)

## code snipet 3.  
hapus item kedua.

        thislist = ["apple", "banana", "cherry"]
        thislist.pop()
        print(thislist)

## code snipet 4.  
hapus item terakhir.

        thislist = ["apple", "banana", "cherry"]
        del thislist[0]
        print(thislist)

## code snipet 5. 
hapus isi daftar

        thislist = ["apple", "banana", "cherry"]
        thislist.clear()
        print(thislist)

# Security and Privacy  
Pembersihan data sensitif tidak instan. clear() atau remove() menghapus referensi dari list, tetapi salinan nilai di log, cache, atau garbage collector mungkin masih ada.  
   
# Technical Summary  
pop() akhir cepat
remove() penghapusan awal melakukan pencarian dan pergeseran elemen.  

# Spesifications  
Bahasa & runtime: Python 3.x   
  
Input/Output: pop() mengembalikan elemen yang dihapus; remove() dan clear() mengembalikan None.  
  
Batasan: remove() hanya menghapus kemunculan pertama yang cocok.  
   
# Compatibility. 
Padanan splice/filter/clear di bahasa lain; tidak memengaruhi baris database tanpa query hapus.  

# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  
