---
date: 2026-12-30T18:59:00+07:00
title: "Machine Learning - Percentiles"
group: "Python"
sorts: 460
terms: "programing"
owner: Ahmad Faqih
description: "Pengertian persentil dan cara menghitungnya dengan NumPy"
---

## General

Persentil (*percentile*) adalah nilai batas yang menunjukkan bahwa sekian persen data berada pada atau di bawah nilai tersebut.

Contoh: usia semua orang yang tinggal di sebuah jalan.

`ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]`

- Persentil ke-75 adalah **43**: sekitar 75% orang berusia 43 tahun atau lebih muda.
- Persentil ke-90 adalah **61**: sekitar 90% orang berusia 61 tahun atau lebih muda.

## Attribute

`numpy.percentile(a, q, method='linear')`

| Parameter | Fungsi | Nilai | Bawaan |
|---|---|---|---|
| `a` | Data yang dihitung | List atau array | Wajib diisi |
| `q` | Persentil yang dicari | Angka atau daftar angka, 0 sampai 100 | Wajib diisi |
| `method` | Cara menentukan nilai jika posisinya di antara dua data | `'linear'`, `'lower'`, `'higher'`, `'nearest'`, `'midpoint'`, dan lainnya | `'linear'` |

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: persentil ke-75

```python
import numpy

ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]

print(numpy.percentile(ages, 75))  # 43.0
```

###  Potongan kode 2: persentil ke-90

```python
import numpy

ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]

print(numpy.percentile(ages, 90))  # 61.0
```

###  Potongan kode 3: beberapa persentil sekaligus

```python
import numpy

ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]

print(numpy.percentile(ages, [25, 50, 75]))  # [11. 31. 43.]
```

###  Potongan kode 4: persentil ke-50 dan median

```python
import numpy

ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]

print(numpy.percentile(ages, 50))  # 31.0
print(numpy.median(ages))  # 31.0
```

###  Potongan kode 5: memilih metode perhitungan

```python
import numpy

ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]

print(numpy.percentile(ages, 33))  # sekitar 21.0
print(numpy.percentile(ages, 33, method='lower'))  # 15
print(numpy.percentile(ages, 33, method='higher'))  # 25
```

## Security and Privacy

- Data usia adalah data pribadi. Anonimkan sebelum dianalisis atau dibagikan.
- Persentil ekstrem, seperti ke-0 atau ke-100, menampilkan nilai asli seseorang.

## Technical Summary

- Persentil ke-50 sama dengan median.
- Persentil ke-25, ke-50, dan ke-75 disebut kuartil.
- Data tidak perlu diurutkan terlebih dahulu.
- Hasil dapat berupa nilai di antara dua data karena NumPy memakai interpolasi linear secara bawaan.

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Python |
| Pustaka | NumPy |
| Rentang `q` | 0 sampai 100 |
| Keluaran | Angka atau array |

## Compability

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | `percentile()`, atau `quantile()` dengan rentang 0 sampai 1 |
| pandas | Ya | `Series.quantile()` memakai rentang 0 sampai 1 |
| Modul `statistics` | Ya | `quantiles()` memakai metode bawaan yang berbeda, sehingga hasilnya bisa berbeda |
| Jupyter Notebook | Ya | Kode dapat dijalankan di notebook |

## Reference

- NumPy Developers. (t.t.). *numpy.percentile*. NumPy. Diakses 30 Desember 2026, dari https://numpy.org/doc/stable/reference/generated/numpy.percentile.html
- W3Schools. (t.t.). *Machine learning - Percentiles*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/python_ml_percentile.asp
