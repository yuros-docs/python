---
date: 2026-12-28 09:00:00 
title: "Class Methods – Code Challenge"
group: Python
sorts: 3
terms: "programming, Python, Class Methods"
owner: "Nadine Aryani Sastra"
description: "Tantangan meminta pembuatan class `Rectangle` yang menyimpan lebar dan tinggi, memiliki method `area()` untuk menghitung luas, lalu menampilkan luas objek."
---

# Class Methods – Code Challenge

## General

Tantangan meminta pembuatan class `Rectangle` yang menyimpan lebar dan tinggi, memiliki method `area()` untuk menghitung luas, lalu menampilkan luas objek.

Materi lengkap, terjemahan, penjelasan, latihan, tabel, dan pembahasan dari file sumber disertakan pada bagian **Materi Sumber** di bawah.

## Attribute

- `__init__()` menerima `width` dan `height` lalu menyimpannya sebagai properti.
- `area()` merupakan method yang mengembalikan hasil perkalian lebar dan tinggi.
- Objek `r1` dibuat dengan nilai lebar 5 dan tinggi 3.

## Example

Contoh kode yang terdapat pada materi sumber:

```python
# Membuat class Rectangle
class Rectangle:

    # Membuat method untuk menyimpan lebar dan tinggi
    def __init__(self, width, height):
        self.width = width
        self.height = height

    # Membuat method untuk menghitung luas
    def area(self):
        return self.width * self.height


# Membuat objek r1 dengan lebar 5 dan tinggi 3
r1 = Rectangle(5, 3)

# Menampilkan hasil luas persegi panjang
print(r1.area())
```

```python
class Rectangle:
```

```python
def __init__(self, width, height):
    self.width = width
    self.height = height
```

```python
def area(self):
    return self.width * self.height
```

```python
r1 = Rectangle(5, 3)
```

```python
print(r1.area())
```

```text
15
```

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Karena itu, tidak ditambahkan klaim atau panduan keamanan yang tidak tercantum dalam materi.

## Technical Summary

- Bahasa pemrograman: Python.
- Konsep utama: Class Methods.
- Bentuk implementasi: class, object, property, method, dan/atau operasi khusus objek sesuai topik.
- Rincian teknis dan penjelasan kode mengikuti materi sumber.

## Specifications

| Aspek | Keterangan |
|---|---|
| Bahasa | Python |
| Konsep | Class Methods |
| Struktur utama | Class dan method |
| Notasi kode | Sintaks Python |
| Materi acuan | Materi yang disediakan dalam file `pyhton.md` |

## Compatibility

Materi sumber tidak memberikan daftar versi Python, sistem operasi, atau teknologi lain yang diuji kompatibilitasnya. Informasi tersebut tidak dapat dipastikan hanya dari materi yang diberikan.

| Teknologi/lingkungan | Informasi kompatibilitas dalam sumber |
|---|---|
| Versi Python | Tidak disebutkan |
| Windows | Tidak dibahas |
| macOS | Tidak dibahas |
| Linux | Tidak dibahas |
| Editor/IDE | Tidak dibahas |

## Reference

W3Schools. (n.d.). *Python tutorial*. https://www.w3schools.com/python/

File materi yang diberikan pengguna: `pyhton.md` (materi pembelajaran dan terjemahan yang menjadi dasar dokumentasi ini).

---

## Materi Sumber

# MATERI (3) PYTHON CLASS METHODS CODE CHALLENGE
## Latihan: Class Methods (Metode dalam Class)

Materi ini merupakan latihan untuk menguji pemahaman tentang penggunaan class, method, object, dan property dalam bahasa pemrograman Python.

---

# 1. Terjemahan Soal

### Challenge: Class Methods
**Tantangan: Metode dalam Class**

Uji pemahaman kamu tentang class methods dengan menyelesaikan tantangan pemrograman sederhana.

### Instructions (Instruksi)

Di dalam editor, lengkapi langkah-langkah berikut:

