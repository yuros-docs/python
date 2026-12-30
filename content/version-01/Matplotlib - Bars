---
date: 2026-12-30T18:38:00+07:00
title: "Matplotlib Bars"
group: "Python"
sorts: 455
terms: "programing"
owner: Ahmad Faqih
description: "Cara membuat diagram batang vertikal dan horizontal serta mengatur warna dan ketebalan batang"
---

## General

Diagram batang membandingkan nilai antarkategori. Di `matplotlib.pyplot`, `bar()` menggambar batang vertikal dan `barh()` menggambar batang horizontal. Argumen pertama berisi kategori dan argumen kedua berisi nilainya.

## Attribute

| Parameter | Berlaku untuk | Fungsi | Bawaan |
|---|---|---|---|
| `color` | `bar()`, `barh()` | Warna isi: nama, kode hex, atau daftar warna | Warna pertama dalam siklus warna |
| `width` | `bar()` | Lebar batang vertikal | `0.8` |
| `height` | `barh()` | Ketebalan batang horizontal | `0.8` |

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: batang vertikal

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array(["A", "B", "C", "D"])
y = np.array([3, 8, 1, 10])

plt.bar(x, y)
plt.show()
```

###  Potongan kode 2: batang horizontal

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array(["A", "B", "C", "D"])
y = np.array([3, 8, 1, 10])

plt.barh(x, y)
plt.show()
```

###  Potongan kode 3: warna batang

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array(["A", "B", "C", "D"])
y = np.array([3, 8, 1, 10])

# Gunakan nama warna seperti "red" atau "hotpink", atau kode hex
plt.bar(x, y, color="#4CAF50")
plt.show()
```

###  Potongan kode 4: lebar batang

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array(["A", "B", "C", "D"])
y = np.array([3, 8, 1, 10])

plt.bar(x, y, width=0.1)
plt.show()
```

###  Potongan kode 5: tinggi batang

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array(["A", "B", "C", "D"])
y = np.array([3, 8, 1, 10])

plt.barh(x, y, height=0.1)
plt.show()
```

## Security and Privacy

- Kategori dengan jumlah sangat kecil dapat mengungkap identitas seseorang. Gabungkan atau sembunyikan sebelum dibagikan.
- Periksa nama kategori dari informasi pribadi atau rahasia.

## Technical Summary

- `bar()` dan `barh()` mengembalikan objek `BarContainer`.
- Gunakan `plt.bar_label()` pada objek tersebut untuk menampilkan nilai di tiap batang.
- Pada `barh()`, kategori pertama berada di paling bawah. Gunakan `plt.gca().invert_yaxis()` agar berada di paling atas.
- Diagram batang sebaiknya dimulai dari nol agar panjang batang dapat dibandingkan dengan adil.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Satuan lebar dan tinggi | Satuan data (jarak antarkategori adalah 1) |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | Indeks dan nilai `Series` dapat diberikan ke `bar()` |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| PNG, PDF, SVG | Ya | Grafik dapat disimpan dengan `savefig()` |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.bar*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.bar.html
- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.barh*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.barh.html
- W3Schools. (t.t.). *Matplotlib bars*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_bars.asp
