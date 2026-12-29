## title : Python Machine Learning ##
Groups: Machine Learning - Standard Deviation
Sorts : 460
Terms : Programming
Owner : Ahmad Faqih
Description : Mengukur penyebaran data numerik menggunakan standar deviasi dan varians di NumPy.

# General
Standard deviation (simpangan baku) menunjukkan seberapa jauh nilai-nilai data menyebar dari rata-ratanya. Nilai kecil berarti data dekat ke mean; nilai besar berarti data tersebar luas.

# Attributes
Fungsi utama: numpy.std(), numpy.var()
Parameter umum: ddof
Input: array numerik list / ndarray

# Example 
import numpy
speed = [86, 87, 88, 86, 87, 85, 86]
x = numpy.std(speed)
print(x)

**Example 11.1**
import numpy
speed = [32, 111, 138, 28, 59, 77, 97]
x = numpy.std(speed)
print(x)

**Example 11.2**
import numpy
speed = [32, 111, 138, 28, 59, 77, 97]
x = numpy.var(speed)
print(x)

**Example 11.3**
import numpy as np
data = np.array([32, 111, 138, 28, 59, 77, 97])
std_val = np.std(data)
var_val = np.var(data)
print("Std:", std_val, "| sqrt(var):", np.sqrt(var_val))

**Example 11.4**
import numpy as np
a = np.array([10, 10, 10, 10])
b = np.array([0, 5, 15, 20])
print("Std A:", np.std(a))
print("Std B:", np.std(b))

# Security and Privacy
Tidak ada pengiriman data ke luar; hindari mencetak data sensitif di log atau output.

# Technical Summary
Menghitung akar kuadrat dari varians untuk mengukur dispersi data.

# Specifications
Mendukung pengaturan degrees of freedom (ddof) untuk sampel maupun populasi.

# Compatibility
Kompatibel dengan Python 3.x, NumPy, dan Pandas.

# Reference
https://www.w3schools.com/python/python_ml_standard_deviation.asp