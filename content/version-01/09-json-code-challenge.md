# JSON – Latihan Kode

## Soal 1
Ambil nilai `kota` dari teks JSON.

```python
import json
teks = '{"nama": "Sari", "kota": "Depok"}'
print(json.loads(teks)["kota"])  # Depok
```

## Soal 2
Ubah list Python menjadi JSON.

```python
import json
print(json.dumps(["apel", "jeruk"]))  # ["apel", "jeruk"]
```

## Soal 3
Cetak dictionary sebagai JSON yang rapi dan key-nya urut.

```python
import json
print(json.dumps({"b": 2, "a": 1}, indent=2, sort_keys=True))
```
