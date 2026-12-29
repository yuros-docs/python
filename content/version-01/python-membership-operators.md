## Python Membership Operators (Operator Keanggotaan Python)
|                |                                      |
|----------------|--------------------------------------|
| date           | 2026-12-29 08:43:00 +0700            |
| title          | Python Operators                     |
| group          |                                      |
| sorts          | 1                                    |
| terms          | Python, Operators                    |
| owner          | Eka Resha Agustine                   |
| description    | Python Operators                     |

### General
Membership Operators (Operator Keanggotaan)
Operator keanggotaan digunakan untuk menguji apakah suatu urutan terdapat dalam suatu objek
| Operator | Deskripsi                                                                  | Contoh    |
| :------- | :------------------------------------------------------------------------- | :-------- |
| in       | Mengembalikan True jika nilai yang ditentukan terdapat dalam objek        | x in y    |
| not in   | Mengembalikan True jika nilai yang ditentukan tidak terdapat dalam objek  | x not in y |

### Attribute
null

### Example
**Contoh / Solusi**
Periksa apakah item ada dalam daftar

      **Code Snippet 1**
      buah = ["mangga", "jeruk", "anggur"]

         print("jeruk" in buah)

         hasil :
         True

      **Code Snippet 2**
      buah = ["apel", "pisang", "ceri"]

         print("melon" in buah)

         hasil :
         False

      **Code Snippet 3**
      buah = ["semangka", "kiwi", "pepaya"]

         print("kiwi" in buah)

         hasil :
         True

Periksa apakah item TIDAK ada dalam daftar

      **Code Snippet 4**
      buah = ["apel", "pisang", "ceri"]

         print("nanas" not in buah)

         hasil :
         True

      **Code Snippet 5**
      buah = ["mangga", "jeruk", "anggur"]

         print("apel" not in buah)

         hasil :
         True


**Contoh / Solusi**

      **Code Snippet 1**
      teks = "Halo Dunia"

      print("H" in teks)
      print("halo" in teks)
      print("z" not in teks)

      hasil :
      True
      False
      True
      **Code Snippet 2**
      teks = "Belajar Python"

      print("B" in teks)
      print("java" in teks)
      print("z" not in teks)

      hasil :
      True
      False
      True

      **Code Snippet 3**
      teks = "Perpustakaan"

         print("P" in teks)
         print("buku" in teks)
         print("z" not in teks)

         hasil :
         True
         False
         True

      
       4.teks = "Bunga Melati"
         print("M" in teks)
         print("mawar" in teks)
         print("z" not in teks)

         hasil :
         True
         False
         True

      **Code Snippet 5**
      teks : "Bunga Mawar"

         print("M" in teks)
         print("melati" in teks)
         print("z" not in teks)

         hasil :
         True
         False
         True

### Security and Privacy
null

### Technical Summary
null

### Specifications
null

### Compatibility
null

### Reference
null