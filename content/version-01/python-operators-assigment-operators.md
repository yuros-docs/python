## Python Assignment Operators (Operator Penugasan Python)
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
Assignment Operators (Operator Penugasan)
Operator penugasan digunakan untuk menetapkan nilai ke variabel:
| Operator | Contoh         | Sama dengan       |
| :------- | :------------- | :---------------- |
| =        | x = 5          | x = 5             |
| +=       | x += 3         | x = x + 3         |
| -=       | x -= 3         | x = x - 3         |
| *=       | x *= 3         | x = x * 3         |
| /=       | x /= 3         | x = x / 3         |
| %=       | x %= 3         | x = x % 3         |
| //=      | x //= 3        | x = x // 3        |
| **=      | x **= 3        | x = x ** 3        |
| &=       | x &= 3         | x = x & 3         |
| \|=      | x \|= 3        | x = x \| 3        |
| ^=       | x ^= 3         | x = x ^ 3         |
| >>=      | x >>= 3        | x = x >> 3        |
| <<=      | x <<= 3        | x = x << 3        |
| :=       | print(x := 3)  | x = 3, print(x)   |

2. The Walrus Operator (Operator Walrus)
Python 3.8 memperkenalkan operator := , yang dikenal sebagai "operator walrus". Operator ini menetapkan nilai ke variabel sebagai bagian dari ekspresi yang lebih besar

### Attribute
null

### Example
**Contoh / Solusi**
Variabel count diberi nilai dalam pernyataan if, dan diberi nilai 5

**Code Snippet 1**
angka = [1, 2, 3, 4, 5]

if (jumlah := len(angka)) > 3:
    print(f"Daftar memiliki {jumlah} elemen")

hasil :
Daftar memiliki 5 elemen

**Code Snippet 2**
buah = ["apel", "mangga", "jeruk", "anggur"]

if (jumlah := len(buah)) > 3:
    print(f"Daftar memiliki {jumlah} buah")

hasil :
Daftar memiliki 4 buah

**Code Snippet 3**
hewan = ["kucing", "ayam", "bebek", "sapi", "kuda"]

if (jumlah := len(hewan)) > 3:
    print(f"Daftar memiliki {jumlah} hewan")

hasil :
Daftar memiliki 5 hewan

**Code Snippet 4**
warna = ["merah", "biru", "kuning", "hijau"]

if (jumlah := len(warna)) > 3:
    print(f"Daftar memiliki {jumlah} warna")

hasil :
Daftar memiliki 4 warna
**Code Snippet 5**

buku = ["novel", "komik", "dongeng", "cerpen", "puisi"]

if (jumlah := len(buku)) > 3:
    print(f"Daftar memiliki {jumlah} buku")

hasil :
Daftar memiliki 5 buku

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
