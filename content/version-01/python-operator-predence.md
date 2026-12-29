## Python Operator Precedence (Prioritas Operator Python)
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
Operator Precedence (Prioritas Operator)
Prioritas operator menjelaskan urutan pelaksanaan operasi.
Precedence Order (Urutan Prioritas)
Urutan prioritas dijelaskan dalam tabel di bawah ini, dimulai dengan prioritas tertinggi di bagian atas
| Operator                                                | Deskripsi                                                    |
| :------------------------------------------------------ | :------------------------------------------------------------ |
| `()`                                                    | Tanda kurung                                                  |
| `**`                                                    | Perpangkatan                                                  |
| `+x` `-x` `~x`                                          | Plus unary, minus unary, dan NOT bitwise                      |
| `*` `/` `//` `%`                                        | Perkalian, pembagian, pembagian bulat, dan modulus             |
| `+` `-`                                                 | Penjumlahan dan pengurangan                                   |
| `<<` `>>`                                               | Pergeseran bit ke kiri dan ke kanan                           |
| `&`                                                     | AND bitwise                                                   |
| `^`                                                     | XOR bitwise                                                   |
| `\|`                                                    | OR bitwise                                                    |
| `==` `!=` `>` `>=` `<` `<=` `is` `is not` `in` `not in` | Operator perbandingan, identitas, dan keanggotaan             |
| `not`                                                   | NOT logika                                                    |
| `and`                                                   | AND logika                                                    |
| `or`                                                    | OR logika                                                     |

Left-to-Right Evaluation(Evaluasi Kiri-ke-Kanan)
Jika dua operator memiliki prioritas yang sama, ekspresi dievaluasi dari kiri ke kanan.

### Attribute
null

### Example
**Contoh / Solusi**
Tanda kurung memiliki prioritas tertinggi, artinya ekspresi di dalam tanda kurung harus dievaluasi terlebih dahulu:

**Code Snippet 1**
print((6 + 3) - (6 + 3))
hasil : 0

**Code Snippet 2**
print((4 + 3) - (9 + 3))
hasil : -5

**Code Snippet 3**
print((5 + 2) - (5 + 1))
hasil : 1
Perkalian *memiliki prioritas lebih tinggi daripada penjumlahan +, dan oleh karena itu perkalian dievaluasi sebelum penjumlahan

**Code Snippet 4**
print(100 + 5 * 3)
hasil : 115

**Code Snippet 5**
print(200 + 9 * 2)
hasil : 218


**Contoh / Solusi**
Penjumlahan +dan pengurangan -memiliki prioritas yang sama, oleh karena itu kita mengevaluasi ekspresi dari kiri ke kanan
**Code Snippet 1**

print(6 + 3 - 4 + 2)

hasil :
7

**Code Snippet 2**
print(8 + 5 - 6 + 4)

hasil :
11

**Code Snippet 3**
print(10 + 2 - 5 + 3)

hasil :
10

**Code Snippet 4**
print(7 + 6 - 3 + 5)

hasil :
15

**Code Snippet 5**
print(9 + 4 - 8 + 2)

hasil :
7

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