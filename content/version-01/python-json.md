---
date: 2026-12-28 16:00:00 +0700
title:  Python JSON
group: Python
sorts: 8
terms: programing
owner: Arinil Haq Ahmad
description: Cara mengubah data Python menjadi JSON dan membacanya kembali.
---

## General

JSON adalah format teks untuk menyimpan dan bertukar data, ditulis dengan gaya object JavaScript. Di Python dipakai module bawaan `json`.

## Attribute

| Nama | Fungsi |
|---|---|
| `json.loads()` | Mengubah teks JSON menjadi data Python |
| `json.dumps()` | Mengubah data Python menjadi teks JSON |
| `indent` | Menentukan jarak indentasi supaya mudah dibaca |
| `separators` | Mengganti tanda pemisah |
| `sort_keys` | Mengurutkan key |

## Example

### code snipet 1-Mengubah JSON ke Python
```python
import json

x = '{ "name":"Josh", "age":21, "city":"Sydney"}'
y = json.loads(x)

print(y["age"])
```

**Penjelasan:** Teks JSON diubah menjadi dictionary, lalu diambil umurnya.

**Output:**
```text
21
```

### code snipet 2-Mengubah dictionary ke JSON
```python
import json

x = {
  "name": "Jessica",
  "age": 14,
  "city": "New York"
}
y = json.dumps(x)

print(y)
```

**Penjelasan:** Dictionary Python diubah menjadi teks JSON.

**Output:**
```text
{"name": "Jessica", "age": 14, "city": "New York"}
```

### code snipet 3-Mengubah berbagai tipe data ke JSON
```python
import json

print(json.dumps({"name": "Chris", "age": 20}))
print(json.dumps(["grape", "apple"]))
print(json.dumps("hello"))
print(json.dumps(15))
```

**Penjelasan:** Dictionary, list, string, dan angka bisa diubah ke JSON.

**Output:**
```text
{"name": "Chris", "age": 20}
["grape", "apple"]
"hello"
15
```

### code snipet 4-Merapikan JSON dan mengganti pemisah
```python
import json

x = {"buah": "anggur", "harga": 30000}

print(json.dumps(x, indent=4))
```
**Penjelasan:** `indent` merapikan tampilan, `separators` mengganti tanda pemisahnya.

**Output:**
```text
{
    "buah" = "anggur". 
    "harga" = 30000
}
```

### code snipet 5-Mengurutkan key JSON
```python
import json

x = {"nama": "mangga", "harga": 20000}

print(json.dumps(x, indent=4, sort_keys=True))
```

**Penjelasan:** `sort_keys=True` mengurutkan key sesuai abjad.

**Output:**
```text
{
    "harga": 20000,
    "nama": "mangga"
}
```

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi selagi tidak menyimpan data pribadi di file yang akan dibagikan.

## Technical Summary

Object JSON menjadi dictionary, array menjadi list. `True`, `False`, `None` menjadi `true`, `false`, `null`.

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
