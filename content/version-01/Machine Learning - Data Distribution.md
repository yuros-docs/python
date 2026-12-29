## title : Python Machine Learning ##
Groups: Machine Learning - Data Distribution
Sorts : 462
Terms : Programming
Owner : Ahmad Faqih
Description : Membangkitkan dataset acak berdistribusi seragam (uniform) untuk simulasi dan eksperimen ML.

# General
Data distribution menggambarkan bagaimana nilai tersebar dalam suatu rentang. Pada W3Schools, numpy.random.uniform() dipakai untuk menghasilkan nilai acak merata antara batas bawah dan atas.

# Attributes
Fungsi utama: numpy.random.uniform(), matplotlib.pyplot.hist()
Parameter umum: low, high, size
Input: batas bawah, batas atas, ukuran sampel

# Example 
import numpy
x = numpy.random.uniform(0.0, 5.0, 250)
print(x)

# Example 13.1
import numpy
import matplotlib.pyplot as plt
x = numpy.random.uniform(0.0, 5.0, 250)
plt.hist(x, 5)
plt.show()

# Example 13.2
import numpy
import matplotlib.pyplot as plt
x = numpy.random.uniform(0.0, 5.0, 100000)
plt.hist(x, 100)
plt.show()

# Example 13.3
import numpy as np
rng = np.random.default_rng(seed=42)
samples = rng.uniform(10, 20, size=5)
print(samples)

# Example 13.4
import numpy as np
x = np.random.uniform(0.0, 1.0, 10000)
print("Mean:", np.mean(x), "Min:", np.min(x), "Max:", np.max(x))

# Security and Privacy
Jangan gunakan np.random.uniform untuk token atau kebutuhan kriptografi; gunakan modul secrets.

# Technical Summary
Sampling pseudo-random dari distribusi kontinu seragam pada interval $[low, high)$.

# Specifications
Mendukung ukuran sampel skalar maupun tuple multi-dimensi.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Matplotlib.

# Reference
https://www.w3schools.com/python/python_ml_data_distribution.asp
