# Modules – Latihan Kode

## Soal 1
Import module `math` dengan alias `m`, lalu cetak akar dari 49.

```python
import math as m
print(m.sqrt(49))  # 7.0
```

## Soal 2
Ambil hanya `choice` dari module `random`, lalu pilih satu warna secara acak.

```python
from random import choice
print(choice(["merah", "biru", "hijau"]))
```

## Soal 3
Buat `hitung.py` berisi fungsi `tambah`, lalu pakai di file lain.

```text
# hitung.py
def tambah(a, b):
    return a + b

# main.py
import hitung
print(hitung.tambah(2, 3))  # 5
```
