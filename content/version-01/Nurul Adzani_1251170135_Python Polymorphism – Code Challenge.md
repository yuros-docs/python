---
date: 2026-12-27T14:00:00+07:00
title: "Python Polymorphism – Code Challenge"
group: "Python"
sorts: 154
terms: "Programing"
owner: Nurul Adzani
description: "Tantangan kode polymorphism di Python: class Cat dan Fox dengan method sound yang sama tetapi hasil berbeda."
---

## General

Tantangan ini menguji pemahaman **polymorphism**: dua class berbeda memiliki method dengan nama sama (`sound`), tetapi isinya berbeda.

Instruksi:

1. Buat class `Cat` dengan method `sound` yang mencetak "Meow".
2. Buat class `Fox` dengan method `sound` yang mencetak "Wa-pa-pa-pa-pa-pow!".
3. Buat objek `c1 = Cat()` dan `f1 = Fox()`.
4. Panggil `sound()` pada kedua objek.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Code challenge (latihan interaktif) |
| Keyword/sintaks | `class`, `def sound(self)`, pemanggilan method |
| Konsep | nama method sama, perilaku berbeda per class |

## Example

### code snipet 1

**Membuat class `Cat`**

```python
class Cat:
  def sound(self):
    print("Meow")
```

Tidak ada output, karena baru mendefinisikan class.

### code snipet 2

**Membuat class `Fox`**

```python
class Cat:
  def sound(self):
    print("Meow")

class Fox:
  def sound(self):
    print("Wa-pa-pa-pa-pa-pow!")
```

Tidak ada output.

### code snipet 3

**Membuat objek `c1` dan `f1`**

```python
class Cat:
  def sound(self):
    print("Meow")

class Fox:
  def sound(self):
    print("Wa-pa-pa-pa-pa-pow!")

c1 = Cat()
f1 = Fox()
```

Tidak ada output. Objek dibuat, tetapi `sound()` belum dipanggil.

### code snipet 4

**Memanggil `sound()` pada kedua objek**

```python
class Cat:
  def sound(self):
    print("Meow")

class Fox:
  def sound(self):
    print("Wa-pa-pa-pa-pa-pow!")

c1 = Cat()
f1 = Fox()

c1.sound()
f1.sound()
```

Output:

```
Meow
Wa-pa-pa-pa-pa-pow!
```

`sound()` dipanggil satu per satu, hasilnya berbeda untuk tiap objek.

### code snipet 5

**Variasi: memanggil `sound()` lewat loop**

```python
class Cat:
  def sound(self):
    print("Meow")

class Fox:
  def sound(self):
    print("Wa-pa-pa-pa-pa-pow!")

c1 = Cat()
f1 = Fox()

for x in (c1, f1):
  x.sound()
```

Output:

```
Meow
Wa-pa-pa-pa-pa-pow!
```

Satu perintah `x.sound()` di dalam loop menghasilkan suara berbeda untuk tiap objek.

## Security and Privacy

- Tidak ada risiko keamanan khusus pada contoh ini.
- Karena Python memakai *duck typing*, `sound()` dapat dipanggil pada objek apa pun yang memilikinya. Pastikan objek berasal dari sumber yang tepercaya.
- Contoh tidak memproses data pribadi. Hindari memasukkan data pribadi ke editor online.

## Technical Summary

- `Cat` dan `Fox` tidak saling berhubungan (tidak ada pewarisan), tetapi sama-sama punya `sound()`.
- Python memanggil `sound()` milik class dari objek yang dipanggil, bukan berdasarkan nama variabelnya.
- Tanda `self` pada method mengacu pada objek yang memanggilnya.

## Spesifications

- Bahasa: Python 3.
- Struktur program: 2 class dan 2 objek.
- Keluaran akhir: `Meow` lalu `Wa-pa-pa-pa-pa-pow!`.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Sintaks class standar, jalan di semua versi Python 3 |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Editor (VS Code, IDLE, editor online W3Schools) | Didukung | Hanya butuh interpreter Python |
| Bahasa OOP lain (Java, C++) | Konsep serupa | Konsepnya sama, sintaksnya berbeda |

## Reference

- W3Schools. (2026). *Python polymorphism code challenge*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_challenges_polymorphism.asp
- W3Schools. (2026). *Python polymorphism*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_polymorphism.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
