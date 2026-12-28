# RegEx – Latihan Kode

## Soal 1
Ambil semua angka dari teks.

```python
import re
print(re.findall(r"\d+", "Beli 3 apel dan 12 jeruk"))  # ['3', '12']
```

## Soal 2
Cek apakah teks diawali "Saya" dan diakhiri "Python".

```python
import re
print(bool(re.search("^Saya.*Python$", "Saya suka Python")))  # True
```

## Soal 3
Ganti semua spasi dengan garis bawah.

```python
import re
print(re.sub(r"\s", "_", "belajar regex itu seru"))
```
