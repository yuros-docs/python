---
date: 2026-12-28T14:00:00+07:00
title: Python Iterators - Code Challenge
group: Python
sorts: 1
terms: programing
owner: Arinil Haq Ahmad
description: Latihan menggunakan iterator di Python.
---

## General
Latihan ini menguji cara memakai iterator: membuatnya dengan `iter()`, mengambil nilai dengan `next()`, dan membuat iterator sendiri dengan `__iter__()` dan `__next__()`. Penjelasan lebih lengkap merujuk pada materi Iterators

## Attribute

| Nama | Fungsi |
|---|---|
| `iter()` | Membuat iterator dari iterable |
| `next()` | Mengambil nilai berikutnya |
| `__iter__()` | Mengembalikan object iterator itu sendiri |
| `__next__()` | Mengembalikan nilai berikutnya |
| `StopIteration` | Tanda bahwa nilai sudah habis |

## Example

### code snipet 1-Mengambil isi tuple satu per satu
```python
mytuple = ("grape", "mango", "banana")
myit = iter(mytuple)
print(next(myit))
print(next(myit))
print(next(myit))
```

**Penjelasan:** Tuple dijadikan iterator, lalu setiap `next()` mengambil satu buah secara berurutan.

**Output:**
```text
grape
mango
banana
```

### code snipet 2-Mengambil huruf dari string
```python
mystr = "melon"
myit = iter(mystr)
print(next(myit))
print(next(myit))
print(next(myit))
```

**Penjelasan:** Menjadikan string sebagai iterator. Yang diambil satu huruf setiap kali.

**Output:**
```text
m
e
l
o
n
```

### code snipet 3-Menampilkan isi iterator dengan for
```python
mytuple = ("apple", "papaya", "orange")
for x in mytuple:
  print(x)
```
**Penjelasan:** `for` mengambil semua isi tanpa perlu menulis `next()`.

**Output:**
```text
apple
papaya
orange
```

### code snipet 4-Membuat iterator sendiri
```python
class MyNumbers:
  def __iter__(self):
    self.a = 15
    return self

  def __next__(self):
    x = self.a
    self.a += 1
    return x

myiter = iter(MyNumbers())
print(next(myiter))
print(next(myiter))
print(next(myiter))
```

**Penjelasan:** Angka dimulai dari 15 dan bertambah 1 setiap `next()` dipanggil.

**Output:**
```text
15
16
17
```

### code snipet 5-Menghentikan iterator dengan StopIteration
```python
class MyNumbers:
  def __iter__(self):
    self.a = 1
    return self

  def __next__(self):
    if self.a <= 5:
      x = self.a
      self.a += 1
      return x
    else:
      raise StopIteration

for x in MyNumbers():
  print(x)
```

**Penjelasan:** Perulangan berhenti setelah angka 5 karena `StopIteration` dijalankan.

**Output:**
```text
1
2
3
4
5
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

Iterator mengambil data satu per satu sampai `StopIteration` muncul. Iterator yang sudah habis tidak bisa diulang dari awal, jadi perlu dibuat lagi.

## Spesifications

Object dapat disebut iterator jika memenuhi *iterator protocol*, yaitu punya `__iter__()` dan `__next__()`.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung, memakai `__next__()` |
| Python 2 | Didukung, tetapi methodnya bernama `next()` |
| JavaScript | Sebagian, memiliki konsep iterator tetapi cara penulisannya berbeda |
| Windows, macOS, Linux | Didukung, cara pakainya sama |
| MicroPython | Didukung, mendukung iterator |

## Reference

- W3Schools. (n.d.). *Python Iterators*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_iterators.asp
