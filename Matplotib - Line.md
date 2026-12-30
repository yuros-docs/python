---
date: 2026-12-30T18:04:00+07:00
title: "Matplotlib Line"
group: "Python"
sorts: 450
terms: "programing"
owner: Ahmad Faqih
description: "Cara mengubah gaya, warna, dan tebal garis, serta menggambar beberapa garis dengan Matplotlib"
---

## General

Matplotlib adalah pustaka Python untuk membuat grafik. `plt.plot()` menghubungkan titik data dengan garis, dan argumen kata kunci mengatur tampilan garis tersebut. Dokumen ini membahas gaya garis, warna, tebal, dan cara menggambar beberapa garis dalam satu grafik.

Jika hanya nilai y yang diberikan, Matplotlib memakai posisinya (0, 1, 2, ...) sebagai nilai x.

## Attribute

| Atribut | Bentuk singkat | Nilai | Bawaan |
|---|---|---|---|
| `linestyle` | `ls` | Nama atau simbol gaya (lihat di bawah) | `'solid'` |
| `color` | `c` | Nama warna, kode singkat, atau kode hex | Warna berikutnya dalam siklus warna |
| `linewidth` | `lw` | Angka, dalam point | `1.5` |

Gaya garis:

| Nama | Simbol |
|---|---|
| `'solid'` | `'-'` |
| `'dotted'` | `':'` |
| `'dashed'` | `'--'` |
| `'dashdot'` | `'-.'` |
| `'none'` | `''` or `' '` |

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: gaya garis

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, linestyle='dotted')
plt.show()
```

###  Potongan kode 2: penulisan singkat

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, ls='--')
plt.show()
```

###  Potongan kode 3: warna garis

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, color='r')            # kode singkat
plt.plot(ypoints + 1, c='#4CAF50')      # kode hex
plt.plot(ypoints + 2, c='hotpink')      # nama warna
plt.show()
```

###  Potongan kode 4: tebal garis

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, linewidth=20.5)
plt.show()
```

###  Potongan kode 5: beberapa garis

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([6, 2, 7, 11])

plt.plot(x, y1, label='Data 1')
plt.plot(x, y2, label='Data 2')
plt.legend()
plt.show()

# Dua garis yang sama dalam satu pemanggilan (tanpa label):
# plt.plot(x, y1, x, y2)
```

## Security and Privacy

- Grafik dapat memperlihatkan data pribadi atau rahasia. Hapus atau agregasikan sebelum gambar dibagikan.
- Jangan melakukan unpickle pada objek figure dari sumber yang tidak tepercaya, karena `pickle` di Python dapat menjalankan kode sembarang.
- Pasang paket dari sumber tepercaya seperti PyPI dan selalu perbarui.

## Technical Summary

- Setiap pemanggilan `plt.plot()` menambahkan satu atau lebih objek `Line2D` ke axes yang sedang aktif.
- Jika satu pemanggilan menggambar beberapa garis, argumen kata kuncinya berlaku untuk semua garis.
- `plt.show()` menampilkan figure. Panggil `plt.savefig('chart.png')` sebelumnya untuk menyimpan grafik ke file.
- Berikan `linewidth` sebagai angka (`20.5`), bukan teks (`'20.5'`).

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Dukungan data | List Python dan array NumPy |
| Format keluaran | Antara lain PNG, PDF, dan SVG |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | Kolom `Series` dan `DataFrame` dapat diplot |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| Windows, macOS, Linux | Ya | Jendela interaktif memerlukan backend GUI |
| Server tanpa layar | Ya | Gunakan backend `Agg` dan simpan ke file |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.plot*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.plot.html
- W3Schools. (t.t.). *Matplotlib line*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_line.asp
