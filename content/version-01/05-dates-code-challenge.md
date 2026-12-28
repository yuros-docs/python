# Dates – Latihan Kode

## Soal 1
Cetak tahun sekarang.

```python
import datetime
print(datetime.datetime.now().year)
```

## Soal 2
Buat tanggal 1 Januari 2027, lalu cetak nama harinya.

```python
import datetime
d = datetime.datetime(2027, 1, 1)
print(d.strftime("%A"))  # Friday
```

## Soal 3
Tampilkan 5 Maret 2026 dengan format `05-03-2026`.

```python
import datetime
d = datetime.datetime(2026, 3, 5)
print(d.strftime("%d-%m-%Y"))
```
