## title : Python Machine Learning ##
Groups: Machine Learning - Normal Data Distribution
Sorts : 463
Terms : Programming
Owner : Ahmad Faqih
Description : Membangkitkan dan memvisualisasikan distribusi normal (Gaussian) menggunakan NumPy dan Matplotlib.

# General
Normal data distribution memusatkan sebagian besar data di sekitar rata-rata (loc) dengan penyebaran yang diatur oleh scale. Fungsi utamanya adalah numpy.random.normal().

# Attributes
Fungsi utama: numpy.random.normal(), matplotlib.pyplot.hist()
Parameter umum: loc, scale, size
Input: rata-rata, standar deviasi, ukuran sampel

# Example 
import numpy
x = numpy.random.normal(5.0, 1.0, 100000)
print(x)

# Example 14.1
import numpy
import matplotlib.pyplot as plt
x = numpy.random.normal(5.0, 1.0, 100000)
plt.hist(x, 100)
plt.show()

# Example 14.2
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(170, 10, 10000)
plt.hist(x, bins=50, edgecolor="black")
plt.xlabel("Tinggi Badan")
plt.ylabel("Frekuensi")
plt.show()

# Example 14.3
import numpy as np
rng = np.random.default_rng(seed=123)
x = rng.normal(loc=0.0, scale=1.0, size=5000)
print("Rata-rata:", round(np.mean(x), 3), "| Std:", round(np.std(x), 3))

# Example 14.4
import numpy as np
import matplotlib.pyplot as plt
x = np.random.normal(5.0, 1.0, 100000)
plt.hist(x, bins=100, density=True)
plt.title("Normal Data Distribution")
plt.show()

# Security and Privacy
Data sintetis tidak mengandung PII, namun tetap hindari penamaan variabel menyerupai data produksi.

# Technical Summary
Menghasilkan sampel dari distribusi Gaussian untuk simulasi dan pra-pemrosesan fitur.

# Specifications
Mendukung parameter loc dan scale berupa float maupun array.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, SciPy, dan Matplotlib.

# Reference
https://www.w3schools.com/python/python_ml_normal_data_distribution.asp