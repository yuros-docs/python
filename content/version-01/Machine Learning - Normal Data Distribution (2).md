---
date: 2026-12-30T19:03:00+07:00
title: "Machine Learning - Normal Data Distribution"
group: "Python"
sorts: 461
terms: "programing"
owner: Ahmad Faqih
description: "Pengertian distribusi normal dan cara membuatnya dengan NumPy serta menampilkannya dengan histogram"
---

## General

Pada distribusi normal, nilai-nilai terkumpul di sekitar rata-rata dan makin jarang ketika menjauh darinya. Distribusi ini juga disebut distribusi Gauss, dari nama matematikawan Carl Friedrich Gauss. Bentuk grafiknya menyerupai lonceng, sehingga dikenal sebagai *bell curve*.

Untuk rata-rata 5,0 dan simpangan baku 1,0:

| Rentang | Jarak dari rata-rata | Perkiraan porsi data |
|---|---|---|
| 4,0 sampai 6,0 | 1 simpangan baku | 68% |
| 3,0 sampai 7,0 | 2 simpangan baku | 95% |
| 2,0 sampai 8,0 | 3 simpangan baku | 99,7% |

## Attribute

`numpy.random.normal(loc=0.0, scale=1.0, size=None)`

| Parameter | Fungsi | Bawaan |
|---|---|---|
| `loc` | Rata-rata, yaitu pusat distribusi | `0.0` |
| `scale` | Simpangan baku, yaitu lebar sebaran (tidak boleh negatif) | `1.0` |
| `size` | Jumlah atau bentuk data | Satu nilai |

## Example

Setiap potongan kode dapat dijalankan sendiri. Karena datanya acak, hasilnya berbeda setiap kali dijalankan, kecuali pada potongan kode yang memakai seed.

###  Potongan kode 1: histogram distribusi normal

```python
import numpy
import matplotlib.pyplot as plt

x = numpy.random.normal(5.0, 1.0, 100000)

plt.hist(x, bins=100)
plt.show()
```

###  Potongan kode 2: memeriksa rata-rata dan simpangan baku

```python
import numpy

x = numpy.random.normal(5.0, 1.0, 100000)

print(numpy.mean(x))  # sekitar 5.0
print(numpy.std(x))   # sekitar 1.0
```

###  Potongan kode 3: porsi data dalam 1, 2, dan 3 simpangan baku

```python
import numpy

x = numpy.random.normal(5.0, 1.0, 100000)

for k in (1, 2, 3):
    print(k, numpy.mean(numpy.abs(x - 5.0) <= k))
```

###  Potongan kode 4: membandingkan lebar sebaran

```python
import numpy
import matplotlib.pyplot as plt

rng = numpy.random.default_rng(42)

for scale in (0.5, 1.0, 2.0):
    x = rng.normal(5.0, scale, 100000)
    plt.hist(x, bins=100, alpha=0.5, label=f"simpangan baku {scale}")

plt.legend()
plt.show()
```

###  Potongan kode 5: histogram dengan kurva lonceng

```python
from statistics import NormalDist

import numpy
import matplotlib.pyplot as plt

x = numpy.random.normal(5.0, 1.0, 100000)
teori = NormalDist(5.0, 1.0)
titik = numpy.linspace(1.0, 9.0, 200)

plt.hist(x, bins=100, density=True)
plt.plot(titik, [teori.pdf(t) for t in titik])
plt.show()
```

## Security and Privacy

- Data sintetis dapat dipakai untuk uji coba tanpa memakai data pribadi asli.
- Jangan gunakan `numpy.random` untuk kata sandi, token, atau keperluan keamanan lain. Gunakan modul `secrets`.

## Technical Summary

- Distribusi normal ditentukan oleh dua nilai: rata-rata dan simpangan baku.
- Kurvanya simetris, dengan rata-rata, median, dan modus di titik yang sama.
- Sekitar 32% data berada lebih jauh dari 1 simpangan baku, sehingga nilai seperti itu bukan hal yang langka.
- Tidak semua data nyata berdistribusi normal. Periksa dengan histogram sebelum mengasumsikannya.

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Python |
| Pustaka | NumPy, Matplotlib |
| Jenis distribusi | Normal (Gauss) |
| Keluaran | Array angka desimal dan grafik histogram |

## Compability

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | `random.normal()` atau `default_rng().normal()` |
| Matplotlib | Ya | Menggambar histogram dengan `hist()` |
| Modul `statistics` | Ya | `NormalDist` untuk perhitungan distribusi normal |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.hist*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.hist.html
- NumPy Developers. (t.t.). *numpy.random.normal*. NumPy. Diakses 30 Desember 2026, dari https://numpy.org/doc/stable/reference/random/generated/numpy.random.normal.html
- W3Schools. (t.t.). *Machine learning - Normal data distribution*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/python_ml_normal_data_distribution.asp
