---
date: 2026-12-24T09:00:00+07:00
title: metode tuple
group: tuple python
sorts: 64
terms: programming
owner: tiara sasa sabilah
description: "membahas metode bawaan tuple di python"
---
## General

### Tuple Methods
Tuple punya dua metode bawaan yang bisa kita pakai, yaitu `count()` sama `index()`.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `count()` | Menghitung jumlah kemunculan suatu nilai |
| `index()` | Mencari posisi pertama suatu nilai |

## Example
### Examples 1: count()
`count()` dipakai buat ngitung suatu nilai muncul berapa kali di dalam tuple.

```python
thistuple = (1, 3, 7, 8, 7, 5, 4, 6, 8, 5)
x = thistuple.count(5)
print(x)
```

**Example 1.1**

```python
buah = ("apel", "jeruk", "apel")
print(buah.count("apel"))
```

**Example 1.2**

```python
nilai = (80, 90, 80, 80)
print(nilai.count(80))
```

**Example 1.3**

```python
huruf = tuple("banana")
print(huruf.count("a"))
```

**Example 1.4**

```python
jawaban = (True, False, True)
print(jawaban.count(True))
```

**Example 1.5**

```python
warna = ("merah", "biru")
print(warna.count("hijau"))  # tidak ada, hasilnya 0
```

### Examples 2: index()
`index()` dipakai buat nyari posisi pertama suatu nilai. Indeksnya mulai dari 0.

```python
thistuple = (1, 3, 7, 8, 7, 5, 4, 6, 8, 5)
x = thistuple.index(8)
print(x)
```

**Example 2.1**

```python
hari = ("Senin", "Selasa", "Rabu")
print(hari.index("Rabu"))
```

**Example 2.2**

```python
angka = (10, 20, 10, 20)
print(angka.index(20))
```

**Example 2.3**

```python
angka = (10, 20, 10, 20)
print(angka.index(10, 1))  # mulai cari dari indeks 1
```

**Example 2.4**

```python
nama = ("Andi", "Budi", "Citra")
posisi = nama.index("Budi")
print("Budi ada di urutan", posisi + 1)
```

**Example 2.5**

```python
kota = ("Bogor", "Depok")
if "Bekasi" in kota:
    print(kota.index("Bekasi"))
else:
    print("Tidak ditemukan")
```

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
`count()` sama `index()` ngecek isi tuple satu-satu, jadi kompleksitas waktunya O(n). Jika nilai yang dicari pakai `index()` tidak ada, bakal muncul `ValueError`.

## Spesifications
`count()` sama `index()` itu operasi umum buat tipe *sequence* di Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Tuple methods*. https://www.w3schools.com/python/python_tuples_methods.asp
