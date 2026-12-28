# Try...Except – Latihan Kode

## Soal 1
Tangani pembagian dengan nol.

```python
try:
    print(10 / 0)
except ZeroDivisionError:
    print("Tidak bisa dibagi nol")
```

## Soal 2
Ubah teks ke angka. Beri pesan kalau gagal, dan selalu cetak "Selesai".

```python
try:
    n = int("abc")
except ValueError:
    print("Itu bukan angka")
else:
    print(n)
finally:
    print("Selesai")
```

## Soal 3
Buat fungsi yang menolak umur negatif.

```python
def cek_umur(umur):
    if umur < 0:
        raise ValueError("Umur tidak valid")
    return umur

try:
    cek_umur(-5)
except ValueError as e:
    print(e)  # Umur tidak valid
```
