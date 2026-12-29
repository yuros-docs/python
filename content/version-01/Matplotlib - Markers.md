## title : Python Matplotlib ##
Groups: Matplotlib - Markers
Sorts : 449
Terms : Programming
Owner : Abdul malikul mulki
Description : Menandai setiap titik data pada grafik Matplotlib menggunakan parameter marker.

# General
Marker digunakan untuk menekankan posisi tiap titik data pada plot, misalnya lingkaran ('o'), bintang ('*'), atau silang ('x'), serta dapat diatur ukuran dan warnanya.

# Attributes
Parameter utama: marker
Gaya umum: 'o', '*', '.', 'x', 's', 'D'
Kustomisasi tambahan: markersize (ms), markeredgecolor (mec), markerfacecolor (mfc)

# Example
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, marker='o')
plt.show()

**Example 14.1**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, marker='*')
plt.show()

**Example 14.2**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, 'o:r')
plt.show()

**Example 14.3**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, marker='o', ms=20)
plt.show()

**Example 14.4**
import matplotlib.pyplot as plt
import numpy as np
ypoints = np.array([3, 8, 1, 10])
plt.plot(ypoints, marker='o', ms=15, mec='r', mfc='g')
plt.show()

# Security and Privacy
Tidak ada pengiriman data keluar; pastikan data yang diplot tidak memuat informasi rahasia.

# Technical Summary
Merender simbol penanda pada tiap verteks garis sesuai properti gaya marker.

# Specifications
Mendukung format string gabungan (marker|line|color) serta kontrol warna tepi dan isi terpisah.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_markers.asp