---
date: 2026-12-31T10:21:00+07:00
title: "Matplotlib Histograms"
group: "Python"
sorts: 456
terms: "programing"
owner: Ahmad Faqih
description: "Cara membuat histogram dengan Matplotlib untuk melihat distribusi frekuensi data"
---

## General

Histogram adalah grafik distribusi frekuensi, yaitu banyaknya pengamatan pada tiap rentang nilai (*interval*). Di `matplotlib.pyplot`, histogram dibuat dengan `hist()` yang menerima array angka.

Contoh histogram tinggi badan 250 orang (jumlahnya perkiraan):

| Tinggi (cm) | Jumlah orang |
|---|---|
| 140–145 | 2 |
| 145–150 | 5 |
| 151–156 | 15 |
| 157–162 | 31 |
| 163–168 | 46 |
| 168–173 | 53 |
| 173–178 | 45 |
| 179–184 | 28 |
| 185–190 | 21 |
| 190–195 | 4 |

Data seperti ini dapat ditiru dengan data acak dari `numpy.random.normal(170, 10, 250)`, yaitu rata-rata 170 cm dan simpangan baku 10 cm. Histogramnya menunjukkan sebagian besar nilai berkumpul di sekitar 170 cm.

## Attribute

| Parameter | Fungsi | Bawaan |
|---|---|---|
| `x` | Data yang digambar | Wajib diisi |
| `bins` | Jumlah interval atau daftar batasnya | `10` |
| `range` | Batas bawah dan atas histogram | Nilai minimum dan maksimum data |
| `color` | Warna batang | Siklus warna |
| `edgecolor` | Warna tepi batang | Tanpa tepi |

## Example

Setiap potongan kode dapat dijalankan sendiri. Karena datanya acak, hasilnya berbeda setiap kali dijalankan.

###  code snipet 1

Membuat data acak.

```python
import numpy as np

x = np.random.normal(170, 10, 250)

print(x)
```

###  code snipet 2

Histogram dasar.

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.random.normal(170, 10, 250)

plt.hist(x)
plt.show()
```

###  code snipet 3

Mengatur jumlah interval.

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.random.normal(170, 10, 250)

plt.hist(x, bins=20)
plt.show()
```

###  code snipet 4

Mengatur warna batang dan tepinya.

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.random.normal(170, 10, 250)

plt.hist(x, color="#4CAF50", edgecolor="black")
plt.show()
```

###  code snipet 5

Menambahkan judul dan label.

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.random.normal(170, 10, 250)

plt.hist(x)
plt.title("Tinggi Badan 250 Orang")
plt.xlabel("Tinggi (cm)")
plt.ylabel("Jumlah Orang")
plt.show()
```

## Security and Privacy

- Interval yang berisi sangat sedikit orang dapat mengungkap identitas individu. Gabungkan interval sebelum dibagikan.

## Technical Summary

- `hist()` mengembalikan jumlah per interval, batas interval, dan objek batang.
- Jumlah `bins` memengaruhi tampilan bentuk distribusi.
- Histogram dipakai untuk data angka, sedangkan diagram batang untuk membandingkan kategori.

## Spesifications

Tidak ada spesifikasi teknis khusus untuk halaman ini.

## Compability

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Membuat data dan menghitung interval |
| pandas | Ya | `Series.hist()` menggambar histogram lewat Matplotlib |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| PNG, PDF, SVG | Ya | Grafik dapat disimpan dengan `savefig()` |

## Reference

- W3Schools. (t.t.). *Matplotlib histograms*. Diakses 31 Desember 2026, dari https://www.w3schools.com/python/matplotlib_histograms.asp
