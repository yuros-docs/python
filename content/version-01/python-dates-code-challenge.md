---
date: 2026-12-28T21:00:00+07:00
title: Python Dates - Code Challenge
group: Python
sorts: 5
terms: programing
owner: Arinil Haq Ahmad
description: Latihan mengolah tanggal di Python.
---

## General

Latihan untuk menguji pemahaman dalam membuat objek tanggal, mengambil bagiannya, dan mengatur tampilannya dengan `strftime()`. Penjelasan lebih lengkap merujuk pada materi Dates.

## Attribute

- `datetime.datetime.now()` mengambil tanggal dan waktu sekarang. Isinya tahun, bulan, hari, jam, menit, detik, dan mikrodetik.
- `datetime.datetime(tahun, bulan, hari)` membuat tanggal tertentu yang dihitung dari tiga nilai tersebut.
- Jam, menit, detik, mikrodetik, dan zona waktu boleh tidak diisi. Nilai bawaannya `0`, sedangkan zona waktu `None`.
- `.year` mengambil tahun.
- `strftime()` mengubah tanggal menjadi teks sesuai kode format.

| Kode | Arti |
|---|---|
| `%a` / `%A` | Nama hari singkat / lengkap |
| `%w` | Hari dalam angka 0–6 (0 = Minggu) |
| `%d` | Tanggal 01–31 |
| `%b` / `%B` | Nama bulan singkat / lengkap |
| `%m` | Bulan dalam angka 01–12 |
| `%y` / `%Y` | Tahun 2 angka / 4 angka |
| `%H` | Jam 00–23 |
| `%I` | Jam 01–12 |
| `%p` | AM atau PM |
| `%M` | Menit 00–59 |
| `%S` | Detik 00–59 |
| `%f` | Mikrodetik 000000–999999 |
| `%z` | Selisih dari UTC |
| `%Z` | Zona waktu |
| `%j` | Hari ke berapa dalam setahun 001–366 |
| `%U` | Minggu ke berapa (minggu dimulai hari Minggu) 00–53 |
| `%W` | Minggu ke berapa (minggu dimulai hari Senin) 00–53 |
| `%c` | Tanggal dan waktu format lokal |
| `%x` / `%X` | Tanggal / waktu format lokal |
| `%C` | Dua angka awal tahun (abad) |
| `%%` | Karakter `%` |
| `%G` | Tahun versi ISO 8601 |
| `%u` | Hari versi ISO 1–7 (1 = Senin) |
| `%V` | Minggu ke berapa versi ISO 01–53 |


## Example

### code snipet 1-Mengambil bulan sekarang
```python
import datetime

x = datetime.datetime.now()
print(x.month)
```

**Penjelasan:** `.month` mengambil angka bulan dari waktu sekarang.

**Contoh output:**
```text
12
```

### code snipet 2-Mengambil tahun dari tanggal tertentu.
```python
import datetime

x = datetime.datetime(2027, 1, 1)
print(x.year)
```

**Penjelasan:** `.year` mengambil bagian tahunnya saja.

**Output:**
```text
2027
```

### code snipet 3-Mengambil nama hari
```python
import datetime

x = datetime.datetime(2027, 1, 1)
print(x.strftime("%A"))
```

**Penjelasan:** 1 Januari 2027 jatuh pada hari Jumat.

**Output:**
```text
Friday
```

### code snipet 4-Menampilkan bulan dalam angka
```python
import datetime

x = datetime.datetime(1988, 7, 12)
print(x.strftime("%m"))
```

**Penjelasan:** `%m` menampilkan bulan dengan dua angka.

**Output:**
```text
07
```

### code snipet 5-Mengatur format tanggal
```python
import datetime

x = datetime.datetime(1988, 12, 12)
print(x.strftime("%Y"))
```

```python
import datetime

x = datetime.datetime(2025, 3, 5)
print(x.strftime("%d-%m-%Y"))
```

**Penjelasan:** Tanggal disusun dengan urutan hari-bulan-tahun.

**Output:**
```text
05-03-2025
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi selagi tidak menyimpan data pribadi di file yang akan dibagikan (seperti tanggal dan tahun lahir).

## Technical Summary

`datetime` menyimpan tahun, bulan, hari, jam, menit, detik, dan mikrodetik. `%m` itu bulan, sedangkan `%M` itu menit.

## Spesifications

Tanggal yang tidak ada, misalnya 30 Februari, akan menimbulkan `ValueError`.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung lewat module `datetime` |
| Database / JSON | Object tanggal biasanya diubah dulu menjadi teks. JSON tidak bisa menerimanya langsung |

## Reference

- W3Schools. (n.d.). *Python Dates*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_datetime.asp
