---
date: 2026-12-29T09:00:00+07:00
title: "Range"
group: "Python"
sorts: 10
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: Membuat urutan angka dengan range
---

---

# Range

## General
`range()` membuat urutan angka yang tidak bisa diubah, sering dipakai di perulangan. Bentuknya `range(mulai, berhenti, langkah)`. Angka `berhenti` **tidak ikut**. Kalau `mulai` dan `langkah` tidak diisi, nilainya 0 dan 1.

## Contoh 1: Satu angka
```python
print(list(range(5)))  # [0, 1, 2, 3, 4]
```

## Contoh 2: Mulai dan berhenti
```python
print(list(range(2, 6)))  # [2, 3, 4, 5]
```

## Contoh 3: Dengan langkah
```python
print(list(range(0, 11, 2)))
```

## Contoh 4: Hitung mundur
```python
for i in range(5, 0, -1):
    print(i)
```

## Contoh 5: Index, slicing, cek isi, dan panjang
```python
r = range(0, 20, 2)
print(r[3])     # 6
print(r[:3])    # range(0, 6, 2)
print(8 in r)   # True
print(len(r))   # 10

## Attribute
| Atribut | Keterangan |
|---|---|
| `start` | Angka awal, bawaan 0 |
| `stop` | Batas akhir, tidak ikut |
| `step` | Langkah, bawaan 1 |

## Example

### code snipet 1

Satu angka

Hanya batas akhir yang diisi, jadi urutan mulai dari 0.

```python
print(list(range(5)))  # [0, 1, 2, 3, 4]
```

### code snipet 2

Mulai dan berhenti

Angka awal ikut, angka akhir tidak.

```python
print(list(range(2, 6)))  # [2, 3, 4, 5]
```

### code snipet 3

Dengan langkah

Angka ketiga menentukan jarak antar angka.

```python
print(list(range(0, 11, 2)))
```

### code snipet 4

Hitung mundur

Langkah negatif membuat urutan berjalan mundur.

```python
for i in range(5, 0, -1):
    print(i)
```

### code snipet 5

Index, slicing, cek isi, dan panjang

`range` bisa diakses lewat index, dipotong, diperiksa isinya, dan dihitung panjangnya.

```python
r = range(0, 20, 2)
print(r[3])     # 6
print(r[:3])    # range(0, 6, 2)
print(8 in r)   # True
print(len(r))   # 10
```

## Security and Privacy
Batasi nilai dari pengguna. Mengubah range yang sangat besar menjadi list dapat menghabiskan memori.

## Technical Summary
`range` bersifat immutable, hemat memori, serta mendukung index dan slicing. `step` bernilai 0 menimbulkan `ValueError`.

## Spesifications
Sintaks: `range(stop)` atau `range(start, stop, step)` dengan argument bilangan bulat.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| range hemat memori | 3.0 | Di Python 2 memakai xrange |
| index, count, slicing | 3.2 | Didukung |
| Perbandingan isi dengan == | 3.3 | Didukung |

## Reference
https://www.w3schools.com/python/default.asp
