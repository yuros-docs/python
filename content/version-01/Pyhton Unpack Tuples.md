---
date: 2026-12-24T09:00:00+07:00
title: Membongkar Tuple
group: tuple python
sorts: 61
terms: programming
owner: tiara sasa sabilah
description: "membahas cara membongkar isi tuple ke dalam variabel di python"
---
## General
**Unpack Tuples**  
Waktu kita bikin tuple, beberapa nilai dimasukin ke satu variabel, itu namanya *packing*. Nah kalau kebalikannya, isi tuple dikeluarin lagi ke beberapa variabel, itu namanya *unpacking*.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| Packing | Memasukkan beberapa nilai ke dalam satu tuple |
| Unpacking | Memasukkan isi tuple ke beberapa variabel |
| `*` | Menampung sisa item menjadi list |
| `print()` | Menampilkan hasil ke layar |

## Example
### Examples 1: Unpacking Tuple
Tiap isi tuple dimasukin ke variabelnya masing-masing. Jumlah variabelnya harus sama dengan jumlah isinya.

```python
fruits = ("apple", "banana", "cherry")
(green, yellow, red) = fruits

print(green)
print(yellow)
print(red)
```

**Example 1.1**

```python
siswa = ("Andi", 17, "XI")
nama, umur, kelas = siswa
print(nama, umur, kelas)
```

**Example 1.2**

```python
titik = (10, 20)
x, y = titik
print(x + y)
```

**Example 1.3**

```python
warna = ("merah", "hijau", "biru")
a, b, c = warna
print(c, b, a)
```

**Example 1.4**

```python
a, b = (1, 2)
a, b = b, a  # tukar nilai
print(a, b)
```

**Example 1.5**

```python
tanggal = (28, 12, 2026)
hari, bulan, tahun = tanggal
print(f"{hari}/{bulan}/{tahun}")
```

### Examples 2: Asterisk (*) di Akhir
Kalau variabelnya lebih sedikit dari isinya, tambahin `*` di salah satu variabel. Sisanya bakal ditampung jadi list.

```python
fruits = ("apple", "banana", "cherry", "strawberry", "raspberry")
(green, yellow, *red) = fruits

print(green)
print(yellow)
print(red)
```

**Example 2.1**

```python
angka = (1, 2, 3, 4, 5)
satu, *sisa = angka
print(sisa)
```

**Example 2.2**

```python
hewan = ("kucing", "ikan", "burung")
favorit, *lainnya = hewan
print(favorit, lainnya)
```

**Example 2.3**

```python
data = ("Budi", "Bogor", 80, 90)
nama, kota, *nilai = data
print(nama, kota, nilai)
```

**Example 2.4**

```python
antrian = ("A", "B", "C", "D")
pertama, kedua, *menunggu = antrian
print(menunggu)
```

**Example 2.5**

```python
x = (1, 2)
a, b, *c = x
print(c)  # list kosong: []
```

### Examples 3: Asterisk (*) di Tengah atau Awal
Kalau `*` ditaruh di tengah atau di awal, variabel itu ngambil isinya sampai sisanya pas buat variabel setelahnya.

```python
fruits = ("apple", "mango", "papaya", "pineapple", "cherry")
(green, *tropic, red) = fruits

print(green)
print(tropic)
print(red)
```

**Example 3.1**

```python
angka = (1, 2, 3, 4, 5)
awal, *tengah, akhir = angka
print(tengah)
```

**Example 3.2**

```python
nilai = (60, 70, 80, 90)
*sebelumnya, terakhir = nilai
print(sebelumnya, terakhir)
```

**Example 3.3**

```python
kata = ("saya", "sedang", "belajar", "Python")
subjek, *isi, objek = kata
print(subjek, objek)
```

**Example 3.4**

```python
huruf = ("a", "b", "c", "d", "e")
*depan, x, y = huruf
print(depan, x, y)
```

**Example 3.5**

```python
data = ("ID01", "Sari", "Depok", "aktif")
kode, *info, status = data
print(kode, info, status)
```

## Security and Privacy
Tidak ada dampak khusus sih, cuma hati-hati kalau nampilin tuple yang isinya data pribadi.

## Technical Summary
Unpacking itu ngambil isi tuple satu-satu, jadi kompleksitas waktunya O(n). Kalau jumlah variabelnya tidak pas dan tidak pakai `*`, bakal muncul `ValueError`.

## Spesifications
Unpacking pakai `*` ini ngikutin PEP 3132 (Extended Iterable Unpacking).

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |
| Python 2 | Unpacking dengan `*` tidak didukung |

## Reference
W3Schools. (n.d.). *Python - Unpack tuples*. https://www.w3schools.com/python/python_tuples_unpack.asp