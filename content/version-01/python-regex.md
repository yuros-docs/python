---
date: 2026-12-27 16:00:00 +0700
title: Python RegEx
group: Python
sorts: 10
terms: programing
owner: Arinil Haq Ahmad
description: Cara mencari, memecah, dan mengganti teks memakai pola.
---

## General

RegEx (Regular Expression) adalah susunan karakter yang membentuk pola pencarian. Dipakai untuk mengecek, mencari, memecah, atau mengganti teks.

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

### code snipet 1-Mengecek awal dan akhir teks
```python
import re

txt = "Saya bermain di taman"
x = re.search("^Saya.*taman$", txt)
print(x)
```

**Penjelasan:** `^` dan `$` mengecek teks harus diawali "Saya" dan diakhiri "taman". Hasilnya Match object.

**Output:**
```text
<re.Match object; span=(0, 19), match='Saya bermain di taman'>
```

### code snipet 2-Mencari semua yang cocok
```python
import re

txt = "Saya bermain di taman"
x = re.findall("ai", txt)
print(x)
```
**Penjelasan:** Semua potongan "ai" dikumpulkan dalam list.

**Output:**
```text
['ai']
```

### code snipet 3-Melihat hasil Match object.
```python
import re

txt = "Saya bermain di taman"
x = re.search("bermain", txt)
print(x.span())
print(x.group())
```

**Penjelasan:** `span()` menunjukkan posisi kata, `group()` menampilkan kata yang cocok.

**Output:**
```text
(5, 9)
bermain
```

### code snipet 4-Memecah teks
```python
import re

txt = "Saya bermain di taman"
x = re.split(r"\s", txt)
print(x)
```

**Penjelasan:** Teks dipecah di setiap spasi.

**Output:**
```text
['Saya', 'bermain', 'di', 'taman']
```

### code snipet 5-Mengganti teks
```python
import re

txt = "Saya bermain di taman"
x = re.sub(r"\s", "9", txt)
print(x)
```

**Penjelasan:** Setiap spasi diganti dengan tanda `-`.

**Output:**
```text
Saya-bermain-di-taman
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

`search()` menghasilkan `None` kalau tidak ketemu, jadi cek terlebih dahulu sebelum memakai `.group()`.

## Spesifications

Tulis pola dengan `r` di depan agar tanda `\` tidak salah dibaca.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung lewat module bawaan `re` |
| JavaScript | Punya RegEx juga, tapi sebagian aturannya berbeda |
| Editor teks seperti VS Code | Sebagian, bisa mencari dengan RegEx, aturannya tidak persis sama |
| Windows, macOS, Linux | Didukung, cara pakainya sama |

## Reference

- W3Schools. (n.d.). *Python RegEx*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_regex.asp
