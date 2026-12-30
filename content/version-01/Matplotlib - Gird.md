## title : Python Matplotlib
Groups: Matplotlib - Grid
Sorts : 452
Terms : Programming
Owner : Ahmad Faqih
Description : Menampilkan garis kisi (grid lines) pada grafik Matplotlib untuk mempermudah pembacaan nilai.

# General 
Grid lines menampilkan garis bantu horizontal dan/atau vertikal di belakang plot agar pembacaan nilai terhadap sumbu X dan Y lebih mudah dibaca. Fungsi utamanya adalah plt.grid()

# Attributes
Fungsi utama: plt.grid()
Parameter umum: axis ('x', 'y', 'both'), color, linestyle, linewidth
Input: teks str dan koordinat numerik list / ndarray

# Example
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.grid()
plt.show()

**Example 3.1**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.grid(axis='x')
plt.show()

**Example 3.2**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.grid(axis='y')
plt.show()

**Example 3.3**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.grid(color='green', linestyle='--', linewidth=0.5)
plt.show()

**Example 3.4**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.grid(True, which='both', axis='both', linestyle=':', linewidth=0.8)
plt.show()

## Security and Privacy
Tidak ada pengiriman data ke luar; pastikan dataset yang dipakai sudah divalidasi dan tidak memuat informasi sensitif.

## Technical Summary
Mengaktifkan garis kisi mayor atau minor pada objek Axes aktif.

## Specifications
Mendukung pemilihan sumbu (x, y, both) serta kustomisasi warna, gaya garis, dan ketebalan.

## Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

## Reference
https://www.w3schools.com/python/matplotlib_grid.asp