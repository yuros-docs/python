## title : Python Matplotlib ##
Groups: Matplotlib - Subplot
Sorts : 453
Terms : Programming
Owner : Ahmad Faqih
Description : Menampilkan beberapa grafik dalam satu figur menggunakan plt.subplot().

# General
Subplot membagi satu figure menjadi beberapa panel baris dan kolom agar beberapa grafik dapat dibandingkan sekaligus. Fungsi utamanya adalah plt.subplot(nrows, ncols, index).

# Attributes
Fungsi utama: plt.subplot(), plt.title(), plt.suptitle()
Parameter umum: nrows, ncols, index (dimulai dari 1)
Input: koordinat numerik list / ndarray

# Example 
import matplotlib.pyplot as plt
import numpy as np
#plot 1:
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(1, 2, 1)
plt.plot(x,y)
#plot 2:
x = np.array([0, 1, 2, 3])
y = np.array([10, 20, 30, 40])
plt.subplot(1, 2, 2)
plt.plot(x,y)
plt.show()

**Example 4.1**
import matplotlib.pyplot as plt
import numpy as np
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(2, 1, 1)
plt.plot(x, y)
x = np.array([0, 1, 2, 3])
y = np.array([10, 20, 30, 40])
plt.subplot(2, 1, 2)
plt.plot(x, y)
plt.show()

**Example 4.2**
import matplotlib.pyplot as plt
import numpy as np
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(2, 3, 1)
plt.plot(x, y)
x = np.array([0, 1, 2, 3])
y = np.array([10, 20, 30, 40])
plt.subplot(2, 3, 2)
plt.plot(x, y)
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(2, 3, 3)
plt.plot(x, y)
plt.show()

**Example 4.3**
import matplotlib.pyplot as plt
import numpy as np
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(1, 2, 1)
plt.plot(x, y)
plt.title("SALES")
x = np.array([0, 1, 2, 3])
y = np.array([10, 20, 30, 40])
plt.subplot(1, 2, 2)
plt.plot(x, y)
plt.title("INCOME")
plt.show()

**Example 4.4**
import matplotlib.pyplot as plt
import numpy as np
x = np.array([0, 1, 2, 3])
y = np.array([3, 8, 1, 10])
plt.subplot(1, 2, 1)
plt.plot(x, y)
plt.title("SALES")
x = np.array([0, 1, 2, 3])
y = np.array([10, 20, 30, 40])
plt.subplot(1, 2, 2)
plt.plot(x, y)
plt.title("INCOME")
plt.suptitle("MY SHOP")
plt.show()

# Security and Privacy
Tidak ada pengiriman data ke luar; pastikan setiap panel tidak mencampur dataset sensitif dari sumber berbeda.

# Technical Summary
Membuat beberapa objek Axes dalam satu Figure sesuai tata letak grid.

# Specifications
Mendukung tata letak baris-kolom fleksibel serta judul per panel dan judul utama figure.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_subplot.asp