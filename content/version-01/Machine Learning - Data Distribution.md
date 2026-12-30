---
date: 2026-12-30T19:02:00+07:00
title: "Machine Learning - Data Distribution"
group: "Python"
sorts: 461
terms: "programing"
owner: Ahmad Faqih
description: "Cara membuat kumpulan data acak dengan NumPy dan melihat distribusinya lewat histogram"
---

## General

Distribusi data menggambarkan bagaimana nilai-nilai tersebar pada suatu rentang. Data nyata sering berukuran besar dan sulit dikumpulkan pada awal proyek, sehingga data acak dapat dipakai untuk uji coba.

NumPy membuat data acaknya, sedangkan Matplotlib menampilkannya sebagai histogram. Histogram membagi rentang data menjadi beberapa kelompok (*bin*) dan menghitung jumlah nilai di tiap kelompok.

`numpy.random.uniform()` menghasilkan distribusi **seragam** (*uniform*): setiap bagian rentang berpeluang sama untuk terisi.

## Attribute

| Parameter | Fungsi | Keterangan | Bawaan |
|---|---|---|---|
| `low` | `uniform()` | Batas bawah, ikut dalam rentang | `0.0` |
| `high` | `uniform()` | Batas atas, umumnya tidak ikut dalam rentang | `1.0` |
| `size` | `uniform()` | Jumlah nilai | Satu nilai |
| `x` | `hist()` | Data yang digambar | Wajib diisi |
| `bins` | `hist()` | Jumlah kelompok atau daftar batasnya | `10` |
| `range` | `hist()` | Batas bawah dan atas histogram | Nilai minimum dan maksimum data |

## Example

Setiap potongan kode dapat dijalankan sendiri. Karena datanya acak, hasilnya berbeda setiap kali dijalankan, kecuali pada potongan kode yang memakai seed.

###  Potongan kode 1: 250 angka acak antara 0 dan 5

```python
import numpy

x = numpy.random.uniform(0.0, 5.0, 250)

print(x)
```

###  Potongan kode 2: histogram dengan 5 batang

```python
import numpy
import matplotlib.pyplot as plt

x = numpy.random.uniform(0.0, 5.0, 250)

plt.hist(x, bins=5, range=(0, 5))
plt.show()
```

###  Potongan kode 3: menghitung isi tiap kelompok

```python
import numpy

x = numpy.random.uniform(0.0, 5.0, 250)

counts, edges = numpy.histogram(x, bins=5, range=(0, 5))
print(counts)  # sekitar 50 per kelompok
print(edges)   # [0. 1. 2. 3. 4. 5.]
```

###  Potongan kode 4: 100.000 angka dengan 100 batang

```python
import numpy
import matplotlib.pyplot as plt

x = numpy.random.uniform(0.0, 5.0, 100000)

plt.hist(x, bins=100)
plt.show()
```

###  Potongan kode 5: hasil yang dapat diulang

```python
import numpy

rng = numpy.random.default_rng(42)
x = rng.uniform(0.0, 5.0, 250)

print(x[:5])
```

## Security and Privacy

- Data acak berguna untuk uji coba tanpa memakai data pribadi asli.
- Jangan gunakan `numpy.random` untuk kata sandi, token, atau keperluan keamanan lain. Gunakan modul `secrets`.

## Technical Summary

- Tanpa `range`, batas histogram mengikuti nilai minimum dan maksimum data, sehingga batas kelompok tidak tepat di 0, 1, 2, dan seterusnya.
- Jumlah `bins` memengaruhi tampilan bentuk distribusi.
- Makin banyak data, makin rata histogram distribusi seragam secara relatif.
- Untuk kode baru, NumPy menyarankan `numpy.random.default_rng()`.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python |
| Pustaka | NumPy, Matplotlib |
| Jenis distribusi | Seragam (*uniform*) |
| Keluaran | Array angka desimal dan grafik histogram |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Membuat dan mengelompokkan data |
| Matplotlib | Ya | Menggambar histogram dengan `hist()` |
| pandas | Ya | Array dapat diubah menjadi `Series` |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.hist*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.hist.html
- NumPy Developers. (t.t.). *numpy.random.uniform*. NumPy. Diakses 30 Desember 2026, dari https://numpy.org/doc/stable/reference/random/generated/numpy.random.uniform.html
- W3Schools. (t.t.). *Machine learning - Data distribution*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/python_ml_data_distribution.asp
