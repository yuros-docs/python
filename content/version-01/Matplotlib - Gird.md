---
date: 2026-12-30T18:23:00+07:00
title: "Matplotlib Adding Grid Lines"
group: "Python"
sorts: 452
terms: "programing"
owner: Ahmad Faqih
description: "Cara menambahkan garis grid pada grafik Matplotlib, memilih arahnya, dan mengatur gayanya"
---

## General

Garis grid membantu pembaca mencocokkan titik data dengan nilai pada sumbu. Di `matplotlib.pyplot`, gunakan `grid()` untuk menambahkannya.

## Attribute

| Parameter | Fungsi | Nilai | Bawaan |
|---|---|---|---|
| `visible` | Menampilkan atau menyembunyikan grid | `True`, `False` | Lihat catatan di bawah |
| `axis` | Memilih garis grid yang digambar | `'x'`, `'y'`, `'both'` | `'both'` |
| `which` | Memilih tingkat tick | `'major'`, `'minor'`, `'both'` | `'major'` |
| `color` | Warna garis | Nama warna atau kode hex | Abu-abu muda |
| `linestyle` | Gaya garis | `'-'`, `'--'`, `':'`, `'-.'` | `'-'` |
| `linewidth` | Tebal garis dalam point | Angka | `0.8` |

Catatan: memanggil `grid()` tanpa argumen akan menyalakan atau mematikan grid secara bergantian. Jika properti garis diberikan, grid akan dinyalakan.

`axis='x'` menggambar garis vertikal pada tick sumbu x. `axis='y'` menggambar garis horizontal pada tick sumbu y.

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: menambahkan grid

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.plot(x, y)
plt.grid()
plt.show()
```

###  Potongan kode 2: garis grid sumbu x

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.plot(x, y)
plt.grid(axis='x')
plt.show()
```

###  Potongan kode 3: garis grid sumbu y

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.plot(x, y)
plt.grid(axis='y')
plt.show()
```

###  Potongan kode 4: properti garis grid

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.plot(x, y)
plt.grid(color='green', linestyle='--', linewidth=0.5)
plt.show()
```

###  Potongan kode 5: grid mayor dan minor

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Data Jam Olahraga")
plt.xlabel("Rata-rata Denyut Nadi")
plt.ylabel("Pembakaran Kalori")
plt.plot(x, y)
plt.minorticks_on()
plt.grid(which='major', linewidth=0.8)
plt.grid(which='minor', linestyle=':', linewidth=0.5)
plt.show()
```

## Security and Privacy

- Garis grid memudahkan pembacaan nilai pada grafik. Jika nilai persisnya sensitif, agregasikan data sebelum dibagikan.
- Periksa grafik dari informasi pribadi atau rahasia sebelum dipublikasikan.

## Technical Summary

- `plt.grid()` bekerja pada axes yang sedang aktif. Padanan berorientasi objeknya adalah `ax.grid()`.
- Garis grid mengikuti posisi tick, sehingga mengubah tick akan mengubah grid.
- Garis grid minor hanya muncul jika ada tick minor.
- Agar grid digambar di belakang batang, panggil `ax.set_axisbelow(True)`.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Satuan tebal garis | Point |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | `plt.grid()` berfungsi pada grafik yang dibuat dengan pandas |
| Jupyter Notebook | Ya | Grafik tampil di dalam notebook |
| Style sheet | Ya | Sebagian gaya, seperti `ggplot`, menyalakan grid |
| PNG, PDF, SVG | Ya | Garis grid ikut tersimpan |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.grid*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.grid.html
- W3Schools. (t.t.). *Matplotlib adding grid lines*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_grid.asp
