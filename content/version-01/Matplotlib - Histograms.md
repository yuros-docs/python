## title : Python Matplotlib ##
Groups: Matplotlib - Histograms
Sorts : 456
Terms : Programming
Owner : Ahmad Faqih
Description : Menampilkan distribusi frekuensi data numerik menggunakan histogram di Matplotlib.

# General
Histogram membagi data kontinu ke dalam interval (bins) dan menghitung frekuensi tiap interval. Fungsi utamanya adalah plt.hist().

# Attributes
Fungsi utama: plt.hist()
Parameter umum: bins, color, edgecolor, density, alpha
Input: array numerik 1D list / ndarray

# Example
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(170, 10, 250)
plt.hist(x)
plt.show()

# Example 7.1
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(170, 10, 250)
plt.hist(x, bins=20)
plt.show()

# Example 7.2
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(170, 10, 250)
plt.hist(x, bins=15, color="skyblue", edgecolor="black")
plt.show()

# Example 7.3
import numpy as np
import matplotlib.pyplot as plt
data = [12, 15, 18, 20, 22, 22, 25, 27, 30, 35, 40, 42, 45]
plt.hist(data, bins=5)
plt.xlabel("Nilai")
plt.ylabel("Frekuensi")
plt.show()

# Example 7.4
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(170, 10, 1000)
plt.hist(x, bins=30, density=True, alpha=0.7)
plt.title("Distribusi Frekuensi")
plt.show()

# Security and Privacy
Agregasi histogram lebih aman daripada data mentah, namun sampel kecil tetap bisa membocorkan nilai individu.

# Technical Summary
Menghitung frekuensi per bin lalu menggambar batang histogram pada Axes.

# Specifications
Mendukung jumlah bin integer, batas bin eksplisit, dan normalisasi kepadatan (density).

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_histograms.asp