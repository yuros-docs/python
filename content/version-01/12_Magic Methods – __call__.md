---
date: 2026-12-28T09:00:00+07:00
title: "Magic Methods – __call__"
group: Python
sorts: 12
terms: "Python, Magic Methods, __call__"
owner: "Nadine Aryani Sastra"
description: "Dokumentasi Python __call__() Method yang memungkinkan objek dipanggil seperti sebuah fungsi menggunakan sintaks object()."
---

# Magic Methods – __call__

## General

`__call__()` merupakan salah satu Magic Method dalam Python yang memungkinkan sebuah objek dipanggil seperti sebuah fungsi menggunakan sintaks `object()`.

Dengan mendefinisikan method `__call__()`, sebuah objek dapat menjalankan instruksi tertentu ketika dipanggil menggunakan tanda kurung `()`.

Pada contoh W3Schools, method ini digunakan untuk membuat objek `ClickCounter` yang dapat menghitung jumlah klik setiap kali objek tersebut dipanggil.

Berbeda dengan fungsi biasa, objek dapat menyimpan dan mengingat kondisi atau nilainya sendiri di antara setiap pemanggilan.

## Attribute

- **Nama method:** `__call__()`
- **Kategori:** Magic Methods atau Dunder Methods.
- **Fungsi:** Memungkinkan objek dipanggil seperti fungsi.
- **Sintaks:** `object()`.
- **Parameter:** `self`, yang mengacu pada objek saat ini.
- **Atribut contoh:** `clicks`, digunakan untuk menyimpan jumlah pemanggilan.
- **Operasi:** Menambahkan nilai `clicks` sebanyak 1 setiap kali objek dipanggil.
- **Hasil:** Mengembalikan jumlah pemanggilan objek.

## Example

### 1. Contoh penggunaan `__call__()`

Berikut contoh kode dari W3Schools untuk membuat objek `ClickCounter` yang dapat dipanggil seperti fungsi dan menghitung jumlah pemanggilan.

```python
class ClickCounter:
    def __init__(self):
        self.clicks = 0

    def __call__(self):
        self.clicks += 1
        return self.clicks

button_clicks = ClickCounter()

print(button_clicks())
print(button_clicks())
print(button_clicks())
```

**Output:**

```text
1
2
3
```
### 2. Contoh penggunaan `__call__()`

class Greeting:
    def __init__(self, nama):
        self.nama = nama

    def __call__(self):
        return f"Halo, {self.nama}!"

sapa = Greeting("Nadine")

print(sapa())

Halo, Nadine!

### 3. Contoh penggunaan `__call__()`

class Persegi:
    def __init__(self, sisi):
        self.sisi = sisi

    def __call__(self):
        return self.sisi * self.sisi

persegi = Persegi(5)

print(persegi())

output:25

### 4. Contoh penggunaan `__call__()`

class Belanja:
    def __init__(self, harga, jumlah):
        self.harga = harga
        self.jumlah = jumlah

    def __call__(self):
        return self.harga * self.jumlah

barang = Belanja(10000, 3)

print(barang())

output: 30000

### 5. Contoh penggunaan `__call__()`

# contoh 1
class Nilai:
    def __init__(self, nilai1, nilai2, nilai3):
        self.nilai1 = nilai1
        self.nilai2 = nilai2
        self.nilai3 = nilai3

    def __call__(self):
        return (self.nilai1 + self.nilai2 + self.nilai3) / 3

siswa = Nilai(80, 90, 85)

print(siswa())

output : 85.0

# contoh 2
class Persegi:
    def __init__(self, sisi):
        self.sisi = sisi

    def __call__(self):
        return self.sisi * self.sisi

persegi = Persegi(5)

print(persegi())

output 
25

# contoh 3

class Belanja:
    def __init__(self, harga, jumlah):
        self.harga = harga
        self.jumlah = jumlah

    def __call__(self):
        return self.harga * self.jumlah

barang 
belanja(10000, 3)

print(barang())

ouput 
30000

# contoh 4 

class Greeting:
    def __init__(self, nama):
        self.nama = nama

    def __call__(self):
        return f"Halo, {self.nama}! Selamat datang."

sapa = Greeting("Nadine")

print(sapa())

output
Halo, Nadine! Selamat datang.

# contoh 5

class Kubus:
    def __init__(self, sisi):
        self.sisi = sisi

    def __call__(self):
        return self.sisi ** 3

kubus = Kubus(4)

print(kubus())

output
64

### 2. Penjelasan Kode

