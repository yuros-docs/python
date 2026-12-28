---
date: 2026-12-27T14:00:00+07:00
title: "Python Inheritance – Code Challenge"
group: "Python"
sorts: 1
terms: "Programing"
owner: Nurul Adzani
description: "Tantangan kode inheritance (pewarisan) di Python: membuat class induk Animal dan class anak Dog"
---

## General

Inheritance (pewarisan) adalah cara sebuah class memakai atribut dan method milik class lain tanpa menulis ulang. Class yang mewariskan disebut *parent class* (induk/base class), class yang mewarisi disebut *child class* (anak/derived class).

Tantangan ini menguji pemahaman inheritance lewat soal kecil. <br> Instruksi:

1. Buat class induk `Animal` dengan `__init__` yang menerima `name`.
2. Tambahkan method `speak` yang mencetak nama.
3. Buat class anak `Dog` yang mewarisi `Animal`.
4. Buat objek `d1 = Dog("Rex")`.
5. Panggil `d1.speak()`.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Code challenge (latihan interaktif) |
| Keyword/sintaks | `class Anak(Induk):`, `pass`, `__init__`, `self` |
| Istilah | parent class = base class; child class = derived class |

## Example

### code snipet 1

**Membuat class induk `Animal` dengan `__init__`**

```python
class Animal:
    def __init__(self, name):
        self.name = name
```

Tidak ada output, karena baru mendefinisikan class.

### code snipet 2

**Menambah method `speak`**

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print(self.name)
```

Tidak ada output. Method `speak` baru berjalan saat dipanggil.

### code snipet 3

**Membuat class anak `Dog` yang mewarisi `Animal`**

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print(self.name)

class Dog(Animal):
    pass
```

Tidak ada output. `Dog` sekarang sudah punya semua isi `Animal`.

### code snipet 4

**Membuat objek `d1`**

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print(self.name)

class Dog(Animal):
    pass

d1 = Dog("Rex")
```

Tidak ada output. Objek `d1` dibuat dengan nama "Rex".

### code snipet 5

**Memanggil `d1.speak()`**

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print(self.name)

class Dog(Animal):
    pass

d1 = Dog("Rex")
d1.speak()
```

Output:

```
Rex
```

`Dog` tidak punya `__init__` dan `speak` sendiri, tetapi tetap bisa memakainya karena mewarisi `Animal`.

## Security and Privacy

- Inheritance sendiri tidak memiliki risiko keamanan khusus.
- Child class mewarisi seluruh perilaku parent. Jika parent class berasal dari pustaka atau pihak ketiga yang tidak tepercaya, perilaku di dalamnya ikut diwarisi.
- Override method dapat mengubah perilaku tanpa disadari, jadi periksa method parent sebelum menimpanya.
- Contoh pada dokumen ini tidak memproses data pribadi. Hindari memasukkan data pribadi ke editor online.

## Technical Summary

- Sintaks pewarisan: `class Anak(Induk):`. Nama class induk ditulis di dalam tanda kurung.
- Saat atribut atau method dipanggil, Python mencari di class anak dahulu, lalu ke class induk.
- `pass` dipakai sebagai isi class yang kosong.
- Pada `Dog("Rex")`, `Dog` tidak punya `__init__` sendiri, sehingga `__init__` milik `Animal` yang dijalankan dan menyimpan `name`.

## Spesifications

- Bahasa: Python 3.
- Struktur program: 2 class (`Animal`, `Dog`) dan 1 objek (`d1`).
- Keluaran akhir program lengkap: `Rex`.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Sintaks class standar, jalan di semua versi Python 3 |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Editor (VS Code, IDLE, editor online W3Schools) | Didukung | Hanya butuh interpreter Python |
| Bahasa OOP lain (Java, C++) | Konsep serupa | Konsepnya sama, sintaksnya berbeda |

## Reference

- W3Schools. (1999). *Python inheritance code challenge*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_challenges_inheritance.asp
- W3Schools. (1999). *Python inheritance*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_inheritance.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
