---
date: 2026-12-29T09:00:00+07:00
title: "Range–Latihan Kode"
group: "Python"
sorts: 11
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Latihan kode materi range"
---

---

# Range – Latihan Kode

## General
Latihan ini berisi lima soal beserta jawabannya untuk menguji pemahaman materi.

## Soal 1
Cetak angka 1 sampai 5.

**Jawaban:**
```python
for i in range(1, 6):
    print(i)
```

## Soal 2
Buat list kelipatan 5 dari 5 sampai 50.

**Jawaban:**
```python
print(list(range(5, 51, 5)))
```

## Soal 3
Jumlahkan angka 1 sampai 100.

**Jawaban:**
```python
print(sum(range(1, 101)))  # 5050
```

## Soal 4
Hitung mundur dari 10 ke 1.

**Jawaban:**
```python
print(list(range(10, 0, -1)))
```

## Soal 5
Cek apakah 15 ada di `range(0, 30, 3)`.

**Jawaban:**
```python
print(15 in range(0, 30, 3))  # True

## Attribute
| Atribut | Keterangan |
|---|---|
| `start` | Angka awal, bawaan 0 |
| `stop` | Batas akhir, tidak ikut |
| `step` | Langkah, bawaan 1 |

## Example

### code snipet 1

Cetak angka 1 sampai 5.

Batas akhir ditulis 6 agar 5 ikut tercetak.

```python
for i in range(1, 6):
    print(i)
```

### code snipet 2

Buat list kelipatan 5 dari 5 sampai 50.

Langkah 5 menghasilkan kelipatan lima.

```python
print(list(range(5, 51, 5)))
```

### code snipet 3

Jumlahkan angka 1 sampai 100.

`sum()` menjumlahkan seluruh angka dalam range.

```python
print(sum(range(1, 101)))  # 5050
```

### code snipet 4

Hitung mundur dari 10 ke 1.

Langkah -1 menghitung mundur, dan batas 0 tidak ikut.

```python
print(list(range(10, 0, -1)))
```

### code snipet 5

Cek apakah 15 ada di `range(0, 30, 3)`.

Operator `in` memeriksa apakah suatu angka termasuk dalam range.

```python
print(15 in range(0, 30, 3))  # True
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
