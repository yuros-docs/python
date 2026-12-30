---
date: 2026-12-30T18:07:00+07:00
title: "Matplotlib Labels and Title"
group: "Python"
sorts: 451
terms: "programing"
owner: Ahmad Faqih
description: "Cara menambahkan label sumbu dan judul pada grafik Matplotlib, mengatur font, dan menentukan posisi judul"
---

## General

Judul menjelaskan isi grafik, sedangkan label sumbu menjelaskan apa yang diukur tiap sumbu. Di `matplotlib.pyplot`, gunakan `title()`, `xlabel()`, dan `ylabel()` untuk menambahkannya.

## Attribute

| Fungsi | Kegunaan |
|---|---|
| `plt.title()` | Mengatur judul grafik |
| `plt.xlabel()` | Mengatur label sumbu x |
| `plt.ylabel()` | Mengatur label sumbu y |

| Parameter | Berlaku untuk | Nilai |
|---|---|---|
| `fontdict` | Ketiga fungsi | Dictionary properti teks: `family`, `color`, `size` |
| `loc` | `title()` | `'left'`, `'center'` (bawaan), `'right'` |
| `loc` | `xlabel()` | `'left'`, `'center'` (bawaan), `'right'` |
| `loc` | `ylabel()` | `'bottom'`, `'center'` (bawaan), `'top'` |

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: label sumbu

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.show()
```

###  Potongan kode 2: judul dan label

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.show()
```

###  Potongan kode 3: properti font

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
title_font = {'family': 'serif', 'color': 'blue', 'size': 20}
label_font = {'family': 'serif', 'color': 'darkred', 'size': 15}

plt.title("Data Jam Olahraga", fontdict=title_font)
plt.xlabel("Rata-rata Denyut Nadi", fontdict=label_font)
plt.ylabel("Pembakaran Kalori", fontdict=label_font)
plt.show()
```

###  Potongan kode 4: posisi judul

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Data Jam Olahraga", loc='left')
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.show()
```

###  Potongan kode 5: posisi label

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi", loc='right')
plt.ylabel("Pembakaran Kalori", loc='top')
plt.show()
```

## Security and Privacy

- Judul dan label dapat mengungkap nama, kode proyek, atau detail internal lain. Periksa sebelum grafik dibagikan.
- Anonimkan data pribadi, seperti data kesehatan, sebelum dipublikasikan.

## Technical Summary

- `title()`, `xlabel()`, dan `ylabel()` bekerja pada axes yang sedang aktif dan mengembalikan objek `Text`.
- Properti teks juga dapat diberikan langsung, misalnya `plt.title("Data", color='blue', size=20)`.
- Pada antarmuka berorientasi objek, gunakan `ax.set_title()`, `ax.set_xlabel()`, dan `ax.set_ylabel()`.
- Jika keluarga font yang diminta tidak tersedia, Matplotlib memakai font bawaan.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Satuan ukuran font | Point |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | Fungsi pyplot berfungsi pada grafik yang dibuat dengan pandas |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| Matematika gaya LaTeX | Ya | Mathtext bawaan, misalnya `$x^2$` |
| PNG, PDF, SVG | Ya | Judul dan label ikut tersimpan |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.title*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.title.html
- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.xlabel*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.xlabel.html
- W3Schools. (t.t.). *Matplotlib labels and title*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_labels.asp
