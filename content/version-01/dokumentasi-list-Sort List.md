| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:40:00 +0700 |  
| **title** | sort list |  
| **group** | python list |  
| **sorts** | 53 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | mengurutkan daftar |  

# General    

### Urut daftar berdasarkan alfanumerik  
Objek List memiliki metode sort() yang akan mengurutkan daftar secara alfanumerik, menaik, secara default.  

### Urutkan menurun  
Untuk mengurutkan secara menurun, gunakan argumen kata kunci reverse = True.  

### Sesuaikan Fungsi Pengurutan  
Anda juga dapat menyesuaikan fungsi Anda sendiri dengan menggunakan argumen kata kunci key = function  
  
Fungsi ini akan mengembalikan angka yang akan digunakan untuk mengurutkan daftar (angka terendah terlebih dahulu).  

### Pengurutan Tidak Peka Huruf Besar/Kecil  
Secara bawaan, metode sort() ini peka terhadap huruf besar dan kecil, sehingga semua huruf kapital diurutkan sebelum huruf kecil.  

jika Anda menginginkan fungsi pengurutan yang tidak peka terhadap huruf besar/kecil, gunakan str.lower sebagai fungsi kunci.  

### Urutan Terbalik  
jika Anda ingin membalik urutan sebuah daftar, terlepas dari abjadnya. gunakan metode reverse() yang membalik urutan pengurutan elemen saat ini.   
# Attribute  
* Tipe data: list bawaan Python
* fungsi utama: lst.sort(key=None, reverse=False), sorted(iterable, key=None, reverse=False)  
  
# Example  
## code snipet 1. 
urutkan daftar secara alfabetis:  

        thislist = ["orange", "mango", "kiwi", "pineapple", "banana"]
        thislist.sort()
        print(thislist)

## code snipet 2.  
Urutkan daftar secara menurun.

        thislist = [100, 50, 65, 82, 23]
        thislist.sort(reverse = True)
        print(thislist)

## code snipet 3.  
Urutkan daftar berdasarkan seberapa dekat angka tersebut dengan 50.

        def myfunc(n):
          return abs(n - 50)
        
        thislist = [100, 50, 65, 82, 23]
        thislist.sort(key = myfunc)
        print(thislist)

## code snipet 4.  
Pengurutan berdasarkan huruf besar dan kecil dapat memberikan hasil yang tidak terduga.

        thislist = ["banana", "Orange", "Kiwi", "cherry"]
        thislist.sort()
        print(thislist)

## code snipet 5. 
Lakukan pengurutan daftar tanpa memperhatikan huruf besar/kecil.

        thislist = ["banana", "Orange", "Kiwi", "cherry"]
        thislist.sort(key = str.lower)
        print(thislist) 

## code snipet 6.  
balikkan urutan item dalam daftar.

        thislist = ["banana", "Orange", "Kiwi", "cherry"]
        thislist.reverse()
        print(thislist) 

# Spesifications  
Bahasa & runtime: Python 3.x (MutableSequence & built-in sorted).  
  
Input/Output: sort() mengembalikan None, sorted() mengembalikan list baru.  
  
Batasan: Elemen harus saling orderable sesuai aturan key.  
  
# Compatibility
Setara Array.prototype.sort (di JS default leksikografis string, beda dengan Python).  

# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  