1. `class ClickCounter:` membuat class bernama `ClickCounter`.
2. `def __init__(self):` merupakan method inisialisasi yang dijalankan ketika objek dibuat.
3. `self.clicks = 0` mengatur nilai awal jumlah klik menjadi 0.
4. `def __call__(self):` mendefinisikan Magic Method yang memungkinkan objek dipanggil seperti fungsi.
5. `self.clicks += 1` menambahkan nilai `clicks` sebanyak 1 setiap kali objek dipanggil.
6. `return self.clicks` mengembalikan jumlah klik terbaru.
7. `button_clicks = ClickCounter()` membuat objek dari class `ClickCounter`.
8. `print(button_clicks())` memanggil objek dan menampilkan jumlah pemanggilan.
9. Pemanggilan berikutnya akan menambah jumlah klik menjadi 2, kemudian 3.

### 3. Cara Kerja `__call__()`

Ketika objek `button_clicks` dipanggil menggunakan tanda kurung `()`, Python menjalankan method `__call__()`.

Prosesnya sebagai berikut:

1. Objek `button_clicks` dibuat dengan nilai awal `clicks = 0`.
2. Pemanggilan pertama menjalankan `__call__()`, sehingga nilai `clicks` menjadi 1.
3. Pemanggilan kedua menambah nilai `clicks` menjadi 2.
4. Pemanggilan ketiga menambah nilai `clicks` menjadi 3.
5. Setiap pemanggilan mengembalikan nilai terbaru dari `clicks`.

### 4. Catatan Penting

Pada materi W3Schools dijelaskan bahwa:

- `button_clicks` merupakan sebuah objek, bukan fungsi.
- Method `__call__()` memungkinkan objek digunakan dengan sintaks yang sama seperti pemanggilan fungsi, yaitu `()`.
- Objek dapat mengingat kondisi atau nilainya sendiri di antara setiap pemanggilan.
- Pada contoh, jumlah klik akan terus bertambah setiap kali objek dipanggil.

### 5. Latihan

**Pertanyaan:** What does `__call__()` let you do?

Artinya:

Apa yang dapat dilakukan dengan method `__call__()`?

**Pilihan jawaban:**

1. Call an object like a function, using `object()`.
2. Compare two objects.
3. Delete an object.

**Jawaban:** Nomor 1, yaitu memanggil objek seperti sebuah fungsi menggunakan `object()`.

**Penjelasan:**

`__call__()` memungkinkan objek dipanggil menggunakan tanda kurung `()`, sama seperti ketika kita memanggil sebuah fungsi.

## Security and Privacy

Materi sumber tidak membahas aspek keamanan dan privasi secara khusus. Oleh karena itu, tidak terdapat informasi keamanan atau privasi tambahan yang dapat dijelaskan berdasarkan materi tersebut.

## Technical Summary

- `__call__()` merupakan salah satu Magic Method dalam Python.
- Method ini memungkinkan objek dipanggil seperti fungsi.
- Pemanggilan objek menggunakan sintaks `object()`.
- Pada contoh, class `ClickCounter` digunakan untuk menghitung jumlah pemanggilan objek.
- Atribut `clicks` menyimpan jumlah pemanggilan objek.
- Setiap kali objek dipanggil, nilai `clicks` bertambah 1.
- Objek dapat mempertahankan nilai atau kondisinya di antara setiap pemanggilan.

## Spesifications

| Aspek | Keterangan |
|---|---|
| Nama method | `__call__()` |
| Jenis | Magic Method / Dunder Method |
| Fungsi utama | Memungkinkan objek dipanggil seperti fungsi |
| Sintaks | `object()` |
| Class contoh | `ClickCounter` |
| Atribut | `clicks` |
| Nilai awal | `0` |
| Operasi | Menambahkan nilai `clicks` sebanyak 1 |
| Nilai output | `1`, `2`, `3` |
| Nilai yang dikembalikan | Jumlah pemanggilan objek |

## Compability

Materi sumber tidak mencantumkan versi Python atau informasi kompatibilitas secara khusus. Dengan demikian, versi kompatibilitas tidak ditentukan dalam dokumen ini.

| Aspek | Keterangan |
|---|---|
| Bahasa pemrograman | Python |
| Fitur | Magic Method `__call__()` |
| Kompatibilitas | Python 2 dan Python 3 |
| Jenis pemanggilan | Pemanggilan objek menggunakan tanda kurung `()` |
| Dukungan OOP | Mendukung konsep Object-Oriented Programming (OOP) |
| Ketergantungan | Tidak memerlukan library tambahan |
| Implementasi | Dapat digunakan pada class yang mendefinisikan method `__call__()` |
| Platform | Windows, Linux, dan macOS |
| Interpreter | CPython dan implementasi Python lainnya |

## Reference (APA Style)

- W3Schools. (n.d.). Python Magic Method __call__(). https://www.w3schools.com/python/python_magic_call.asp
