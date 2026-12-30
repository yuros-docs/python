| | |  
| :---: | :--- |  
| **date** | 2026-12-29 20:33:00 +0700 |  
| **title** | tuple |  
| **group** | python tuples |  
| **sorts** | 60 |  
| **terms** | programming |  
| **owner** | Hilya Sulalatil Husna | 
| **description** | koleksi terurut dan immutable, pembuatan, duplikasi, serta single-item tuple |  

# General  
Tuple adalah tipe data koleksi bawaan Python yang terurut (ordered* / terindeks mulai dari [0], [1], dan seterusnya).  
tidak dapat diubah (immutable—tidak bisa diubah, ditambah, atau dihapus setelah dibuat), serta mengizinkan nilai duplikat. Panjangnya dapat dicek dengan len().  
dapat menampung berbagai tipe data (seperti str, int, dan bool).  
memiliki tipe objek <class 'tuple'> menurut type(), dan dapat dibuat memakai tanda kurung ().  
tanda koma wajib untuk satu item (("apple",)).  
tuple kosong ().  

# Attribute  
* Tipe data: tuple bawaan Python (ordered, immutable, mengizinkan duplikat)
* Operasi utama: count(), index(), len(), packing & unpacking

# Example  
## code snipet 1  
Buat Tuple.  
  
      thistuple = ("apple", "banana", "cherry")
      print(thistuple) 

Tuple juga dapat dibuat tanpa tanda kurung.  
  
      thistuple = "apple", "banana", "cherry"
      print(thistuple)  

## code snipet 2  
Cetak jumlah item dalam tuple.  
  
      thistuple = ("apple", "banana", "cherry")
      print(len(thistuple))  

## code snipet 3  
Tuple satu item, ingat komanya.  
  
      thistuple = ("apple",)
      print(type(thistuple))
      
      #NOT a tuple
      thistuple = ("apple")
      print(type(thistuple))  

## code snipet 4  
Buat tuple kosong.  
  
      thistuple = ()
      print(type(thistuple))  

## code snipet 5  
Menggunakan metode tuple() untuk membuat tuple.  
  
      thistuple = tuple(("apple", "banana", "cherry")) # note the double round-brackets
      print(thistuple)  

# Technical Summary  
Umumnya memiliki overhead memori lebih kecil daripada list untuk koleksi tetap dengan panjang yang sudah diketahui.  
  
Dapat di-hash (dan dipakai sebagai key dict atau anggota set) hanya jika seluruh elemen di dalamnya bersifat hashable.  

# Spesifications  
Bahasa & runtime: Python 3.x (kontrak Sequence Types bawaan).  
  
Input/Output: Menolak penugasan ulang elemen (t[0] = x memicu TypeError).  
  
Batasan: Tanda koma menentukan pembentukan tuple pada literal tunggal, bukan sekadar tanda kurung.  

# Compability  
pada windows, macOS dan linux: Tipe tuple immutable bawaan Python 3.x berjalan penuh.  

# Reference  
W3Schools. (n.d.). HTML ins cite attribute. https://w3schools.com   

  
