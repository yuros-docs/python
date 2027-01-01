---
date: 2026-12-30T18:28:00+07:00
title: "Matplotlib Subplot"
group: "Python"
sorts: 454
terms: "programing"
owner: Ahmad Faqih
description: "Cara menggambar beberapa grafik dalam satu figure Matplotlib dan memberinya judul"
---

## General

Satu figure dapat memuat beberapa grafik yang disusun dalam kisi. `plt.subplot()` memilih satu sel kisi, lalu perintah plot berikutnya digambar di sel tersebut.

## Attribute

`plt.subplot(nrows, ncols, index)`

| Argumen | Fungsi |
|---|---|
| `nrows` | Jumlah baris kisi |
| `ncols` | Jumlah kolom kisi |
| `index` | Posisi grafik, dimulai dari 1 dan dihitung dari kiri ke kanan, lalu atas ke bawah |

| Fungsi | Kegunaan |
|---|---|
| `plt.title()` | Judul grafik yang sedang aktif |
| `plt.suptitle()` | Judul seluruh figure |
| `plt.tight_layout()` | Mengatur jarak agar tidak bertumpuk |

## Example

Setiap potongan kode dapat dijalankan sendiri.

###  Potongan kode 1: bersebelahan

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.show()
```

###  Potongan kode 2: bertumpuk

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(2, 1, 1)
plt.plot(x, y1)

plt.subplot(2, 1, 2)
plt.plot(x, y2)
plt.show()
```

###  Potongan kode 3: enam grafik

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

for i in range(1, 7):
    plt.subplot(2, 3, i)
    plt.plot(x, y1 if i % 2 else y2)
plt.show()
```

###  Potongan kode 4: judul tiap grafik

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)
plt.title("PENJUALAN")

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.title("PENDAPATAN")
plt.show()
```

###  Potongan kode 5: judul figure

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)
plt.title("PENJUALAN")

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.title("PENDAPATAN")

plt.suptitle("TOKO SAYA")
plt.tight_layout()
plt.show()
```

## Security and Privacy

- Figure berisi banyak grafik dapat menggabungkan data yang mengungkap lebih banyak hal daripada jika terpisah. Tinjau seluruh figure sebelum dibagikan.
- Hapus atau anonimkan nilai rahasia, seperti penjualan dan pendapatan, jika penerimanya tidak berwenang melihatnya.

## Technical Summary

- `plt.subplot()` mengembalikan objek `Axes` untuk sel yang dipilih.
- `plt.subplot(121)` adalah bentuk singkat `plt.subplot(1, 2, 1)` dan berlaku jika tiap angka kurang dari 10.
- Untuk membuat seluruh kisi sekaligus, gunakan `fig, axes = plt.subplots(nrows, ncols)`.
- `sharex` dan `sharey` membuat grafik memakai skala sumbu yang sama.

## Specifications

| Item | Keterangan |
|---|---|
| Bahasa | Python 3.11 atau lebih baru (untuk Matplotlib 3.11) |
| Pustaka | Matplotlib 3.11 |
| Modul utama | `matplotlib.pyplot` |
| Penomoran indeks | Dimulai dari 1 |

## Compatibility

| Teknologi | Kompatibilitas | Catatan |
|---|---|---|
| NumPy | Ya | Array dapat diplot langsung |
| pandas | Ya | Berikan objek `Axes` dengan `df.plot(ax=ax)` |
| Jupyter Notebook | Ya | Figure tampil di dalam notebook |
| PNG, PDF, SVG | Ya | Semua grafik dalam figure tersimpan bersama |

## Reference

- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.subplot*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.subplot.html
- Matplotlib Development Team. (t.t.). *matplotlib.pyplot.suptitle*. Matplotlib. Diakses 30 Desember 2026, dari https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.suptitle.html
- W3Schools. (t.t.). *Matplotlib subplot*. Diakses 30 Desember 2026, dari https://www.w3schools.com/python/matplotlib_subplot.asp
