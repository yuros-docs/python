---
date: 2026-12-27T14:00:00+07:00
title: "Python Inner Classes"
group: "Python"
sorts: 157
terms: "Programing"
owner: Nurul Adzani
description: "Inner class adalah class yang didefinisikan di dalam class lain untuk mengelompokkan class pembantu."
---

## General

**Inner class** adalah class yang didefinisikan di dalam class lain. Berguna untuk mengelompokkan class yang hanya dipakai di satu tempat, sehingga kode lebih rapi.

- Inner class diakses lewat objek outer class: `outer.Inner()`.
- Inner class **tidak otomatis** mengenal instance outer class. Jika perlu, kirim instance outer sebagai parameter.
- Cocok untuk class pembantu, dan satu class boleh punya lebih dari satu inner class.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Materi konsep OOP |
| Keyword/sintaks | `class` di dalam `class`, `outer.Inner()` |
| Istilah | outer class = class luar; inner class = class dalam |

## Example

### code snipet 1

**Membuat inner class**

```python
class Sekolah:
  def __init__(self):
    self.nama = "SMA Harapan"

  class Kelas:
    def __init__(self):
      self.nama = "XII IPA"

    def info(self):
      print("Ini inner class Kelas")

sekolah = Sekolah()
print(sekolah.nama)
```

Output:

```
SMA Harapan
```

`Kelas` didefinisikan di dalam `Sekolah`. Di sini yang dicetak baru atribut milik outer class.

### code snipet 2

**Mengakses inner class dari luar**

```python
class Sekolah:
  def __init__(self):
    self.nama = "SMA Harapan"

  class Kelas:
    def __init__(self):
      self.nama = "XII IPA"

    def info(self):
      print("Ini inner class Kelas")

sekolah = Sekolah()
kelas = sekolah.Kelas()
kelas.info()
```

Output:

```
Ini inner class Kelas
```

Buat objek outer (`sekolah`) dulu, lalu objek inner lewat `sekolah.Kelas()`.

### code snipet 3

**Mengakses outer class dari inner class**

```python
class Sekolah:
  def __init__(self):
    self.nama = "SMA Harapan"

  class Kelas:
    def __init__(self, sekolah):
      self.sekolah = sekolah

    def info(self):
      print(f"Kelas ini ada di {self.sekolah.nama}")

sekolah = Sekolah()
kelas = sekolah.Kelas(sekolah)
kelas.info()
```

Output:

```
Kelas ini ada di SMA Harapan
```

Instance outer (`sekolah`) dikirim sebagai parameter supaya inner class bisa memakai datanya.

### code snipet 4

**Contoh praktis (class pembantu)**

```python
class Laptop:
  def __init__(self, merek):
    self.merek = merek
    self.baterai = self.Baterai()

  class Baterai:
    def __init__(self):
      self.persen = 100

    def pakai(self):
      self.persen -= 20
      print("Baterai terpakai 20%")

  def cek(self):
    print(f"{self.merek}: baterai {self.baterai.persen}%")

laptop = Laptop("Asus")
laptop.cek()
laptop.baterai.pakai()
laptop.cek()
```

Output:

```
Asus: baterai 100%
Baterai terpakai 20%
Asus: baterai 80%
```

`Baterai` hanya relevan untuk `Laptop`, jadi cocok dijadikan inner class.

### code snipet 5

**Banyak inner class**

```python
class Restoran:
  def __init__(self):
    self.koki = self.Koki()
    self.pelayan = self.Pelayan()

  class Koki:
    def kerja(self):
      print("Memasak makanan...")

  class Pelayan:
    def kerja(self):
      print("Mengantar pesanan...")

restoran = Restoran()
restoran.koki.kerja()
restoran.pelayan.kerja()
```

Output:

```
Memasak makanan...
Mengantar pesanan...
```

Satu class (`Restoran`) punya dua inner class (`Koki` dan `Pelayan`) yang sama-sama punya method `kerja()`.

## Security and Privacy

- Inner class tidak menambah proteksi. Inner class bukan *private*: siapa pun tetap bisa mengaksesnya lewat `Sekolah.Kelas`. Jangan menganggapnya tersembunyi.
- Mengirim instance outer ke inner class berarti inner class bisa membaca dan mengubah data outer. Kirim hanya yang diperlukan.
- Contoh memakai data fiktif dan tidak memproses data pribadi.

## Technical Summary

- Inner class didefinisikan di dalam *body* outer class, sejajar dengan method-nya, dan menjadi atribut dari outer class.
- Inner class tidak otomatis punya akses ke instance outer, karena merupakan class biasa yang kebetulan berada di dalam class lain.
- Objek inner dapat dibuat di `__init__` outer (`self.Baterai()`), sehingga menjadi atribut objek outer.

## Spesifications

- Bahasa: Python 3. Contoh 3 dan 4 memakai f-string.
- Contoh 4 memperlihatkan pola outer class yang memiliki objek inner class sebagai atribut.
- Contoh 5 memperlihatkan satu outer class dengan dua inner class.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 ke atas | Didukung | Contoh 3 dan 4 memakai f-string |
| Python 3 (sebelum 3 ke atas) | Sebagian | Inner class tetap bisa dipakai, tetapi f-string tidak tersedia |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Bahasa OOP lain (Java) | Konsep serupa | Java juga mengenal nested/inner class dengan aturan akses berbeda |

## Reference

- W3Schools. (2026). *Python inner classes*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_class_inner.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
