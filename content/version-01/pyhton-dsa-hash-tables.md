---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Hash Tables"
group: "Python - DSA"
sorts: 9
terms: "programing"
owner: Nada Rajwa Insania
description: "Penyimpanan data berbasis fungsi hash"
---

## General
Hash table mengubah key menjadi nomor bucket, sehingga data bisa dicari tanpa memeriksa satu per satu. dict dan set di Python bekerja seperti ini.

## Attribute
| Atribut | Keterangan |
|---|---|
| key | Kunci, harus hashable |
| value | Nilai yang disimpan |
| bucket | Wadah hasil hash |
| collision | Beberapa key pada bucket sama |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: dict

```python
nilai = {"Ani": 90}
nilai["Budi"] = 85
print(nilai.get("Ani"), nilai.get("Citra", 0))
```

### code snipet 2: set

```python
email = {"a@example.com"}
print("a@example.com" in email)
```

### code snipet 3: Fungsi hash sederhana

```python
def hash_func(key, n=10):
    return sum(map(ord, key)) % n
print(hash_func("Ani"))
```

### code snipet 4: Chaining

```python
table = [[] for _ in range(10)]
def put(k, v):
    b = table[hash_func(k)]
    for i, (key, _) in enumerate(b):
        if key == k:
            b[i] = (k, v); return
    b.append((k, v))
put("ab", 1); put("ba", 2)
print(table[hash_func("ab")])
```

### code snipet 5: Hitung frekuensi

```python
from collections import Counter
print(Counter("banana"))
```

## Security and Privacy
hash() bawaan bukan untuk urusan keamanan. Untuk password pakai hashlib.scrypt atau sejenisnya, lengkap dengan salt.

## Technical Summary
Rata-rata O(1), bisa jadi O(n) kalau banyak collision.

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Hash Tables with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_hashtables.asp
