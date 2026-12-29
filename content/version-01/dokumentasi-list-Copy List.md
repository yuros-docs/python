| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:38:00 +0700 |  
| **title** | copy list |  
| **group** | python list |  
| **sorts** | 54 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | membuat salinan objek baru |  

# General  

### Salin daftar  
Anda tidak dapat menyalin daftar hanya dengan mengetik list2 = list1, karena: list2 hanya akan menjadi referensi ke list1, dan perubahan yang dilakukan di list1 akan secara otomatis juga dilakukan di list2.  

### Gunakan Metode copy()  
Anda dapat menggunakan metode List bawaan copy() untuk menyalin sebuah daftar.  

### Gunakan metode list()  
Cara lain untuk membuat salinan dengan menggunakan metode bawaan list().  

### Gunakan operator slice  
Anda juga dapat membuat salinan daftar dengan menggunakan operator : (slice).  

# Attribute  
fungsi utama : copy() , list() , lst[:]  

# Example  
## code snipet 1  
membuat salinan daftar dengan metode copy()     

        thislist = ["apple", "banana", "cherry"]
        mylist = thislist.copy()
        print(mylist)

## code snipet 2  
 
        jadwal = ["Senin", "Rabu", "Jumat"]

        jadwal_minggu_ini = jadwal.copy()
        jadwal_minggu_ini.append("Sabtu")

        print("Template:", jadwal)
        print("Minggu ini:", jadwal_minggu_ini)

## code snipet 3    
membuat salinan daftar dengan metode list()  

        thislist = ["apple", "banana", "cherry"]
        mylist = list(thislist)
        print(mylist)

## code snipet 4  
membuat salinan daftar dengan operator 

        thislist = ["apple", "banana", "cherry"]
        mylist = thislist[:]
        print(mylist)

## code snipet 5  
membuat salinan daftar dengan operator  

        thislist = ["apple", "banana", "cherry"]
        mylist = thislist[:]
        print(mylist)
            [cite: 14]

# Security & Privacy  
Shallow copy pada list berisi objek mutable tetap berbagi referensi—hindari untuk isolasi data sensitif.  

# Technical Summary  
asli = salinan bukan penyalinan, melainkan aliasing (dua nama menunjuk objek yang sama).  
  
Untuk list elemen immutable (int, str, tuple berisi immutable), shallow copy sudah mencukupi.  
  
#  Spesifications  
* Bahasa & runtime: Python 3.x (list.copy() bawaan

* Input/Output: Mengembalikan objek list baru yang terpisah identitasnya (is False).

# Compability  
* Windows : copy(), list(), [:] didukung
* macOS	: Didukung penuh
* Linux	: Didukung penuh, fork dapat memanfaatkan copy-on-write pada struktur besar.
  
# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  


