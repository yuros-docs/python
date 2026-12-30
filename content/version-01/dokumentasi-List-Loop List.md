| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:43:00 +0700 |  
| **title** | loop list |  
| **group** | python list |  
| **sorts** | 51 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | melakukan perulangan pada daftar |  

# General  
  
### Mengulangi melalui daftar  
Anda dapat mengulang melalui item daftar dengan menggunakan perulangan for.  

### Perulangan melalui nomor indeks  
Anda juga dapat melakukan perulangan melalui item daftar dengan merujuk pada nomor indeksnya.  
  
Gunakan fungsi range() dan len() untuk membuat objek iterable yang sesuai.  

### Menggunakan loop while  
Anda dapat mengulang melalui item daftar dengan menggunakan perulangan while.  
  
Gunakan fungsi len() untuk menentukan panjang daftar, lalu mulai dari 0 dan lakukan perulangan melalui item-item dalam daftar dengan merujuk pada indeksnya.  
Ingat untuk meningkatkan indeks sebanyak 1 setelah setiap iterasi.  

### Perulangan menggunakan List Comprehension  
list comprehension meringkas struktur for ke dalam satu baris ekspresi yang pada dasarnya dirancang untuk membentuk list baru, sehingga pemakaiannya untuk aksi sampingan seperti pencetakan langsung kurang ideal dibanding blok perulangan standar.  

  
# Attribute  
* Tipe data: list bawaan Python (iterable* & sequence*)  
* Pola iterasi: for x in lst, for i, x in enumerate(), for i in range(len()), while.  
* Kompleksitas waktu: O(n) untuk satu kali iterasi penuh

  
# Example  
## code snipet 1  
cetak semua item dalam daftar satu persatu.  

        thislist = ["apple", "banana", "cherry"]
        for x in thislist:
          print(x)

## code snipet 2 

        daftar_belanja = ["Beras", "Telur", "Minyak", "Gula"]
        for item in daftar_belanja:
          print(f"- {item}")

        for i in range(len(daftar_belanja)):
          print(f"{i + 1}. {daftar_belanja[i]}")

## code snipet 3  
Cetak semua item dengan merujuk pada nomor indeksnya.  

        thislist = ["apple", "banana", "cherry"]
        for i in range(len(thislist)):
          print(thislist[i])

## code snipet 4  
Cetak semua item, menggunakan while untuk menelusuri semua nomor indeks.
 

        thislist = ["apple", "banana", "cherry"]
        i = 0
        while i < len(thislist):
          print(thislist[i])
          i = i + 1

## code snipet 5   
Sebuah perulangan singkat for yang akan mencetak semua item dalam sebuah daftar.

        thislist = ["apple", "banana", "cherry"]
        [print(x) for x in thislist]

# Technical Summary. 
Menggunakan iterator bawaan dengan kompleksitas waktu linear O(n).

# Compability  
Windows	: for, while, dan enumerate() berjalan penuh. perhatikan line ending jika mengolah teks lintas OS.  

macOS & Linux : Berjalan penuh di Python 3.x; konsisten dengan lingkungan Unix.  
  
# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  

