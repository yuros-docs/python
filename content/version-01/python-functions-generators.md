---
date: 2026-12-29T09:00:00+07:00
title: "Functions–Generators"
group: "Python"
sorts: 8
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Menghasilkan nilai satu per satu dengan generator"
---

---

# Functions – Generators

## General
*Generator* itu fungsi yang pakai `yield`. Nilainya diberikan satu per satu, fungsinya berhenti sebentar lalu lanjut lagi. Hemat memori karena tidak menyimpan semua nilai sekaligus.

## Contoh 1: yield dasar
```python
def angka():
    yield 1
    yield 2
    yield 3

for x in angka():
    print(x)
```

## Contoh 2: Pakai next()
```python
def huruf():
    yield "A"
    yield "B"

g = huruf()
print(next(g))
print(next(g))
# next(g) sekali lagi akan memunculkan StopIteration
```

## Contoh 3: Hitung sampai n
```python
def sampai(n):
    i = 1
    while i <= n:
        yield i
        i += 1

print(list(sampai(5)))
```

## Contoh 4: Generator expression
```python
kuadrat = (x * x for x in range(5))
print(sum(kuadrat))  # 30
```

## Contoh 5: send() dan close()
```python
def penerima():
    while True:
        pesan = yield
        print("Diterima:", pesan)

g = penerima()
next(g)
g.send("halo")
g.close()
## Attribute
| Atribut | Keterangan |
|---|---|
| `yield` | Memberikan nilai lalu menjeda fungsi |
| `next()` | Meminta nilai berikutnya |
| `send()` | Mengirim nilai ke generator |
| `close()` | Menghentikan generator |

## Example

### code snipet 1

yield dasar

Setiap `yield` memberikan satu nilai ke perulangan.

```python
def angka():
    yield 1
    yield 2
    yield 3

for x in angka():
    print(x)
```

### code snipet 2

Pakai next()

`next()` melanjutkan fungsi sampai `yield` berikutnya.

```python
def huruf():
    yield "A"
    yield "B"

g = huruf()
print(next(g))
print(next(g))
# next(g) sekali lagi akan memunculkan StopIteration
```

### code snipet 3

Hitung sampai n

Nilai dibuat satu per satu selama `i` belum melewati `n`.

```python
def sampai(n):
    i = 1
    while i <= n:
        yield i
        i += 1

print(list(sampai(5)))
```

### code snipet 4

Generator expression

Bentuknya mirip list comprehension, tetapi memakai tanda kurung.

```python
kuadrat = (x * x for x in range(5))
print(sum(kuadrat))  # 30
```

### code snipet 5

send() dan close()

`send()` mengirim data ke dalam generator, `close()` menghentikannya.

```python
def penerima():
    while True:
        pesan = yield
        print("Diterima:", pesan)

g = penerima()
next(g)
g.send("halo")
g.close()
```

## Security and Privacy
Tutup generator yang memegang file atau koneksi. Batasi data dari generator tak terbatas sebelum diubah menjadi list.

## Technical Summary
Generator menyimpan posisi eksekusinya dan hanya dapat dilalui satu kali.

## Spesifications
Fungsi yang mengandung `yield` menghasilkan objek generator yang memenuhi protokol iterator.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| Generator | 2.3 | Diperkenalkan opsional di 2.2 |
| Generator expression | 2.4 | PEP 289 |
| send() dan close() | 2.5 | PEP 342 |
| yield from | 3.3 | PEP 380 |

## Reference
https://www.w3schools.com/python/default.asp
