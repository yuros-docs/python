---
date: 2026-12-28T21:00:00+07:00
title: Python RegEx - Code Challenge
group: Python
sorts: 11
terms: programing
owner: Arinil Haq Ahmad
description: Latihan memakai RegEx di Python.
---

## General

Latihan ini menguji cara membuat pola dan memakai fungsi dari module `re`. Penjelasan lebih lengkap merujuk pada materi Regular Expression.

## Attribute

| Nama | Fungsi |
|---|---|
| `findall()` | Mengembalikan list berisi semua yang cocok, sesuai urutan ditemukan |
| `search()` | Mencari di seluruh teks dan mengembalikan Match object untuk kecocokan pertama saja |
| `split()` | Memecah teks di setiap bagian yang cocok |
| `sub()` | Mengganti bagian yang cocok dengan teks lain |

### Match object

Object berisi informasi hasil pencarian:
- `.span()` posisi awal dan akhir kecocokan.
- `.start()` posisi awalnya saja.
- `.string` teks yang dicari.
- `.group()` bagian teks yang cocok.

### Metacharacter (karakter bermakna khusus)

| Simbol | Arti |
|---|---|
| `[]` | Kumpulan karakter |
| `\` | Penanda urutan khusus, atau membuat simbol khusus menjadi karakter biasa |
| `.` | Karakter apa saja kecuali baris baru |
| `^` | Diawali dengan |
| `$` | Diakhiri dengan |
| `*` | Muncul 0 kali atau lebih |
| `+` | Muncul 1 kali atau lebih |
| `?` | Muncul 0 atau 1 kali |
| `{}` | Muncul sebanyak jumlah yang ditentukan |
| `\|` | Pilihan "atau" |
| `()` | Mengelompokkan dan menangkap |

### Urutan khusus

| Simbol | Arti |
|---|---|
| `\A` | Berada di awal teks |
| `\Z` | Berada di akhir teks |
| `\b` | Berada di awal atau akhir kata |
| `\B` | Bukan di awal (atau akhir) kata |
| `\d` / `\D` | Angka / bukan angka |
| `\s` / `\S` | Spasi kosong (termasuk tab dan baris baru) / bukan |
| `\w` / `\W` | Huruf, angka, atau `_` / selain itu |

### Set (isi kurung siku)

| Set | Cocok dengan |
|---|---|
| `[arn]` | Salah satu dari a, r, atau n |
| `[a-n]` | Huruf kecil dari a sampai n |
| `[^arn]` | Karakter apa saja selain a, r, n |
| `[0123]` | Salah satu dari 0, 1, 2, 3 |
| `[0-9]` | Satu angka 0–9 |
| `[0-5][0-9]` | Dua angka dari 00 sampai 59 |
| `[a-zA-Z]` | Huruf kecil atau besar |
| `[+]` | Tanda `+` biasa. Di dalam set, `+ * . \| () $ {}` tidak bermakna khusus |

### Flags (pengaturan tambahan)

| Flag | Singkatan | Fungsi |
|---|---|---|
| `re.ASCII` | `re.A` | Hanya mencocokkan karakter ASCII |
| `re.DEBUG` | | Menampilkan informasi debug |
| `re.DOTALL` | `re.S` | `.` juga cocok dengan baris baru |
| `re.IGNORECASE` | `re.I` | Huruf besar dan kecil dianggap sama |
| `re.MULTILINE` | `re.M` | `^` dan `$` berlaku di tiap baris |
| `re.NOFLAG` | | Tanpa flag |
| `re.UNICODE` | `re.U` | Mencocokkan Unicode (sudah bawaan di Python 3) |
| `re.VERBOSE` | `re.X` | Pola boleh diberi spasi dan komentar agar mudah dibaca |

## Example

### code snipet 1-Membatasi pemecahan teks
```python
import re

txt = "Saya bermain di taman"
x = re.split(r"\s", txt, maxsplit=1)
print(x)
```

**Penjelasan:** `maxsplit=1` membuat teks hanya dipecah di spasi pertama.

**Output:**
```text
['Saya', 'bermain di taman']
```

### code snipet 2-Mencari teks yang tidak ada
```python
import re

txt = "Saya bermain di taman"
x = re.findall("pantai", txt)
print(x)
```

**Penjelasan:** Kata "pantai" tidak ada, jadi outputnya kosong.

**Output:**
```text
[]
```

### code snipet 3-Melihat posisi kata
```python
import re

txt = "Saya bermain di taman"
x = re.search(r"\bt\w+", txt)
print(x.span())
```

**Penjelasan:** Menampilkan posisi awal dan akhir kata berawalan huruf t.

**Output:**
```text
(16, 21)
```

### code snipet 4-Melihat teks asal
```python
import re

txt = "Kami pergi ke pasar"
x = re.search(r"\bp\w+", txt)
print(x.string)
```

**Penjelasan:** `.string` menampilkan seluruh teks yang dicari.

**Output:**
```text
Kami pergi ke pasar
```

### code snipet 5-Mengambil kata yang cocok
```python
import re

txt = "Ibu membeli pisang"
x = re.search(r"\bp\w+", txt)
print(x.group())
```

**Penjelasan:** `.group()` hanya menampilkan kata berawalan huruf p.

**Output:**
```text
pisang
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

`findall()` menghasilkan list kosong kalau tidak ada yang cocok.

## Spesifications

Gunakan `maxsplit=` untuk membatasi pemecahan dan `count=` untuk membatasi penggantian.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung lewat module bawaan `re` |
| JavaScript | Punya RegEx juga, tapi sebagian aturannya berbeda |
| Editor teks seperti VS Code | Sebagian, bisa mencari dengan RegEx, aturannya tidak persis sama |
| Windows, macOS, Linux | Didukung, cara pakainya sama |

## Reference

- W3Schools. (n.d.). *Python RegEx*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_regex.asp
