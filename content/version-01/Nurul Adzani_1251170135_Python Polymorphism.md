---
date: 2026-12-27T14:00:00+07:00
title: "Python Polymorphism"
group: "Python"
sorts: 153
terms: "Programing"
owner: Nurul Adzani
description: "Polymorphism adalah nama fungsi atau method yang sama berperilaku berbeda pada objek atau class yang berbeda"
---

## General

Kata *polymorphism* berarti "banyak bentuk". Dalam pemrograman, ini merujuk pada method, fungsi, atau operator dengan nama yang sama yang dapat dijalankan pada banyak objek atau class.

- **Function polymorphism:** fungsi seperti `len()` bekerja pada string, tuple, dan dictionary, tetapi yang dihitung menyesuaikan tipe datanya.
- **Class polymorphism:** beberapa class memiliki nama method yang sama, sehingga bisa dipanggil dengan cara yang sama.
- **Inheritance class polymorphism:** child class mewarisi method dari parent class dan boleh *override* (menimpa) dengan isi sendiri.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Materi konsep OOP |
| Keyword/sintaks | `len()`, method bernama sama, override |
| Istilah | override = menimpa method milik parent di child class |

## Example

### code snipet 1

**Function polymorphism: `len()` pada string**

```python
kata = "Python"

print(len(kata))
```

Output:

```
6
```

Menghitung jumlah karakter ("Python" = 6 huruf).

### code snipet 2

**Function polymorphism: `len()` pada tuple**

```python
buah = ("apel", "jeruk", "mangga", "pisang")

print(len(buah))
```

Output:

```
4
```

Menghitung jumlah item dalam tuple.

### code snipet 3

**Function polymorphism: `len()` pada dictionary**

```python
siswa = {
  "nama": "Budi",
  "umur": 17,
  "kelas": "XII",
  "hobi": "Futsal"
}

print(len(siswa))
```

Output:

```
4
```

Menghitung jumlah pasangan key/value.

### code snipet 4

**Class polymorphism**

```python
class Kucing:
  def __init__(self, nama):
    self.nama = nama

  def suara(self):
    print(self.nama, "berkata: Meong")

class Ayam:
  def __init__(self, nama):
    self.nama = nama

  def suara(self):
    print(self.nama, "berkata: Kukuruyuk")

class Sapi:
  def __init__(self, nama):
    self.nama = nama

  def suara(self):
    print(self.nama, "berkata: Moo")

kucing1 = Kucing("Tom")
ayam1 = Ayam("Jago")
sapi1 = Sapi("Bela")

for hewan in (kucing1, ayam1, sapi1):
  hewan.suara()
```

Output:

```
Tom berkata: Meong
Jago berkata: Kukuruyuk
Bela berkata: Moo
```

Satu perintah `hewan.suara()` di dalam loop menghasilkan suara berbeda untuk tiap objek.

### code snipet 5

**Inheritance class polymorphism**

```python
class Hewan:
  def __init__(self, nama):
    self.nama = nama

  def suara(self):
    print("...")

class Kucing(Hewan):
  def suara(self):
    print("Meong")

class Anjing(Hewan):
  def suara(self):
    print("Guk guk")

class Ikan(Hewan):
  pass

kucing1 = Kucing("Tom")
anjing1 = Anjing("Rex")
ikan1 = Ikan("Nemo")

for h in (kucing1, anjing1, ikan1):
  print(h.nama)
  h.suara()
```

Output:

```
Tom
Meong
Rex
Guk guk
Nemo
...
```

`Kucing` dan `Anjing` meng-override `suara()`. `Ikan` tidak meng-override, jadi memakai `suara()` milik `Hewan` (`...`).

## Security and Privacy

- Python memakai *duck typing*: objek apa pun yang punya method bernama sama akan diterima. Python tidak memeriksa tipe sebelum memanggil method.
- Jika objek berasal dari sumber tidak tepercaya (misalnya plugin atau data hasil deserialisasi), method-nya bisa menjalankan kode apa pun. Validasi asal objek, atau cek tipe dengan `isinstance()` bila perlu.
- Contoh pada dokumen ini tidak memproses data pribadi.

## Technical Summary

- Pemilihan method dilakukan saat program berjalan (*dynamic dispatch*): Python memanggil method sesuai class objek yang sebenarnya.
- `len()` bekerja pada banyak tipe data bawaan, tetapi yang dihitung berbeda tergantung tipenya.
- Pada pewarisan, method di child class menimpa method dengan nama sama di parent class (*override*). Jika child tidak mendefinisikannya, method parent dipakai.

## Spesifications

- Bahasa: Python 3.
- Contoh 1 sampai 3 memakai fungsi bawaan `len()`. Contoh 4 dan 5 memakai class dan perulangan `for`.
- Contoh 5 memakai 1 parent class (`Hewan`) dan 3 child class.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Sintaks class standar, jalan di semua versi Python 3 |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Editor (VS Code, IDLE, editor online W3Schools) | Didukung | Hanya butuh interpreter Python |
| Bahasa OOP lain (Java, C++) | Konsep serupa | Konsepnya sama, sintaksnya berbeda |

## Reference

- W3Schools. (2026). *Python polymorphism*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_polymorphism.asp
- W3Schools. (2026). *Python inheritance*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_inheritance.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
