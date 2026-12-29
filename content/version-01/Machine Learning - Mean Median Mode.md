## title : Python Machine Learning ##
Groups: Machine Learning - Mean Median Mode
Sorts : 459
Terms : Programming
Owner : Ahmad Faqih
Description : Menghitung nilai pemusatan data (mean, median, dan mode) menggunakan NumPy dan SciPy.

# General
Mean (rata-rata), median (nilai tengah setelah diurutkan), dan mode (nilai paling sering muncul) adalah ukuran pemusatan data dasar sebelum membangun model ML.

# Attributes
Fungsi utama: numpy.mean(), numpy.median(), scipy.stats.mode()
Parameter umum: axis
Input: array numerik list / ndarray

# Example
import numpy
speed = [99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86]
x = numpy.mean(speed)
print(x)

**Example 10.1**
import numpy
speed = [99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86]
x = numpy.median(speed)
print(x)

**Example 10.2**
from scipy import stats
speed = [99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86]
x = stats.mode(speed)
print(x)

**Example 10.3**
import numpy as np
from scipy import stats
speed = [99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86]
print("Mean:", np.mean(speed))
print("Median:", np.median(speed))
print("Mode value:", stats.mode(speed).mode)

**Example 10.4**
import numpy as np
normal_data = [80, 82, 85, 86, 88]
with_outlier = [80, 82, 85, 86, 500]
print("Mean normal:", np.mean(normal_data), "| Outlier:", np.mean(with_outlier))
print("Median normal:", np.median(normal_data), "| Outlier:", np.median(with_outlier))

# Security and Privacy
Statistik agregat lebih aman daripada data mentah, namun tetap perhatikan risiko inferensi pada sampel kecil.

# Technical Summary
Menghitung agregat pemusatan; mean sensitif terhadap outlier, sedangkan median lebih tahan.

# Specifications
Mendukung array 1D dan multi-dimensi.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan SciPy.

# Reference
https://www.w3schools.com/python/python_ml_mean_median_mode.asp
