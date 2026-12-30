---
date: 2026-12-28T21:00:00+07:00
title: Python Math - Code Challenge
group: Python
sorts: 7
terms: programing
owner: Arinil Haq Ahmad
description: Latihan memakai fungsi matematika di Python.
---

## General

Latihan memilih dan memakai fungsi matematika. Penjelasan lebih lengkap merujuk pada materi Math.

## Attribute

| Nama | Fungsi |
|---|---|
| `min()` / `max()` | Mencari nilai terkecil / terbesar |
| `abs()` | mengubah angka menjadi nilai positifnya (nilai mutlak) |
| `pow()` | Menghitung x pangkat y |
| `math.sqrt()` | Menghitung akar kuadrat |
| `math.ceil()` / `math.floor()` | Bulatkan ke atas / ke bawah |
| `math.pi` | Berisi nilai pi (3.14...) |

## Example

### code snipet 1-Menghitung nilai mutlak
```python
print(abs(-5))
```

**Penjelasan:** Nilai mutlak dari -5 adalah 5.

**Output:**
```text
5
```

### code snipet 2-Mencari nilai tertinggi
```python
print(max(10, 30, 20))
```

**Penjelasan:** Dari 10, 30, 20, yang paling besar adalah 30.

**Output:**
```text
30
```

### code snipet 3-Menghitung pangkat
```python
print(pow(3, 2))
```

**Penjelasan:** 3 pangkat 2 sama dengan 9.

**Output:**
```text
9
```

### code snipet 4-Menghitung akar kuadrat.
```python
import math

print(math.sqrt(49))
```

**Penjelasan:** Akar kuadrat dari 49 adalah 7.

**Output:**
```text
7.0
```

### code snipet 5-Membulatkan ke atas
```python
import math

print(math.ceil(2.8))
```

**Penjelasan:** 2.8 dibulatkan ke atas menjadi 3.

**Output:**
```text
3
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

`min()`, `max()`, `abs()`, dan `pow()` tidak perlu `import`. Sedangkan fungsi yang diawali `math.` perlu `import math`.

## Spesifications

`math.sqrt()` akan error jika angkanya negatif.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung |
| Python 2 | Didukung, tetapi `ceil()` dan `floor()` menghasilkan angka desimal |
| MicroPython | Tersedia, tergantung perangkatnya |
| Windows, macOS, Linux | Didukung, cara pakainya sama |

## Reference

- W3Schools. (n.d.). *Python Math*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_math.asp
