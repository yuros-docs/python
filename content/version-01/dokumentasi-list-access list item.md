| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:48:00 +0700 |  
| **title** | Access list items|  
| **group** | python list |  
| **sorts** | 47 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | mengakses daftar item yang diindeks |  

# General  

### Akses Item  
item adalah daftar yang diindeks dan anda dapat mengaksesnya dengan merujuk pada nomor indeks.  

#### Pengindeksan negatif  
pengindeksan negatif berarti dimulai dari akhir.  
  
-1 mengacu pada item terakhir, -2 mengacu pada item kedua terakhir, dan seterusnya.  

#### Rentang Indeks  
Anda dapat menentukan rentang indeks dengan menentukan di mana rentang tersebut dimulai dan di mana rentang tersebut berakhir.  
  
Saat menentukan rentang, nilai yang dikembalikan akan berupa List baru dengan item yang ditentukan.  

note: pencarian akan dimulai pada indeks 2 (termasuk) dan berakhir pada indeks 5 (tidak termasuk).  
  
jika batas awal dikosongkan, penelusuran otomatis mulai dari item pertama, sedangkan jika batas akhir dikosongkan, penelusuran terus berjalan sampai item terakhir.  

#### Rentang Indeks Negatif  
Aturan batas awal (ikut diambil) dan batas akhir (tidak ikut diambil) tetap berlaku pada rentang indeks negatif, hanya saja titik acuannya dihitung mundur dari akhir list sehingga Anda bisa mengambil potongan di dekat ujung tanpa bergantung pada panjang list.  

### Periksa apakah barang tersebut ada  
Untuk menentukan apakah suatu item tertentu ada dalam sebuah List, gunakan inkata kunci.  

# Attribute  
Tipe data:  list bawaan Python (terurut, dapat diubah, mengizinkan duplikat)  
Pengecualian umum: IndexError jika indeks di luar rentang  
  
# Example  
## Code snipet 1. 
Cetak item kedua dari List.

        thislist = ["apple", "banana", "cherry"]
        print(thislist[1])

## Code snipet 2. 
cetak item terakhir dari List.

        thislist = ["apple", "banana", "cherry"]
        print(thislist[-1])

## Code snipet 3. 
kembalikan item ketiga, keempat, dan kelima.

        thislist = ["apple", "banana", "cherry", "orange", "kiwi", "melon", "mango"]
        print(thislist[2:5])

## Code snipet 4. 
mengembalikan item dari awal sampai sebelum (tidak termasuk), "kiwi".

        thislist = ["apple", "banana", "cherry", "orange", "kiwi", "melon", "mango"]
        print(thislist[:4])

## Code snipet 5. 
mengembalikan item dari "jeruk" (-4) sampai, tetapi tidak termasuk "mango" (-1).

        thislist = ["apple", "banana", "cherry", "orange", "kiwi", "melon", "mango"]
        print(thislist[-4:-1])
   
# Security & Privacy. 
Akses indeks di luar batas memicu IndexError (bisa membocorkan stack trace jika tidak ditangani); validasi panjang sebelum akses input eksternal. 
  
# Spesifications  
* Bahasa & runtime: Python 3.x (kontrak Sequence Types bawaan).  
* Input/Output: Menerima int atau objek slice; mengembalikan elemen tunggal atau list hasil irisan.  
* Batasan: Tidak mendukung slice assignment ke variabel baru tanpa penugasan eksplisit.
   
# Compability. 
Serupa array indexing di JS/Java/Go; saat serialisasi JSON hanya nilai yang berpindah, bukan indeks Python.  

# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  


