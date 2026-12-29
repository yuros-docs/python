## title : Python Matplotlib ##
Groups: Matplotlib - Pyplot
Sorts : 447
Terms : Programming
Owner : Abdul malikul mulki
Description : Menggunakan antarmuka fungsional matplotlib.pyplot untuk membuat dan mengatur grafik.

# General
Sebagian besar utilitas Matplotlib berada di bawah submodule pyplot, yang menyediakan fungsi mirip MATLAB untuk membuat figure, memplot data, memberi label, dan menampilkan grafik.

# Attributes
Modul utama: matplotlib.pyplot as plt
Fungsi umum: plot(), title(), xlabel(), ylabel(), show()
Manajemen state: figure dan axes aktif

# Example
import matplotlib.pyplot as plt
import numpy as np
xpoints = np.array([0, 6])
ypoints = np.array([0, 250])
plt.plot(xpoints, ypoints)
plt.show()

**Example 12.1**
import matplotlib.pyplot as plt
plt.plot([1, 2, 3, 4], [1, 4, 9, 16])
plt.xlabel("X")
plt.ylabel("X^2")
plt.show()

**Examle 12.2**
import matplotlib.pyplot as plt
plt.figure()
plt.plot([1, 2, 3], [2, 4, 6])
plt.title("Grafik 1")
plt.show()

**Example 12.3**
import matplotlib.pyplot as plt
plt.plot([1, 2, 3], [1, 2, 3])
plt.xlim(0, 5)
plt.ylim(0, 5)
plt.show()

**Example 12.4**
import matplotlib.pyplot as plt
plt.plot([1, 2, 3], [5, 3, 4])
plt.savefig("pyplot_output.png", dpi=150)
plt.close()

# Security and Privacy
Pastikan plt.close() dipanggil pada pemrosesan batch agar tidak menumpuk memori atau meninggalkan buffer gambar terbuka.

# Technical Summary
Membungkus operasi pembuatan Figure/Axes ke dalam API prosedural yang mudah dipakai.

# Specifications
Mendukung kontrol batas sumbu, ukuran figur, dan penutupan resource eksplisit.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_pyplot.asp