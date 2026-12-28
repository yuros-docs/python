# Dates (Tanggal)

Tanggal di Python diurus oleh module `datetime`.

## Waktu sekarang
```python
import datetime

sekarang = datetime.datetime.now()
print(sekarang)        # tahun-bulan-hari jam:menit:detik.mikrodetik
print(sekarang.year)   # tahunnya saja
```

## Membuat tanggal sendiri
Urutannya: tahun, bulan, hari. Jam, menit, dan detik boleh dikosongkan (dianggap 0).

```python
import datetime
x = datetime.datetime(2026, 8, 17)
print(x)  # 2026-08-17 00:00:00
```

## Mengatur tampilan dengan strftime()
```python
import datetime
x = datetime.datetime(2026, 8, 17, 14, 5, 9)
print(x.strftime("%d/%m/%Y"))  # 17/08/2026
print(x.strftime("%A, %B"))    # Monday, August
```

| Kode | Artinya |
|---|---|
| `%a` / `%A` | Nama hari pendek / lengkap |
| `%w` | Hari dalam angka (0 = Minggu) |
| `%d` | Tanggal (01-31) |
| `%b` / `%B` | Nama bulan pendek / lengkap |
| `%m` | Bulan angka |
| `%y` / `%Y` | Tahun 2 digit / 4 digit |
| `%H` / `%I` | Jam format 24 / 12 |
| `%p` | AM atau PM |
| `%M` | Menit |
| `%S` | Detik |
| `%f` | Mikrodetik |
| `%z` / `%Z` | Selisih UTC / nama zona waktu |
| `%j` | Hari ke berapa dalam setahun |
| `%U` / `%W` | Minggu ke berapa (mulai Minggu / Senin) |
| `%c` | Tanggal dan jam versi lokal |
| `%C` | Abad |
| `%x` / `%X` | Tanggal / jam versi lokal |
| `%%` | Tanda persen |
| `%G`, `%u`, `%V` | Tahun, hari (1-7), dan minggu versi ISO 8601 |
