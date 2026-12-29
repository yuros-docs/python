## Python Booleans (Boolean Python)

|                |                                      |
|----------------|--------------------------------------|
| date           | 2026-12-29 08:43:00 +0700            |
| title          | Python Booleans                      |
| group          |                                      |
| sorts          | 1                                    |
| terms          | Python, Booleans                     |
| owner          | Eka Resha Agustine                   |
| description    | Python Booleans                      |

# General
### General
Tipe data Boolean mewakili salah satu dari dua nilai: Trueatau False.
1. Boolean Values (Nilai Boolean)
oolean dalam Python adalah tipe data yang digunakan untuk menentukan apakah suatu pernyataan atau kondisi bernilai benar (True) atau salah (False).
Python dapat memeriksa suatu ekspresi, misalnya dengan membandingkan dua nilai. Hasil perbandingan tersebut akan menghasilkan True jika benar dan False jika salah.
2. Evaluate Values and Variables (Mengevaluasi Nilai dan Variabel)
Fungsi ini bool()memungkinkan Anda untuk mengevaluasi nilai apa pun, dan memberikan hasil berupa nilai Trueatau False sebaliknya
3. Most Values are True (Sebagian besar nilai adalah benar.)
Python, hampir semua nilai akan menghasilkan True jika memiliki isi atau data, sedangkan nilai yang kosong atau angka 0 akan menghasilkan False. Hal ini berlaku untuk string, angka, list, tuple, set, dan dictionary.
4. Some Values are False (Beberapa Nilai Salah)
Sebenarnya, tidak banyak nilai yang dievaluasi menjadi False, kecuali nilai kosong, seperti (), [], {}, "", angka 0, dan nilai None. Dan tentu saja nilai tersebut Falsedievaluasi menjadi False.
5. Functions can Return a Boolean (Fungsi dapat Mengembalikan Nilai Boolean)
Membuat fungsi yang mengembalikan nilai Boolean
Python juga memiliki banyak fungsi bawaan yang mengembalikan nilai boolean, seperti isinstance() fungsi `is_boolean_type`, yang dapat digunakan untuk menentukan apakah suatu objek memiliki tipe data tertentu
Periksa apakah suatu objek merupakan bilangan bulat atau bukan

### Attribute
null

### Example
**Contoh / Solusi**

**Code Snippet 1**
print(15 > 10)
   print(15 == 10)
   print(15 < 10)
   hasil :
   True
   False
   False

**Code Snippet 2**
print(20 > 25)
   print(20 == 20)
   print(20 < 25)

   hasil :
   False
   True
   True

**Code Snippet 3**
print(30 > 15)
   print(30 == 15)
   print(30 < 15)

   hasil :
   True
   False
   False
Penggunaan kondisi if dan else

**Code Snippet 4**

a = 50
   b = 30

   if b > a:
   print("b lebih besar dari a")
   else:
   print("b tidak lebih besar dari a")

   hasil : b tidak lebih besar dari a


**Code Snippet 5**
a = 50
   b = 30

   if b > a:
   print("b lebih besar dari a")
   else:
   print("b tidak lebih besar dari a")

   hasil : b tidak lebih besar dari a

**Contoh / Solusi**
Evaluasi sebuah string dan sebuah angka

**Code Snippet 1**
print(bool("Selamat datang"))
   print(bool(25))

   hasil :
   True
   True

**Code Snippet 2**
print(bool(""))
   print(bool(0))

   hasil :
   False
   False

**Code Snippet 3**
print(bool("Python"))
   print(bool(-10))

   hasil :
   True
   True

Evaluasi dua variabel

**Code Snippet 4**
x = "Selamat datang"
   y = 25

   print(bool(x))
   print(bool(y))

   hasil :
   True
   True

**Code Snippet 5**
x = ""
   y = 0

   print(bool(x))
   print(bool(y))

   hasil :
   False
   False

**Contoh / Solusi**
Mengembalikan nilai True

**Code Snippet 1**
bool("halo")
   bool(50)
   bool(["apel", "mangga", "jeruk"])

   hasil :
   True
   True
   True

**Code Snippet 2**
bool("selamat datang")
   bool(25)
   bool(["buku", "pensil", "pulpen"])

   hasil :
   True
   True
   True

**Code Snippet 3**
bool("python")
   bool(100)
   bool(["kucing", "ayam", "sapi"])

   hasil :
   True
   True
   True

**Code Snippet 4**
bool("belajar")
   bool(75)
   bool(["merah", "biru", "hijau"])

   hasil :
   True
   True
   True

**Code Snippet 5**
bool("universitas")
   bool(200)
   bool(["apel", "anggur", "pisang"])

   hasil :
   True
   True
   True

**Contoh / Solusi**
Mengembalikan nilai False

**Code Snippet 1**
bool(False)
   bool(None)
   bool(0)
   bool("")
   bool(())
   bool([])
   bool({})

   hasil :
   False
   False
   False
   False
   False
   False
   False

**Code Snippet 2**
bool(False)
   bool(None)
   bool(0)
   bool("")
   bool(())
   bool([])
   bool({})

   hasil :
   False
   False
   False
   False
   False
   False
   False

**Code Snippet 3**
bool(False)
   bool(None)
   bool(0)
   bool("")
   bool(())
   bool([])
   bool({})

   hasil :
   False
   False
   False
   False
   False
   False
   False

**Code Snippet 4**

class kelasku():
   def __len__(self):
      return 5

   objekk = kelasku()
   print(bool(objekk))

   hasil : True

**Code Snippet 5**
class kelasku():
   def __len__(self):
      return 0

   objekk = kelasku()
   print(bool(objekk))

   hasil : False

**Contoh / Solusi**
Cetak jawaban dari sebuah fungsi

**Code Snippet 1**
def fungsiku() :
   return True

   print(fungsiku())

   hasil : True

**Code Snippet 2**
def fungsiku() :
   return False

   print(fungsiku())

   hasil : False
Cetak "YA!" jika fungsi mengembalikan nilai True, jika tidak, cetak "TIDAK!"

**Code Snippet 3**
def fungsiku() :
   return True

   if fungsiku():
   print("BENAR!")
   else:
   print("SALAH!")

   hasil : BENAR!

**Code Snippet 4**
def fungsiku() :
   return False

   if fungsiku():
   print("BENAR!")
   else:
   print("SALAH!")

   hasil : SALAH!

**Code Snippet 5**
x = 200
   print(isinstance(x, int))
   hasil : True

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
