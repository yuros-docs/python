## title : Python Matplotlib ##
Groups: Matplotlib - Pie Charts
Sorts : 457
Terms : Programming
Owner : Ahmad Faqih
Description : Membuat diagram lingkaran (pie chart) untuk menunjukkan proporsi bagian terhadap keseluruhan.

# General
Pie chart menggambarkan persentase atau proporsi tiap kategori dari keseluruhan data. Fungsi utamanya adalah plt.pie().

# Attributes
Fungsi utama: plt.pie(), plt.legend()
Parameter umum: labels, startangle, explode, colors, shadow, autopct
Input: array nilai numerik positif list / ndarray

# Example
import matplotlib.pyplot as plt
import numpy as np
y = np.array([35, 25, 25, 15])
plt.pie(y)
plt.show() 

# Example 8.1
import matplotlib.pyplot as plt
import numpy as np
y = np.array([35, 25, 25, 15])
mylabels = ["Apples", "Bananas", "Cherries", "Dates"]
plt.pie(y, labels=mylabels)
plt.show()

# Example 8.2
import matplotlib.pyplot as plt
import numpy as np
y = np.array([35, 25, 25, 15])
mylabels = ["Apples", "Bananas", "Cherries", "Dates"]
plt.pie(y, labels=mylabels, startangle=90)
plt.show()

# Example 8.3
import matplotlib.pyplot as plt
import numpy as np
y = np.array([35, 25, 25, 15])
mylabels = ["Apples", "Bananas", "Cherries", "Dates"]
myexplode = [0.2, 0, 0, 0]
plt.pie(y, labels=mylabels, explode=myexplode, shadow=True)
plt.show()

# Example 8.4
import matplotlib.pyplot as plt
import numpy as np
y = np.array([35, 25, 25, 15])
mylabels = ["Apples", "Bananas", "Cherries", "Dates"]
mycolors = ["black", "hotpink", "b", "#4CAF50"]
plt.pie(y, labels=mylabels, colors=mycolors, autopct='%1.1f%%')
plt.legend(title="Four Fruits:")
plt.show()

# Security and Privacy
Pastikan label kategori dan proporsi tidak membuka data keuangan atau pengguna yang bersifat rahasia.

# Technical Summary
Menormalisasi array input menjadi sudut sektor lingkaran pada kanvas 2D.

# Specifications
Mendukung pemisahan irisan (explode), sudut awal (startangle), format persentase, dan legenda.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_pie_charts.asp