1. Buat sebuah class bernama `Rectangle`.
2. Tambahkan method `__init__` dengan parameter `width` dan `height`, kemudian simpan keduanya sebagai properti.
3. Tambahkan method bernama `area` yang mengembalikan hasil perkalian antara lebar dan tinggi.
4. Buat sebuah objek bernama `r1` dengan nilai width 5 dan height 3.
5. Tampilkan luas dari objek `r1`.

---

# 2. Penjelasan Soal

Soal ini meminta kita membuat program untuk menghitung luas persegi panjang menggunakan konsep class dan method pada Python.

Sebelum mengerjakan, pahami beberapa istilah berikut:

| Istilah | Arti |
|---|---|
| `class` | Cetakan atau rancangan untuk membuat objek. |
| `Rectangle` | Nama class yang digunakan untuk membuat persegi panjang. |
| `__init__()` | Method khusus yang dijalankan ketika objek dibuat. |
| `width` | Lebar persegi panjang. |
| `height` | Tinggi persegi panjang. |
| `self.width` | Properti untuk menyimpan nilai lebar objek. |
| `self.height` | Properti untuk menyimpan nilai tinggi objek. |
| `area()` | Method untuk menghitung luas persegi panjang. |
| `r1` | Nama objek yang dibuat dari class Rectangle. |
| `print()` | Perintah untuk menampilkan hasil ke layar. |

---

# 3. Rumus yang Digunakan

Untuk menghitung luas persegi panjang, kita menggunakan rumus:

**Luas = Panjang × Lebar**

Pada soal ini:
- Width (lebar) = 5
- Height (tinggi) = 3

Maka:

Luas = 5 × 3

Luas = 15

Jadi, hasil luas persegi panjang adalah **15**.

---

# 4. Jawaban Kode Python

Berikut kode lengkap untuk menyelesaikan tantangan dari W3Schools:

```python
# Membuat class Rectangle
class Rectangle:

    # Membuat method untuk menyimpan lebar dan tinggi
    def __init__(self, width, height):
        self.width = width
        self.height = height

    # Membuat method untuk menghitung luas
    def area(self):
        return self.width * self.height


# Membuat objek r1 dengan lebar 5 dan tinggi 3
r1 = Rectangle(5, 3)

# Menampilkan hasil luas persegi panjang
print(r1.area())
```

---

# 5. Penjelasan Setiap Baris Kode

### A. Membuat Class

```python
class Rectangle:
```

Artinya kita membuat sebuah class dengan nama `Rectangle`.

Class ini digunakan sebagai cetakan untuk membuat objek persegi panjang.

### B. Membuat Method __init__()

```python
def __init__(self, width, height):
    self.width = width
    self.height = height
```

Penjelasan:
- `__init__()` adalah method khusus yang dijalankan saat objek dibuat.
- `self` menunjukkan objek yang sedang digunakan.
- `width` digunakan untuk menerima nilai lebar.
- `height` digunakan untuk menerima nilai tinggi.
- `self.width = width` menyimpan nilai lebar ke dalam objek.
- `self.height = height` menyimpan nilai tinggi ke dalam objek.

### C. Membuat Method area()

```python
def area(self):
    return self.width * self.height
```

Penjelasan:
- `def area(self):` membuat method bernama area.
- `return` digunakan untuk mengembalikan hasil perhitungan.
- `self.width * self.height` berarti mengalikan lebar dengan tinggi.

Method ini berfungsi untuk menghitung luas persegi panjang.

### D. Membuat Objek

```python
r1 = Rectangle(5, 3)
```

Artinya kita membuat objek bernama `r1` dari class `Rectangle`.

Nilai yang diberikan:
- Width = 5
- Height = 3

Kedua nilai tersebut akan disimpan ke dalam objek `r1`.

### E. Menampilkan Hasil

```python
print(r1.area())
```

Artinya kita memanggil method `area()` milik objek `r1`, kemudian menampilkan hasil perhitungannya menggunakan `print()`.

---

# 6. Hasil Output

Jika program dijalankan, hasilnya adalah:

```text
15
```

Mengapa hasilnya 15?

Karena program melakukan perhitungan:

5 × 3 = 15

Jadi, luas persegi panjang adalah 15 satuan persegi.

---
