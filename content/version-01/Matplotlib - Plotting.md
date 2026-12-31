## title : Python Matplotlib ##
Groups: Matplotlib - Plotting
Sorts : 448
Terms : Programming
Owner : Abdul malikul mulki
Description : Menggambar garis penghubung antar titik koordinat (x, y) menggunakan plt.plot().

# General
Fungsi plt.plot() dipakai untuk menggambar garis dari satu titik ke titik berikutnya berdasarkan array X dan Y, atau hanya Y jika X diabaikan.

# Attributes
Fungsi utama: plt.plot(x, y)
Argumen opsional: format string ('o', '--'), linewidth
Input: Python list atau NumPy ndarray

# Example
import matplotlib.pyplot as plt
import numpy as np
xpoints = np.array([1, 8])
ypoints = np.array([3, 10])
plt.plot(xpoints, ypoints)
plt.show()

**Example 13.1**
import matplotlib.pyplot as plt
import numpy as np
xpoints = np.array([1, 8])
ypoints = np.array([3, 10])
plt.plot(xpoints, ypoints, 'o')
plt.show()

**Example 13.2**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10, 5, 7])
plt.plot(ypoints)
plt.show()

**Example 13.3**
import matplotlib.pyplot as plt
x = [1, 2, 3, 4]
y = [2, 5, 3, 8]
plt.plot(x, y)
plt.show()

**Example 13.4**
import matplotlib.pyplot as plt
import numpy as np
x = np.array([1, 2, 6, 8])
y = np.array([3, 8, 1, 10])
plt.plot(x, y)
plt.show()

# Security and Privacy
Periksa isi grafik sebelum dibagikan agar koordinat atau tren dari dataset sensitif tidak ikut terekspos.

# Technical Summary
Menghubungkan titik berurutan menjadi koleksi garis 2D pada koordinat data.

# Specifications
Memerlukan panjang array X dan Y yang sama bila keduanya disertakan.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_plotting.asp