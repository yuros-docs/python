---
date: 2026-12-28 16:00:00 +0700
title: Python RegEx - Code Challenge
group: Python
sorts: 11
terms: programing
owner: Arinil Haq Ahmad
description: Latihan memakai RegEx di Python.
---

## General

Latihan ini menguji cara membuat pola dan memakai fungsi dari module `re`. Penjelasan lebih lengkap merujuk pada materi Regular Expression.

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
