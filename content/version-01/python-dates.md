---
date: 2026-12-28 16:00:00 +0700
title: Python Dates
group: Python
sorts: 4
terms: programing
owner: Arinil Haq Ahmad
description: Mengenal cara mengambil waktu sekarang, membuat tanggal sendiri, dan mengatur tampilannya di Python.
---

## General

Python tidak memiliki tipe data khusus tanggal yang langsung bisa dipakai. Maka dari itu diperlukan `import datetime` untuk mengolah tanggal sebagai objek.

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

### code snipet 1-Mengambil waktu sekarang
```python
import datetime

x = datetime.datetime.now()
print(x)
```

**Penjelasan:** `now()` mengambil tanggal dan jam saat program dijalankan.

**Contoh output:**
```text
2026-12-28 09:08:29.123456
```

### code snipet 2-Mengambil tahun dan nama hari
```python
import datetime

x = datetime.datetime.now()

print(x.year)
print(x.strftime("%A"))
```

**Penjelasan:** `.year` mengambil tahun, `%A` menampilkan nama hari dalam bahasa Inggris.

**Contoh output:**
```text
2026
Monday
```

### code snipet 3-Membuat tanggal sendiri
```python
import datetime

x = datetime.datetime(1945, 8, 17)

print(x)
```

**Penjelasan:** Tanggal dibuat dengan urutan tahun, bulan, hari. Jamnya akan otomatis 00:00:00.

**Output:**
```text
1945-08-17 00:00:00
```

### code snipet 4-Menampilkan nama bulan
```python
import datetime

x = datetime.datetime(1928, 10, 28)

print(x.strftime("%B"))
```

**Penjelasan:** `%B` menampilkan nama bulan lengkap.

**Output:**
```text
October
```

### code snipet 5-Menampilkan jam dan menit
```python
import datetime

x = datetime.datetime(2026, 8, 17, 9, 30)

print(x.strftime("%H:%M"))
```

**Penjelasan:** `%H` untuk jam dan `%M` untuk menit.

**Output:**
```text
09:30
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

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
