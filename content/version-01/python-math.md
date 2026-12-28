---
date: 2026-12-28 16:00:00 +0700
title: Python Math
group: Python
sorts: 6
terms: programing
owner: Arinil Haq Ahmad
description: Penjelasan tentang fungsi matematika  mulai dari mencari nilai terbesar sampai akar kuadrat di Python.
---

## General

Fungsi untuk perhitungan matematika, baik yang bawaan Python maupun dari module `math`.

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

### code snipet 1-Mencari nilai terkecil dan terbesar
```python
x = min(3, 8, 12)
y = max(3, 8, 12)

print(x)
print(y)
```

**Penjelasan:** `min()` mencari angka terkecil dan `max()` yang terbesar.

**Output:**
```text
3
12
```

### code snipet 2-Menghitung nilai positif dan pangkat
```python
print(abs(-7))
print(pow(2, 5))
```

**Penjelasan:** `abs()` membuang tanda minus, sedangkan `pow(2, 5)` artinya 2 pangkat 5.

**Output:**
```text
7
32
```

### code snipet 3-Menghitung akar kuadrat
```python
import math

print(math.sqrt(36))
```

**Penjelasan:** Akar kuadrat dari 36 adalah 6. Hasilnya berupa angka desimal.

**Output:**
```text
6.0
```

### code snipet 4-Membulatkan ke atas dan ke bawah
```python
import math

x = math.ceil(2.7)
y = math.floor(2.7)

print(x)
print(y)
```

**Penjelasan:** `ceil()` membulatkan 2.7 ke atas, `floor()` ke bawah.

**Output:**
```text
3
2
```

### code snipet 5-Memakai nilai pi
```python
import math

x = math.pi

print(x)
```

**Penjelasan:** `math.pi` menyimpan nilai pi.

**Output:**
```text
3.141592653589793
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
