
| Item | Keterangan |
|---|---|
| Date | 2026-12-28T09:00:00+07:00 |
| Title | Python Magic Methods (__call__) |
| Group | python |
| Sorts | 12 |
| Terms | programing |
| Owner | Nadine Aryani Sastra |
| Description | Penjelasan magic method __call__() dalam Python yang memungkinkan objek dipanggil seperti fungsi menggunakan sintaks object(). |

# Python Magic Methods

## General

**Magic methods** (disebut juga *special methods* atau *dunder methods*) adalah method khusus dalam Python yang namanya diawali dan diakhiri dengan dua garis bawah (`__`). Salah satu contohnya adalah `__call__()`.

Method `__call__()` memungkinkan sebuah objek dipanggil seperti fungsi menggunakan tanda kurung `()`.

Berbeda dengan fungsi biasa, objek yang memiliki method `__call__()` dapat menyimpan dan mempertahankan kondisi atau nilainya sendiri di antara setiap pemanggilan.

| Kode yang ditulis | Method yang dijalankan Python |
|---|---|
| `ClickCounter()` | `__init__()` |
| `button_clicks()` | `__call__()` |
| `button_clicks()` berulang kali | `__call__()` dijalankan setiap pemanggilan |

## Attribute

| Nama | Jenis | Keterangan |
|---|---|---|
| `ClickCounter` | Class | Cetakan untuk membuat objek penghitung klik |
| `self` | Parameter | Merujuk pada objek itu sendiri |
| `clicks` | Instance attribute | Menyimpan jumlah pemanggilan objek |
| `__init__(self)` | Magic method | Menginisialisasi nilai awal objek |
| `__call__(self)` | Magic method | Memungkinkan objek dipanggil seperti fungsi |
| `self.clicks = 0` | Instance attribute | Mengatur nilai awal jumlah klik menjadi 0 |
| `self.clicks += 1` | Operasi | Menambahkan jumlah klik sebanyak 1 |
| `return self.clicks` | Return statement | Mengembalikan jumlah pemanggilan objek |
| `button_clicks` | Object | Instance dari class `ClickCounter` |

## Example

Solusi lengkap untuk penggunaan Magic Method `__call__()`:

```python
# Create the ClickCounter class
class ClickCounter:
    def __init__(self):
        self.clicks = 0

    def __call__(self):
        self.clicks += 1
        return self.clicks


# Create an object
button_clicks = ClickCounter()

# Call the object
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

### Code Snippet 1: Membuat class `ClickCounter`

```python
class ClickCounter:
    def __init__(self):
        self.clicks = 0
```

### Code Snippet 2: Method `__call__()`

```python
class ClickCounter:
    def __init__(self):
        self.clicks = 0

    def __call__(self):
        self.clicks += 1
        return self.clicks


button_clicks = ClickCounter()

print(button_clicks())
```

**Output:**

```text
1
```

### Code Snippet 3: Contoh class `Greeting`

```python
class Greeting:
    def __init__(self, nama):
        self.nama = nama

    def __call__(self):
        return f"Halo, {self.nama}!"

sapa = Greeting("Nadine")

print(sapa())
```

**Output:**

```text
Halo, Nadine!
```

### Code Snippet 4: Contoh class `Persegi`

```python
class Persegi:
    def __init__(self, sisi):
        self.sisi = sisi

    def __call__(self):
        return self.sisi * self.sisi


persegi = Persegi(5)

print(persegi())
```

**Output:**

```text
25
```

### Code Snippet 5: Contoh class `Belanja`

```python
class Belanja:
    def __init__(self, harga, jumlah):
        self.harga = harga
        self.jumlah = jumlah

    def __call__(self):
        return self.harga * self.jumlah


barang = Belanja(10000, 3)

