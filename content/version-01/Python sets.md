---
date: 2026-12-24T09:00:00+07:00
title: mengakses item set
group: python sets
sorts: 68
terms: programming
owner: tiara sasa sabilah
description: "membahas cara mengakses item set di python"
---
## General

### Access Set Items
Isi set tidak bisa diambil pakai indeks atau key. Jadi caranya pakai perulangan `for`, atau dicek dulu ada atau tidaknya pakai `in` sama `not in`.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Membaca item satu per satu |
| `in` | Mengecek item ada di dalam set |
| `not in` | Mengecek item tidak ada di dalam set |

## Example
### Example 1: Loop Item Set
Isi set tidak bisa diambil pakai indeks, tapi bisa dibaca satu-satu pakai `for`.

```python
thisset = {"apple", "banana", "cherry"}
for x in thisset:
    print(x)
```

**Example 1.1**

```python
for a in {1, 2, 3}:
    print(a)
```

**Example 1.2**

```python
for h in {"kucing", "ikan"}:
    print("Hewan:", h)
```

**Example 1.3**

```python
for n in {10, 20}:
    print(n * 2)
```

**Example 1.4**

```python
total = 0
for n in {5, 15, 25}:
    total += n
print(total)
```

**Example 1.5**

```python
for k in sorted({"c", "a", "b"}):
    print(k)  # tampil berurutan
```

### Example 2: Cek Item dengan in
`in` hasilnya `True` kalau nilainya ada di dalam set.

```python
thisset = {"apple", "banana", "cherry"}
print("banana" in thisset)
```

**Example 2.1**

```python
print(2 in {1, 2, 3})
```

**Example 2.2**

```python
print("apel" in {"jeruk", "melon"})
```

**Example 2.3**

```python
hari = {"Sabtu", "Minggu"}
if "Minggu" in hari:
    print("Libur")
```

**Example 2.4**

```python
vokal = {"a", "i", "u", "e", "o"}
print("b" in vokal)
```

**Example 2.5**

```python
nama = {"Andi", "Sari"}
cari = "Sari"
print(cari in nama)
```

### Example 3: Cek Item dengan not in
`not in` hasilnya `True` kalau nilainya tidak ada di dalam set.

```python
thisset = {"apple", "banana", "cherry"}
print("banana" not in thisset)
```

**Example 3.1**

```python
print(5 not in {1, 2, 3})
```

**Example 3.2**

```python
print("kopi" not in {"teh", "kopi"})
```

**Example 3.3**

```python
daftar = {"Andi"}
if "Budi" not in daftar:
    print("Budi belum terdaftar")
```

**Example 3.4**

```python
angka = {2, 4, 6}
print(3 not in angka)
```

**Example 3.5**

```python
warna = {"merah"}
print("Merah" not in warna)  # huruf besar kecil dibedakan
```

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
Kalau baca semua isi set pakai perulangan waktunya O(n), tapi kalau cuma ngecek pakai `in` rata-rata O(1).

## Spesifications
`in` sama `not in` itu operator buat ngecek keanggotaan di Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Access set items*. https://www.w3schools.com/python/python_sets_access.asp
