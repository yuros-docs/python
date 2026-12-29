## title : Python Matplotlib ##
Groups: Matplotlib - Intro
Sorts : 445
Terms : Programming
Owner : Abdul malikul mulki
Description : Pengenalan pustaka Matplotlib untuk visualisasi data 2D dan grafik di Python.

# General
Matplotlib adalah pustaka visualisasi data populer di Python yang bersifat open-source untuk membuat grafik statis, animasi, dan interaktif.

# Attributes
Paket utama: matplotlib
Submodul umum: matplotlib.pyplot
Kegunaan: line plot, bar chart, histogram, scatter, pie chart

# Example
import matplotlib
print(matplotlib.__version__)

**Example 10.1**
import matplotlib.pyplot as plt
plt.plot([1, 2, 3], [2, 4, 6])
plt.show()

**Example 10.2**
import matplotlib.pyplot as plt
fig, ax = plt.subplots()
ax.plot([0, 1, 2], [0, 1, 4])
plt.show()

**Example 10.3**
import matplotlib.pyplot as plt
plt.plot([1, 2, 3, 4])
plt.savefig("intro_plot.png")

**Example 10.4**
import matplotlib
backends = matplotlib.rcsetup.interactive_bk
print("Contoh backend interaktif:", backends[:3])

# Security and Privacy
Eksekusi plotting berjalan lokal; hindari memuat skrip atau file konfigurasi Matplotlib dari sumber yang tidak tepercaya.

# Technical Summary
Menyediakan lapisan Figure dan Axes untuk merender data numerik ke berbagai backend grafis.

# Specifications
Mendukung ekspor ke PNG, SVG, PDF, dan EPS serta integrasi GUI/notebook.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, SciPy, Pandas, dan Jupyter.

# Reference
https://www.w3schools.com/python/matplotlib_intro.asp