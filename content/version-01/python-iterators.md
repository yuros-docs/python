---
date: 2026-12-29T09:00:00+07:00
title: "Iterators"
group: "Python"
sorts: 14
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Mengambil data satu per satu dengan iterator"
---

---

# Iterators

## General
*Iterator* itu objek yang memberikan item satu per satu. List, tuple, string, set, dan dictionary disebut *iterable*, artinya bisa diambil iteratornya pakai `iter()`. Iterator punya method `__iter__()` dan `__next__()`.

## Contoh 1: Dari tuple
```python
it = iter(("apel", "jeruk"))
print(next(it))
print(next(it))
```

## Contoh 2: Dari string
```python
it = iter("abc")
print(next(it))  # a
```

## Contoh 3: Perulangan for (iterator dipakai otomatis)
```python
for x in [1, 2, 3]:
    print(x)
```

## Contoh 4: Membuat iterator sendiri
```python
class Angka:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        x = self.a
        self.a += 1
        return x

it = iter(Angka())
print(next(it), next(it))  # 1 2
```

## Contoh 5: Menghentikan dengan StopIteration
```python
class Batas:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        if self.a > 3:
            raise StopIteration
        x = self.a
        self.a += 1
        return x

print(list(Batas()))  # [1, 2, 3]
```


## Attribute
| Atribut | Keterangan |
|---|---|
| `iter()` | Membuat iterator dari iterable |
| `next()` | Mengambil item berikutnya |
| `__iter__()` | Mengembalikan iterator |
| `__next__()` | Mengembalikan item berikutnya |
| `StopIteration` | Tanda data habis |

## Example

### code snipet 1

Dari tuple

`iter()` membuat iterator, lalu `next()` mengambil item satu per satu.

```python
it = iter(("apel", "jeruk"))
print(next(it))
print(next(it))
```

### code snipet 2

Dari string

String juga iterable, sehingga hurufnya bisa diambil satu per satu.

```python
it = iter("abc")
print(next(it))  # a
```

### code snipet 3

Perulangan for (iterator dipakai otomatis)

Perulangan `for` memanggil `iter()` dan `next()` secara otomatis.

```python
for x in [1, 2, 3]:
    print(x)
```

### code snipet 4

Membuat iterator sendiri

`__iter__()` menyiapkan nilai awal dan `__next__()` memberikan nilai berikutnya.

```python
class Angka:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        x = self.a
        self.a += 1
        return x

it = iter(Angka())
print(next(it), next(it))  # 1 2
```

### code snipet 5

Menghentikan dengan StopIteration

`StopIteration` memberi tanda bahwa data sudah habis.

```python
class Batas:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        if self.a > 3:
            raise StopIteration
        x = self.a
        self.a += 1
        return x

print(list(Batas()))  # [1, 2, 3]
```

## Security and Privacy
Beri batas pada iterator tak terbatas agar program tidak berjalan terus.

## Technical Summary
Iterator hanya bergerak maju dan akan habis setelah dipakai.

## Spesifications
Protokol iterator terdiri dari method `__iter__()` dan `__next__()`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| Protokol iterator | 2.2 | PEP 234 |
| __next__() | 3.0 | Di Python 2 bernama next() |

## Reference
https://www.w3schools.com/python/default.asp
