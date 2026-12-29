## Python Lists (Daftar Python)
|                |                                      |
|----------------|--------------------------------------|
| date           | 2026-12-29 08:43:00 +0700            |
| title          | Python List                          |
| group          |                                      |
| sorts          | 1                                    |
| terms          | Python, Operators                    |
| owner          | Eka Resha Agustine                   |
| description    | Python List                          |

### General
List (Daftar)
List digunakan untuk menyimpan banyak item dalam satu variabel.
List adalah salah satu dari 4 tipe data bawaan di Python yang digunakan untuk menyimpan kumpulan data, 3 lainnya adalah Tuple , Set , dan Dictionary , yang semuanya memiliki kualitas dan penggunaan yang berbeda.
Daftar dibuat menggunakan tanda kurung siku
Python Collections (Arrays) (Koleksi Python (Array))
Terdapat empat tipe data koleksi dalam bahasa pemrograman Python:

List adalah koleksi yang terurut dan dapat diubah. Memungkinkan adanya anggota duplikat.
Tuple adalah koleksi yang terurut dan tidak dapat diubah. Memungkinkan adanya anggota yang sama.
Set adalah koleksi yang tidak terurut, tidak dapat diubah*, dan tidak terindeks. Tidak ada anggota duplikat.
Kamus adalah koleksi yang terurut** dan dapat diubah. Tidak ada anggota duplikat.
* Item yang sudah ditetapkan tidak dapat diubah, tetapi Anda dapat menghapus dan/atau menambahkan item kapan pun Anda mau.

**Mulai dari Python versi 3.7, kamus (dictionary) diurutkan . Pada Python 3.6 dan versi sebelumnya, kamus tidak diurutkan .**

Saat memilih tipe koleksi, penting untuk memahami properti dari tipe tersebut. Memilih tipe yang tepat untuk kumpulan data tertentu dapat berarti mempertahankan makna, dan dapat berarti peningkatan efisiensi atau keamanan.


### Attribute
null

### Example

**Contoh / Solusi**
Buat Daftar

**Code Snippet 1**
daftar = ["mangga", "jeruk", "anggur"]
print(daftar)

hasil :
['mangga', 'jeruk', 'anggur']

**Code Snippet 2**
daftar = ["kucing", "kelinci", "burung"]
print(daftar)

hasil :
['kucing', 'kelinci', 'burung']

**Code Snippet 3**
daftar = ["merah", "biru", "kuning"]
print(daftar)

hasil :
['merah', 'biru', 'kuning']

**Code Snippet 4**
daftar = ["buku", "pensil", "penghapus"]
print(daftar)

hasil :
['buku', 'pensil', 'penghapus']

**Code Snippet 5**
daftar = ["mawar", "melati", "anggrek"]
print(daftar)

hasil :
['mawar', 'melati', 'anggrek']


**Contoh / Solusi**

**Code Snippet 1**
daftar = ["apel", "pisang", "ceri", "apel", "ceri"]
print(daftar)

hasil :
['apel', 'pisang', 'ceri', 'apel', 'ceri']

**Code Snippet 2**
daftar = ["mangga", "jeruk", "anggur", "mangga", "jeruk"]
print(daftar)

hasil :
['mangga', 'jeruk', 'anggur', 'mangga', 'jeruk']

**Code Snippet 3**
daftar = ["mawar", "melati", "anggrek", "mawar", "melati"]
print(daftar)

hasil :
['mawar', 'melati', 'anggrek', 'mawar', 'melati']

**Code Snippet 4**
daftar = ["merah", "biru", "kuning", "merah", "kuning"]
print(daftar)

hasil :
['merah', 'biru', 'kuning', 'merah', 'kuning']

**Code Snippet 5**
daftar = ["buku", "pensil", "penghapus", "buku", "pensil"]
print(daftar)

hasil :
['buku', 'pensil', 'penghapus', 'buku', 'pensil']

List Length (Panjang Daftar)
Menentukan berapa banyak item yang dimiliki sebuah daftar, gunakan len()fungsi berikut
**Contoh / Solusi**