print(barang())
```

**Output:**

```text
30000
```
### Penjelasan Kode

1. `class ClickCounter:` membuat class bernama `ClickCounter`.
2. `def __init__(self):` merupakan method inisialisasi yang dijalankan ketika objek dibuat.
3. `self.clicks = 0` mengatur nilai awal jumlah klik menjadi 0.
4. `def __call__(self):` mendefinisikan magic method yang memungkinkan objek dipanggil seperti fungsi.
5. `self.clicks += 1` menambahkan nilai `clicks` sebanyak 1 setiap kali objek dipanggil.
6. `return self.clicks` mengembalikan jumlah klik terbaru.
7. `button_clicks = ClickCounter()` membuat objek dari class `ClickCounter`.
8. `print(button_clicks())` memanggil objek dan menampilkan jumlah pemanggilan.
9. Pemanggilan berikutnya akan menambah jumlah klik menjadi 2, kemudian 3.

### Cara Kerja `__call__()`

Ketika objek dipanggil menggunakan tanda kurung `()`, Python akan menjalankan method `__call__()`.

Prosesnya sebagai berikut:

1. Objek `button_clicks` dibuat dengan nilai awal `clicks = 0`.
2. Pemanggilan pertama menjalankan `__call__()`, sehingga nilai `clicks` menjadi 1.
3. Pemanggilan kedua menambah nilai `clicks` menjadi 2.
4. Pemanggilan ketiga menambah nilai `clicks` menjadi 3.
5. Setiap pemanggilan mengembalikan nilai terbaru dari `clicks`.

### Catatan Penting

- `button_clicks` merupakan sebuah objek, bukan fungsi biasa.
- Method `__call__()` memungkinkan objek digunakan dengan sintaks pemanggilan fungsi, yaitu `()`.
- Objek dapat menyimpan kondisi atau nilainya sendiri di antara setiap pemanggilan.
- Method `__call__()` dapat menerima parameter tambahan selain `self` jika diperlukan.
- Nilai yang dikembalikan oleh `__call__()` bergantung pada perintah `return` yang ditentukan dalam class.

### Latihan

**Pertanyaan:** What does `__call__()` let you do?

Artinya: Apa yang dapat dilakukan dengan method `__call__()`?

**Pilihan jawaban:**

1. Call an object like a function, using `object()`.
2. Compare two objects.
3. Delete an object.

**Jawaban:** Nomor 1, yaitu memanggil objek seperti sebuah fungsi menggunakan `object()`.

**Penjelasan:**

`__call__()` memungkinkan objek dipanggil menggunakan tanda kurung `()`, sama seperti ketika kita memanggil sebuah fungsi.

## Security and Privacy

- Hindari menyimpan informasi sensitif seperti password, token, atau data pribadi dalam atribut objek yang dapat diakses melalui proses pemanggilan.
- Lakukan validasi terhadap parameter yang diterima oleh `__call__()` untuk menghindari input yang tidak sesuai.
- Hindari menjalankan perintah berbahaya atau input yang tidak tepercaya di dalam method `__call__()`.
- Pastikan objek hanya menjalankan operasi sesuai dengan tujuan dan fungsi class yang dibuat.

## Technical Summary

1. `__call__()` merupakan salah satu Magic Method dalam Python.
2. Method ini memungkinkan sebuah objek dipanggil seperti fungsi.
3. Pemanggilan objek menggunakan sintaks `object()`.
4. `__init__()` digunakan untuk menginisialisasi objek ketika dibuat.
5. `__call__()` dijalankan setiap kali objek dipanggil menggunakan tanda kurung.
6. Objek dapat mempertahankan nilai atau kondisinya di antara setiap pemanggilan.
7. Pada contoh `ClickCounter`, atribut `clicks` bertambah 1 setiap kali objek dipanggil.

## Spesifications

| Item | Spesifikasi |
|---|---|
| Bahasa | Python 3 |
| Paradigma | Object-Oriented Programming |
| Jenis method | Magic Method / Dunder Method |
| Method utama | `__call__()` |
| Class contoh | `ClickCounter`, `Greeting`, `Persegi`, `Belanja`, `Nilai`, `Kubus` |
| Versi minimum untuk contoh | Python 3.6 (karena penggunaan f-string) |
| Dependensi eksternal | Tidak ada |

## Compability

| Teknologi | Kompatibel | Keterangan |
|---|---|---|
| Python 3.6 ke atas | Ya | Semua contoh dapat dijalankan |
| Python 3.0 sampai 3.5 | Sebagian | `__call__()` didukung, tetapi f-string belum tersedia |
| Python 2.7 | Sebagian | Magic Method `__call__()` didukung, tetapi f-string tidak tersedia |
| VS Code | Ya | Memerlukan Python terpasang; ekstensi Python disarankan |
| Jupyter Notebook | Ya | Dapat dijalankan menggunakan kernel Python yang sesuai |

## Reference

- W3Schools. (n.d.). *Python magic method __call__()*. https://www.w3schools.com/python/python_magic_call.asp

