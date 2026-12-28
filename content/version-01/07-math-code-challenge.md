# Math – Latihan Kode

## Soal 1
Cari nilai terbesar dan terkecil dari `[8, 3, 15, 1]`.

```python
angka = [8, 3, 15, 1]
print(max(angka), min(angka))  # 15 1
```

## Soal 2
Hitung luas lingkaran berjari-jari 7, lalu bulatkan ke atas.

```python
import math
luas = math.pi * pow(7, 2)
print(math.ceil(luas))  # 154
```

## Soal 3
Cetak akar dari nilai mutlak -81.

```python
import math
print(math.sqrt(abs(-81)))  # 9.0
```
