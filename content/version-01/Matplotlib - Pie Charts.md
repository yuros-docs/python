---
date: 2026-12-30T18:42:00+07:00
title: "Matplotlib Pie Charts"
group: "Python"
sorts: 457
terms: "programing"
owner: Ahmad Faqih
description: "Cara membuat diagram lingkaran serta mengatur label, sudut awal, irisan yang dipisahkan, warna, dan legenda"
---

## General

Diagram lingkaran menunjukkan porsi tiap bagian terhadap keseluruhan. Di `matplotlib.pyplot`, `pie()` menggambar satu irisan (*wedge*) untuk tiap nilai.

Porsi tiap irisan dihitung dengan `nilai / jumlah semua nilai`. Secara bawaan, irisan pertama dimulai dari sumbu x dan digambar berlawanan arah jarum jam.

## Attribute

| Parameter | Fungsi | Nilai | Bawaan |
|---|---|---|---|
| `x` | Besar tiap irisan | Array angka tidak negatif | Wajib diisi |
| `labels` | Label tiap irisan | Daftar teks | `None` |
| `startangle` | Sudut awal irisan pertama | Derajat | `0` |
| `explode` | Jarak irisan dari pusat, sebagai bagian dari radius | Satu angka per irisan | `None` |
| `shadow` | Menambahkan bayangan | `True`, `False` | `False` |
| `colors` | Warna irisan | Daftar warna | Siklus warna |
| `autopct` | Menampilkan persentase | Format, misalnya `'%1.1f%%'` | `None` |

Kode warna singkat: `'r'` merah, `'g'` hijau, `'b'` biru, `'c'` sian, `'m'` magenta, `'y'` kuning, `'k'` hitam, `'w'` putih. Nama warna dan kode hex juga dapat digunakan.

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: diagram lingkaran dasar

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])

plt.pie(y)
plt.show()
```

###  Potongan kode 2: label

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]

plt.pie(y, labels=labels)
plt.show()
```

###  Potongan kode 3: sudut awal

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]

plt.pie(y, labels=labels, startangle=90)
plt.show()
```

###  Potongan kode 4: memisahkan irisan

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]
explode = [0.2, 0, 0, 0]

plt.pie(y, labels=labels, explode=explode)
plt.show()
```

###  Potongan kode 5: bayangan

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]
explode = [0.2, 0, 0, 0]

plt.pie(y, labels=labels, explode=explode, shadow=True)
plt.show()
```

###  Potongan kode 6: warna

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]
colors = ["black", "hotpink", "b", "#4CAF50"]

plt.pie(y, labels=labels, colors=colors)
plt.show()
```

###  Potongan kode 7: legenda

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]

plt.pie(y, labels=labels)
plt.legend()
plt.show()
```

###  Potongan kode 8: legenda berjudul dan persentase

```python
import matplotlib.pyplot as plt
import numpy as np

y = np.array([35, 25, 25, 15])
labels = ["Apel", "Pisang", "Ceri", "Kurma"]

plt.pie(y, labels=labels, autopct='%1.1f%%')
plt.legend(title="Empat Buah:")
plt.show()
```

## Security and Privacy

- Irisan yang sangat kecil dapat mengungkap identitas individu atau kelompok kecil. Gabungkan ke kategori "Lainnya" sebelum dibagikan.
- Periksa label dari informasi pribadi atau rahasia.

## Technical Summary

- `plt.pie()` mengembalikan objek irisan beserta teks labelnya.
- Nilai tidak perlu berjumlah 100 karena secara bawaan dinormalisasi.
- Diagram lingkaran paling mudah dibaca jika kategorinya sedikit. Untuk banyak kategori, gunakan diagram batang.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Satuan sudut awal | Derajat |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | Nilai `Series` dapat diberikan ke `pie()` |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| PNG, PDF, SVG | Ya | Grafik dapat disimpan dengan `savefig()` |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.pie*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.pie.html
- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.legend*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.legend.html
- W3Schools. (t.t.). *Matplotlib pie charts*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_pie_charts.asp
