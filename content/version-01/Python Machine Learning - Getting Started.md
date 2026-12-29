## title : Python Machine Learning ##
Groups: Machine Learning - Getting Started
Sorts : 458
Terms : Programming
Owner : Ahmad Faqih
Description : Pengenalan dasar Machine Learning di Python, tipe data, dan persiapan dataset.

# General
Machine Learning melatih model dari data historis untuk melakukan prediksi atau klasifikasi. Materi awalnya mencakup pemahaman tipe data (Numerical, Categorical, Ordinal) serta eksplorasi dataset.

# Attributes
Konsep utama: Dataset, Features, Target, Training
Tipe data: Numerical, Categorical, Ordinal
Pustaka umum: numpy, scipy, matplotlib, scikit-learn

# Example
ages = [5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6]
print("Jumlah data:", len(ages))

# Example 9.1
import numpy as np
data = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
print("Rata-rata:", np.mean(data))
print("Minimum:", np.min(data), "Maksimum:", np.max(data))

# Example 9.2
colors = ["red", "green", "blue", "red", "yellow"]
unique_colors = set(colors)
print("Kategori unik:", unique_colors)

# Example 9.3
ratings = ["poor", "fair", "good", "very good", "excellent"]
rating_map = {label: idx for idx, label in enumerate(ratings, start=1)}
print("Encoded:", [rating_map[r] for r in ["good", "excellent", "fair"]])

# Example 9.4
import numpy as np
import matplotlib.pyplot as plt
x = np.array([1, 2, 3, 4, 5])
y = np.array([2, 4, 5, 4, 5])
plt.scatter(x, y)
plt.xlabel("Fitur X")
plt.ylabel("Target Y")
plt.show()

# Security and Privacy
Dataset latih rawan kebocoran data pribadi (PII); lakukan anonimisasi dan batasi akses sebelum pelatihan.

# Technical Summary
Mengorganisasi struktur data terukur (vektor atau matriks fitur) sebagai prasyarat algoritma ML.

# Specifications
Mendukung list Python bawaan serta array numerik multi-dimensi.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, SciPy, Matplotlib, dan scikit-learn.

# Reference
https://www.w3schools.com/python/python_ml_getting_started.asp
