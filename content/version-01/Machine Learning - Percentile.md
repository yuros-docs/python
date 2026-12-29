## title : Python Machine Learning ##
Groups: Machine Learning - Percentile
Sorts : 461
Terms : Programming
Owner : Ahmad Faqih
Description : Menghitung persentil data numerik untuk mengetahui posisi relatif nilai dalam distribusi.

# General
Percentile menunjukkan nilai di bawah persentase tertentu dari data yang telah diurutkan. Misalnya persentil ke-75 berarti 75% data berada di bawah atau sama dengan nilai tersebut

# Attributes
Fungsi utama: numpy.percentile()
Parameter umum: q (0–100), method
Input: array numerik list / ndarray

# Example
import numpy
ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]
x = numpy.percentile(ages, 75)
print(x)

# Example 12.1
import numpy
ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]
x = numpy.percentile(ages, 90)
print(x)

# Example 12.2
import numpy as np
ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]
q25, q50, q75 = np.percentile(ages, [25, 50, 75])
print("Q1:", q25, "Median (Q2):", q50, "Q3:", q75)

# Example 12.3
import numpy as np
ages = [5, 31, 43, 48, 50, 41, 7, 11, 15, 39, 80, 82, 32, 2, 8, 6, 25, 36, 27, 61, 31]
iqr = np.percentile(ages, 75) - np.percentile(ages, 25)
print("IQR:", iqr)

# Example 12.4
import numpy as np
latency_ms = [12, 15, 14, 18, 22, 19, 120, 16, 17, 21]
print("p95:", np.percentile(latency_ms, 95))

# Security and Privacy
Persentil ekstrem seperti p99/p100 dapat mendekati nilai maksimum individu; perhatikan anonimitas data.

# Technical Summary
Melakukan interpolasi pada data terurut untuk menentukan kuantil.

# Specifications
Mendukung nilai q tunggal maupun list persentil.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/python_ml_percentile.asp