**Code Snippet 1**
daftar = ["apel", "pisang", "ceri"]
print(len(daftar))

hasil :
3

**Code Snippet 2**
daftar = ["mangga", "jeruk", "anggur", "pepaya"]
print(len(daftar))

hasil :
4

**Code Snippet 3**
daftar = ["mawar", "melati"]
print(len(daftar))

hasil :
2

**Code Snippet 4**
daftar = ["buku", "pensil", "penghapus", "penggaris", "spidol"]
print(len(daftar))

hasil :
5

**Code Snippet 5**
daftar = ["kucing", "kelinci", "burung"]
print(len(daftar))

hasil :
3

List Items - Data Types (Daftar Item - Tipe Data)
Item dalam daftar dapat berupa tipe data apa pun
**Contoh / Solusi**
Tipe data string, int, dan boolean

**Code Snippet 1**
list1 = ["apel", "mangga", "jeruk"]
list2 = [2, 4, 6, 8, 10]
list3 = [True, False, True]

print(list1)
print(list2)
print(list3)

hasil :
['apel', 'mangga', 'jeruk']
[2, 4, 6, 8, 10]
[True, False, True]

**Code Snippet 2**
list1 = ["buku", "pensil", "penghapus"]
list2 = [1, 3, 5, 7, 9]
list3 = [False, True, False]

print(list1)
print(list2)
print(list3)

hasil :
['buku', 'pensil', 'penghapus']
[1, 3, 5, 7, 9]
[False, True, False]

**Code Snippet 3**
list1 = ["mawar", "melati", "anggrek"]
list2 = [10, 20, 30, 40, 50]
list3 = [True, True, False]

print(list1)
print(list2)
print(list3)

hasil :
['mawar', 'melati', 'anggrek']
[10, 20, 30, 40, 50]
[True, True, False]
Daftar yang berisi nilai string, bilangan bulat, dan boolean

**Code Snippet 4**
list1 = ["apel", 25, True, 30, "merah"]

print(list1)

hasil :
['apel', 25, True, 30, 'merah']

**Code Snippet 5**
list1 = ["buku", 12, False, 50, "biru"]

print(list1)

hasil :
['buku', 12, False, 50, 'biru']
type() (type())
Dari sudut pandang Python, list didefinisikan sebagai objek dengan tipe data 'list'
**Contoh / Solusi**

**Code Snippet 1**
daftar = ["apel", "pisang", "ceri"]

print(type(daftar))

hasil :
<class 'list'>
**Code Snippet 2**
daftar = ["mangga", "jeruk", "anggur"]

print(type(daftar))

hasil :
<class 'list'>
**Code Snippet 3**
daftar = ["buku", "pensil", "penghapus"]

print(type(daftar))

hasil :
<class 'list'>
**Code Snippet 4**
daftar = ["mawar", "melati", "anggrek"]

print(type(daftar))

hasil :
<class 'list'>
**Code Snippet 5**
daftar = ["kucing", "kelinci", "burung"]

print(type(daftar))

hasil :
<class 'list'>

The list() Constructor (Konstruktor list())
Kita juga dapat menggunakan konstruktor list() saat membuat daftar baru.
**Contoh / Solusi**
Menggunakan list()konstruktor untuk membuat List

**Code Snippet 1**
daftar = list(("apel", "pisang", "ceri"))
print(daftar)

hasil :
['apel', 'pisang', 'ceri']

**Code Snippet 2**
daftar = list(("mangga", "jeruk", "anggur"))
print(daftar)

hasil :
['mangga', 'jeruk', 'anggur']

**Code Snippet 3**
daftar = list(("buku", "pensil", "penghapus"))
print(daftar)

hasil :
['buku', 'pensil', 'penghapus']

**Code Snippet 4**
daftar = list(("mawar", "melati", "anggrek"))
print(daftar)

hasil :
['mawar', 'melati', 'anggrek']

**Code Snippet 5**
daftar = list(("kucing", "kelinci", "burung"))
print(daftar)

hasil :
['kucing', 'kelinci', 'burung']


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
