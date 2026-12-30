---
date: 2026-12-28T21:00:00+07:00
title: Python JSON - Code Challenge
group: Python
sorts: 9
terms: programing
owner: Arinil Haq Ahmad
description: Latihan membaca dan membuat data JSON memakai loads() dan dumps().
---

## General

Latihan ini menguji cara membaca JSON dengan `loads()` dan membuat JSON dengan `dumps()`. Penjelasan lebih lengkap merujuk pada materi JSON.

## Attribute

| Nama | Fungsi |
|---|---|
| `json.loads()` | Mengubah teks JSON menjadi data Python |
| `json.dumps()` | Mengubah data Python menjadi teks JSON |
| `indent` | Menentukan jarak indentasi supaya mudah dibaca |
| `separators` | Mengganti tanda pemisah |
| `sort_keys` | Mengurutkan key |

## Example

### code snipet 1-Membuat lalu membaca JSON
```python
import json

data = {"name": "Rani", "age": 21}
s = json.dumps(data, sort_keys=True)
print(s)
print(json.loads(s)["name"])
```

**Penjelasan:** Data diubah ke JSON, lalu dibaca lagi untuk mengambil namanya.

**Output:**
```text
{"age": 21, "name": "Rani"}
Rani
```

### code snipet 2-Mengganti tanda pemisah
```python
import json

x = {"buah": "jeruk", "harga": 20000}

print(json.dumps(x, indent=4, separators=(". ", " = ")))
```

**Penjelasan:** Tanda koma diganti titik, dan titik dua diganti sama dengan.

**Output:**
```text
{
    "buah" = "jeruk". 
    "harga" = 20000
}
```

### code snipet 3-Mengambil data dari JSON
```python
import json

x = '{"buah": "melon"}'
print(json.loads(x)["buah"])
```

**Penjelasan:** `loads()` membaca teks JSON, lalu nilai `buah` diambil.

**Output:**
```text
melon
```

### code snipet 4-Mengubah list ke JSON
```python
import json

print(json.dumps(["pepaya", "semangka"]))
```
**Penjelasan:** List Python menjadi array di JSON.

**Output:**
```text
["pepaya", "semangka"]
```

### code snipet 5-Mengubah None ke JSON
```python
import json

print(json.dumps(None))
```

**Penjelasan:** `None` di Python ditulis `null` di JSON.

**Output:**
```text
null
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi selagi tidak menyimpan data pribadi di file yang akan dibagikan.

## Technical Summary

`loads()` membaca teks, `dumps()` menghasilkan teks.

## Spesifications

Tidak ada spesifikasi teknis khusus untuk materi ini.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung lewat module bawaan `json` |
| JavaScript |Didukung, memiliki `JSON.parse()` dan `JSON.stringify()` |
| REST API | JSON umum dipakai untuk bertukar data |
| Tipe `set` dan tanggal | Sebagian, tidak bisa langsung diubah ke JSON |

## Reference

- W3Schools. (n.d.). *Python JSON*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_json.asp
