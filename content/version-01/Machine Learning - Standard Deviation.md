---
date: 2026-12-30T18:47:00+07:00
title: "Machine Learning - Standard Deviation"
group: "Python"
sorts: 460
terms: "programing"
owner: Ahmad Faqih
description: "Pengertian simpangan baku dan varians serta cara menghitungnya dengan NumPy"
---

## General

Simpangan baku (*standard deviation*) adalah angka yang menunjukkan seberapa menyebar nilai-nilai data dari rata-ratanya (*mean*).

- Simpangan baku **rendah**: sebagian besar nilai dekat dengan rata-rata.
- Simpangan baku **tinggi**: nilai menyebar pada rentang yang lebih lebar.

Contoh kecepatan 7 mobil:

| Data | Rata-rata | Simpangan baku |
|---|---|---|
| `[86, 87, 88, 86, 87, 85, 86]` | 86,4 | 0,90 |
| `[32, 111, 138, 28, 59, 77, 97]` | 77,4 | 37,85 |

Varians juga mengukur sebaran data. Simpangan baku adalah akar kuadrat dari varians, dan varians adalah kuadrat dari simpangan baku.

## Attribute

| Istilah | Simbol | Fungsi NumPy |
|---|---|---|
| Rata-rata | μ | `numpy.mean()` |
| Varians | σ² | `numpy.var()` |
| Simpangan baku | σ | `numpy.std()` |

| Parameter | Berlaku untuk | Fungsi | Bawaan |
|---|---|---|---|
| `a` | `var()`, `std()` | Data yang dihitung | Wajib diisi |
| `ddof` | `var()`, `std()` | Pembagi menjadi `N - ddof` | `0` |

Cara menghitung varians untuk `[32, 111, 138, 28, 59, 77, 97]`:

1. Hitung rata-rata: 542 / 7 ≈ 77,4.
2. Kurangi setiap nilai dengan rata-rata.
3. Kuadratkan setiap selisih.
4. Rata-ratakan hasil kuadratnya.

| Nilai | Selisih | Kuadrat selisih |
|---|---|---|
| 32 | -45,4 | 2061,16 |
| 111 | 33,6 | 1128,96 |
| 138 | 60,6 | 3672,36 |
| 28 | -49,4 | 2440,36 |
| 59 | -18,4 | 338,56 |
| 77 | -0,4 | 0,16 |
| 97 | 19,6 | 384,16 |

Jumlah kuadrat selisih ≈ 10025,72, sehingga varians ≈ 10025,72 / 7 ≈ 1432,2 dan simpangan baku ≈ √1432,2 ≈ 37,85.

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: simpangan baku data yang rapat

```python
import numpy

speed = [86, 87, 88, 86, 87, 85, 86]

print(numpy.std(speed))  # sekitar 0.90
```

###  Potongan kode 2: simpangan baku data yang menyebar

```python
import numpy

speed = [32, 111, 138, 28, 59, 77, 97]

print(numpy.std(speed))  # sekitar 37.85
```

###  Potongan kode 3: varians

```python
import numpy

speed = [32, 111, 138, 28, 59, 77, 97]

print(numpy.var(speed))  # sekitar 1432.24
```

###  Potongan kode 4: hubungan varians dan simpangan baku

```python
import numpy

speed = [32, 111, 138, 28, 59, 77, 97]

print(numpy.sqrt(numpy.var(speed)))  # sama dengan numpy.std(speed)
```

###  Potongan kode 5: simpangan baku sampel

```python
import numpy

speed = [32, 111, 138, 28, 59, 77, 97]

print(numpy.std(speed, ddof=1))  # sekitar 40.88
```

## Security and Privacy

- Statistik ringkasan dari kelompok yang sangat kecil masih dapat mengungkap nilai individu.
- Anonimkan data pribadi sebelum dianalisis atau dibagikan.

## Technical Summary

- Secara bawaan NumPy menghitung varians dan simpangan baku **populasi** (dibagi `N`).
- Gunakan `ddof=1` jika data merupakan **sampel** dari populasi yang lebih besar (dibagi `N - 1`).
- Simpangan baku memiliki satuan yang sama dengan data, sedangkan varians bersatuan kuadrat.
- Keduanya peka terhadap pencilan (*outlier*).

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python |
| Pustaka | NumPy |
| Masukan | List Python atau array NumPy |
| Keluaran | Angka, atau array jika parameter `axis` digunakan |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Menyediakan `var()` dan `std()` |
| pandas | Ya | `Series.std()` dan `Series.var()` memakai `ddof=1` secara bawaan |
| Modul `statistics` | Ya | `pstdev()` untuk populasi, `stdev()` untuk sampel |
| Jupyter Notebook | Ya | Kode dapat dijalankan di notebook |

## Reference

- NumPy Developers. (t.t.). *numpy.std*. NumPy. Diakses 30 Desember 2026, dari https://numpy.org/doc/stable/reference/generated/numpy.std.html
- NumPy Developers. (t.t.). *numpy.var*. NumPy. Diakses 30 Desember 2026, dari https://numpy.org/doc/stable/reference/generated/numpy.var.html
- W3Schools. (t.t.). *Machine learning - Standard deviation*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/python_ml_standard_deviation.asp
