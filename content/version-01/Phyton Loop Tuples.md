---
date: 2026-12-24T09:00:00+07:00
title: perulangan tuple
group: tuple python
sorts: 62
terms: programming
owner: tiara sasa sabilah
description: "membahas cara melakukan perulangan pada tuple di python"
---
## General
### Loop Tuples
Loop atau perulangan itu dipakai buat ngambil isi tuple satu-satu. Caranya bisa pakai `for`, pakai nomor indeks, atau pakai `while`.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Mengulang untuk setiap item |
| `while` | Mengulang selama kondisinya benar |
| `range()` | Membuat deretan angka |
| `len()` | Menghitung jumlah item |

## Example
### Examples 1: Loop dengan for
Isi tuple bisa dibaca satu-satu pakai `for`.

```python
thistuple = ("apple", "banana", "cherry")
for x in thistuple:
    print(x)
```

**Example 1.1**

```python
buah = ("apel", "mangga")
for b in buah:
    print("Saya suka", b)
```

**Example 1.2**

```python
angka = (1, 2, 3)
for a in angka:
    print(a * 2)
```

**Example 1.3**

```python
harga = (5000, 7000, 3000)
total = 0
for h in harga:
    total += h
print(total)
```

**Example 1.4**

```python
nilai = (60, 85, 90)
for n in nilai:
    if n >= 75:
        print(n, "lulus")
```

**Example 1.5**

```python
siswa = (("Andi", 80), ("Sari", 90))
for nama, skor in siswa:
    print(nama, skor)
```

### Examples 2: Loop Lewat Nomor Indeks
`range()` sama `len()` dipakai barengan kalau kita butuh nomor urut isinya.

```python
thistuple = ("apple", "banana", "cherry")
for i in range(len(thistuple)):
    print(thistuple[i])
```

**Example 2.1**

```python
hari = ("Senin", "Selasa")
for i in range(len(hari)):
    print(i, hari[i])
```

**Example 2.2**

```python
hewan = ("kucing", "ikan")
for i in range(len(hewan)):
    print(i + 1, hewan[i])
```

**Example 2.3**

```python
angka = (10, 20, 30, 40)
for i in range(0, len(angka), 2):
    print(angka[i])
```

**Example 2.4**

```python
huruf = ("a", "b", "c")
for i in range(len(huruf) - 1, -1, -1):
    print(huruf[i])
```

**Example 2.5**

```python
nama = ("Budi", "Citra")
umur = (16, 17)
for i in range(len(nama)):
    print(nama[i], umur[i])
```

### Examples 3: Loop dengan while
Kalau pakai `while`, indeksnya mulai dari 0 dan harus kita tambah sendiri biar perulangannya bisa berhenti.

```python
thistuple = ("apple", "banana", "cherry")
i = 0
while i < len(thistuple):
    print(thistuple[i])
    i = i + 1
```

**Example 3.1**

```python
angka = (1, 2, 3)
i = 0
while i < len(angka):
    print(angka[i] ** 2)
    i += 1
```

**Example 3.2**

```python
kota = ("Bogor", "Depok")
i = len(kota) - 1
while i >= 0:
    print(kota[i])
    i -= 1
```

**Example 3.3**

```python
nilai = (10, 20, 30)
i = total = 0
while i < len(nilai):
    total += nilai[i]
    i += 1
print(total)
```

**Example 3.4**

```python
data = (5, 8, 0, 9)
i = 0
while i < len(data) and data[i] != 0:
    print(data[i])
    i += 1
```

**Example 3.5**

```python
warna = ("merah", "hijau", "biru", "kuning")
i = 0
while i < len(warna):
    print(warna[i])
    i += 2
```

## Security and Privacy
Tidak ada dampak khusus cuma hati-hati kalau nampilin data pribadi lewat perulangan.

## Technical Summary
Waktu semua isi tuple dibaca, kompleksitas waktunya O(n). Jadi makin banyak isinya, makin lama juga prosesnya.

## Spesifications
Tuple itu *iterable*, jadi bisa langsung dipakai di perulangan `for`.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Loop tuples*. https://www.w3schools.com/python/python_tuples_loop.asp
