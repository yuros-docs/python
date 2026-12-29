| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:46:00 +0700 |  
| **title** | Change list items |  
| **group** | python list |  
| **sorts** | 48 |  
| **terms** | programming|  
| **owner** | Hilya Sulalatil Husna | 
| **description** | mengubah referensi elemen secara langsung tanpa membuat objek list baru (kecuali slice bisa mengubah panjang). |  

# General     

### Ubah item nilai.  
Berbeda dari pengambilan rentang yang hanya membaca potongan, perubahan isi list dilakukan langsung pada posisi indeks yang dituju sehingga nilai lama tergantikan di tempat tanpa perlu menyusun ulang struktur list.  

### Mengubah rentang nilai item  
Untuk mengubah nilai item dalam rentang tertentu, definisikan daftar dengan nilai baru, dan rujuk ke rentang nomor indeks tempat Anda ingin memasukkan nilai baru.  

Jika penggantian dilakukan pada rentang indeks, jumlah item baru tidak harus sama dengan yang diganti; selisih jumlahnya akan otomatis memperpanjang atau memperpendek list sambil menggeser sisa item mengikuti posisi barunya.  

### Sisipkan Item  
Untuk menyisipkan item daftar baru, tanpa mengganti nilai yang sudah ada, kita dapat menggunakan metode insert()ini.  
  
Metode insert() menyisipkan item pada indeks yang ditentukan.  


# Example  
## code snipet 1  
Ubah item kedua.

        thislist = ["apple", "banana", "cherry"]
        thislist[1] = "blackcurrant"
        print(thislist)

## code snipet 2  
ganti nilai "pisang" dan "cherry" dengan nilai "blackcurrant" dan "watermelon".

        thislist = ["apple", "banana", "cherry", "orange", "kiwi", "mango"]
        thislist[1:3] = ["blackcurrant", "watermelon"]
        print(thislist)

## code snipet 3   
ubah nilai kedua dengan menggantikannya dengan dua nilai baru.

        thislist = ["apple", "banana", "cherry"]
        thislist[1:2] = ["blackcurrant", "watermelon"]
        print(thislist)

## code snipet 4  
ubah nilai kedua dan ketiga dengan menggantikannya dengan satu nilai.

        thislist = ["apple", "banana", "cherry"]
        thislist[1:3] = ["watermelon"]
        print(thislist)

## code snipet 5  
Masukkan "watermelon" sebagai item ketiga.

        thislist = ["apple", "banana", "cherry"]
        thislist.insert(2, "watermelon")
        print(thislist)

# Security & Privacy. 
Mutasi in-place bisa mengubah konfigurasi/data bersama jika referensi dibagikan antar-modul. 

# Specifications. 
Memerlukan objek list yang mutable (tidak berlaku pada tuple).  
  
Input/Output: Memodifikasi list in-place; ekspresi penugasan di Python tidak mengembalikan nilai.  
  
Batasan: Tidak berlaku pada tuple (memicu TypeError).

# Compability  
Windows, macOS, dan Linux: Mutasi in-place dan slice assignment penuh di Python 3.x.  

  
# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com   

