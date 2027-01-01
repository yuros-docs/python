---
date: 2026-12-24T09:00:00+07:00
title: menggabungkan tuple
group: tuple python
sorts: 63
terms: programming
owner: tiara sasa sabilah
description: "membahas cara menggabungkan tuple di python"
---
## General
### Join Tuples
Dua tuple atau lebih bisa digabungin pakai `+`. Kalau mau isinya diulang, pakai `*`. Dua-duanya bikin tuple baru, jadi tuple yang lama tidak berubah.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `+` | Menggabungkan tuple |
| `*` | Mengulang isi tuple |
| `print()` | Menampilkan hasil ke layar |

## Example
### Examples 1: Menggabungkan Dua Tuple
Operator `+` dipakai buat gabungin dua tuple atau lebih jadi satu tuple baru.

```python
tuple1 = ("a", "b", "c")
tuple2 = (1, 2, 3)
tuple3 = tuple1 + tuple2
print(tuple3)
```

**Example 1.1**

```python
buah = ("apel", "jeruk")
sayur = ("bayam", "wortel")
print(buah + sayur)
```

**Example 1.2**

```python
ganjil = (1, 3, 5)
genap = (2, 4, 6)
print(ganjil + genap)
```

**Example 1.3**

```python
a = (1,)
b = (2,)
c = (3,)
print(a + b + c)
```

**Example 1.4**

```python
nama = ("Sari",)
data = nama + (17, "XI")
print(data)
```

**Example 1.5**

```python
kosong = ()
isi = ("x", "y")
print(kosong + isi)
```

### Examples 2: Mengalikan Tuple
Operator `*` dipakai buat ngulang isi tuple sebanyak angka yang kita tulis.

```python
fruits = ("apple", "banana", "cherry")
mytuple = fruits * 2
print(mytuple)
```

**Example 2.1**

```python
angka = (1, 2)
print(angka * 3)
```

**Example 2.2**

```python
nol = (0,) * 5
print(nol)
```

**Example 2.3**

```python
salam = ("halo",) * 2
print(salam)
```

**Example 2.4**

```python
pola = ("*", "-") * 4
print("".join(pola))
```

**Example 2.5**

```python
data = ("a",)
print(data * 0)  # hasilnya tuple kosong: ()
```

## Security and Privacy
Tidak ada dampak khusus cuma hati-hati kalau gabungin data pribadi jadi satu tuple terus ditampilin.

## Technical Summary
Kalau gabungin tuple yang isinya n dan m, waktunya O(n + m). Kalau tuple isinya n diulang k kali, waktunya O(n × k).

## Spesifications
`+` sama `*` itu operasi umum buat tipe *sequence* di Python.

## Compability
| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Join tuples*. https://www.w3schools.com/python/python_tuples_join.asp