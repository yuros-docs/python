## title : Python Matplotlib ##
Groups: Matplotlib - Labels
Sorts : 451
Terms : Programming
Owner : Ahmad Faqih
Description : Menambahkan judul grafik serta label sumbu X dan Y pada Matplotlib.

# General
Label membantu pembaca memahami arti tiap sumbu dan tujuan grafik. Pada Matplotlib, judul ditambahkan dengan plt.title(), label sumbu X dengan plt.xlabel(), dan label sumbu Y dengan plt.ylabel().

# Attributes
Fungsi utama: plt.title(), plt.xlabel(), plt.ylabel()
Parameter umum: fontdict, loc (left, center, right)
Input: teks str dan koordinat numerik list / ndarray

# Example
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.show()

**Example 2.1**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.plot(x, y)
plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.show()

**Example 2.2**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
font1 = {'family': 'serif', 'color': 'blue', 'size': 20}
font2 = {'family': 'serif', 'color': 'darkred', 'size': 15}
plt.title("Sports Watch Data", fontdict=font1)
plt.xlabel("Average Pulse", fontdict=font2)
plt.ylabel("Calorie Burnage", fontdict=font2)
plt.plot(x, y)
plt.show()

**Example 2.3**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.title("Sports Watch Data", loc='left')
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.show()

**Example 2.4**
import numpy as np
import matplotlib.pyplot as plt
x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])
plt.title("Sports Watch Data", loc='right')
plt.xlabel("Average Pulse", loc='left')
plt.ylabel("Calorie Burnage", loc='bottom')
plt.plot(x, y)
plt.show()

## Security and Privacy
Tidak ada pengiriman data ke luar; hindari mencantumkan nama, ID, atau informasi sensitif pada judul/label grafik yang akan dipublikasikan.

## Technical Summary
Menambahkan objek teks ke Axes aktif untuk judul dan label sumbu.

# Specifications
Mendukung kustomisasi fontdict (family, color, size) dan perataan posisi per sumbu.

# Compatibility
kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/matplotlib_labels.asp