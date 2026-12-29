title : Python Matplotib
Groups: Matplotib -Line
Sorts : 1
Terms : Programming
Owner :  Ahmad Faqih
Description : Membuat grafik garis (line plot) pada Matplotlib menggunakan array/list titik koordinat.

# General
Line plot digunakan untuk menggambar garis penghubung antar titik data pada bidang 2D, misalnya untuk melihat tren kenaikan atau penurunan nilai. Pada W3Schools, fungsi utamanya adalah plt.plot().

# Attributes
Fungsi utama: matplotlib.pyplot.plot(x, y)
Parameter umum: marker, linestyle (ls), linewidth (lw), color (c)
Input: Python list atau NumPy ndarray

# Example
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, linestyle = 'dotted')
plt.show()

**Example 1.1**
import matplotlib.pyplot as plt
import numpy as np
xpoints = np.array([1, 8])
ypoints = np.array([3, 10])
plt.plot(xpoints, ypoints, 'o')
plt.show()

**Example 1.2**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10, 5, 7])
plt.plot(ypoints)
plt.show()

**Example 1.3**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, marker='o')
plt.show()

**Example 1.4**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, linestyle='dotted', color='r', linewidth='2')
plt.show()

# Security and Privacy
Eksekusi plotting berjalan lokal; hindari memuat dataset atau skrip eksternal yang tidak tepercaya serta periksa isi grafik sebelum dibagikan.

# Technical Summary
Memetakan pasangan koordinat $(x_i, y_i)$ menjadi segmen garis/marker pada kanvas pyplot.

# Specifications
Mendukung list/array 1D dengan panjang yang sama (jika x dan y diberikan) dan berbagai backend ekspor.

# Compatibility
kompatibel dengan Python 3.x, NumPy, dan Pandas.

