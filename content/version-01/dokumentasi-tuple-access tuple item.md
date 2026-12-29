| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:30:00 +0700 |  
| **title** | Access tuple items|  
| **group** | python tuple |  
| **sorts** | 60 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | Access Tuples (indexing, slicing, keanggotaan, dan unpacking) |  

# general  
* **Indeks positif & negatif:** Item pertama dimulai dari indeks 0.
  indeks negatif (-1, -2, dst.) mengacu dari akhir tuple.
* **Rentang indeks (*slicing*):** `[awal:akhir]` mengembalikan tuple baru (batas akhir tidak ikut), batas awal/akhir bisa dikosongkan, dan indeks negatif juga bisa dipakai.  
* **Pengecekan item:** Operator in digunakan untuk memeriksa apakah suatu nilai ada di dalam tuple.

# Attribute
* Tipe data: tuple bawaan Python (sequence terurut & immutable)  
* Sintaks utama: t[i], t[-1], t[start:stop], t[:stop], t[start:], in
* Kompleksitas akses indeks: O(1) per indeks, O(k) untuk slicing sepanjang k.  
* Pengecualian umum: IndexError (indeks di luar batas), TypeError (indeks bukan bilangan bulat/slice).

# Example  
## code snipet 1  
Cetak item kedua dalam tuple.  
  
      thistuple = ("apple", "banana", "cherry")
      print(thistuple[1])  

Cetak item terakhir dari tuple.  
  
      thistuple = ("apple", "banana", "cherry")
      print(thistuple[-1])

## code snipet 2  
Kembalikan item ketiga, keempat, dan kelima.  
  
      thistuple = ("apple", "banana", "cherry", "orange", "kiwi", "melon", "mango")
      print(thistuple[2:5])  

Note: Pencarian akan dimulai pada indeks 2 (termasuk) dan berakhir pada indeks 5 (tidak termasuk).  

## code snipet 3  
mengembalikan item dari awal hingga, tetapi TIDAK termasuk, "kiwi":  
  
      thistuple = ("apple", "banana", "cherry", "orange", "kiwi", "melon", "mango")
      print(thistuple[:4])  

## code snipet 4  
 mengembalikan item dari indeks -4 (termasuk) hingga indeks -1 (tidak termasuk).  
  
      thistuple = ("apple", "banana", "cherry", "orange", "kiwi", "melon", "mango")
      print(thistuple[-4:-1])

## code snipet 5  
Periksa apakah "apel" ada dalam tuple:  
  
      thistuple = ("apple", "banana", "cherry")
      if "apple" in thistuple:
        print("Yes, 'apple' is in the fruits tuple")

# Technical Summary
* Slicing pada tuple mengembalikan objek tuple baru tanpa memodifikasi tuple asal[cite: 14].
* Batas atas pada [start:stop] bersifat eksklusif (stop tidak ikut), sedangkan indeks negatif memudahkan pembacaan dari akhir[cite: 13, 15, 17].

# Spesifications
* Bahasa & runtime: Python 3.x (kontrak Sequence indexing & slicing bawaan).
* Input/Output: Mengembalikan elemen tunggal atau tuple baru hasil rentang indeks[cite: 12, 13, 14].

# Compability  
windows, macos dan linux: Akses indeks, slicing, dan `in` berjalan penuh di Python 3.x.  

# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com  

