---
date: 2026-12-28T21:00:00+07:00
title: Python Modules - Code Challenge
group: Python
sorts: 3
terms: programing
owner: Arinil Haq Ahmad
description: Latihan membuat dan menggunakan module di Python.
---

## General

Materi ini dugunakan untuk mmenguji pemahaman modules Latihan membuat module, seperti cara mengimplementasikan `import`, alias `as`, `dir()`, dan `from ... import`. Penjelasan lebih lengkap merujuk pada materi Modules.

## Attribute

| Nama | Fungsi |
|---|---|
| `import` | Memakai module |
| `as` | Memberi nama lain (alias) pada module |
| `from ... import` | Mengambil sebagian isi module |
| `dir()` | Menampilkan daftar nama dan fungsi di dalam module |
| `platform` | Salah satu module bawaan Python |

## Example

```python
def greeting(name):
  print("Hello, " + name)

person1 = {
  "name": "Kania",
  "age": 17,
  "country": "Korea"
}
```

### code snipet 1-Mengambil data dengan from
```python
from undangan import person1

print(person1["country"])
```

**Penjelasan:** `person1` diambil langsung dari module, lalu ditampilkan negaranya.

**Output:**
```text
Korea
```

### code snipet 2-Mengambil fungsi dengan from
```python
from undangan import greeting

greeting("Kania")
```

**Penjelasan:** Hanya fungsi `greeting` yang diambil dari module.

**Output:**
```text
Hello, Kania
```

### code snipet 3-Mengambil nama dari module
```python
import undangan

print(undangan.person1["name"])
```

**Penjelasan:** Mengambil nama yang tersimpan di `person1`.

**Output:**
```text
Rey
```

### code snipet 4-Memakai alias pada module bawaan
```python
import math as m

print(m.sqrt(25))
```

**Penjelasan:** Module `math` dipanggil dengan nama singkat `m`.

**Output:**
```text
5.0
```

### code snipet 5-Memilih objek secara acak
```python
import random

print(random.choice(["grape", "lemon"]))
```

**Penjelasan:** `random.choice()` memilih satu buah secara acak.

**Contoh output, hasilnya bisa berbeda saat kamu jalankan:**
```text
lemon
```

---

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

Jika memakai `from ... import`, isi module dipanggil tanpa nama module di depannya.

## Spesifications

Tidak ada spesifikasi teknis khusus untuk materi ini.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung |
| MicroPython | `import` didukung, module bawaannya terbatas |
| Windows, macOS, Linux | Didukung, cara `import` sama, hasil `platform.system()` berbeda di tiap sistem |

## Reference

- W3Schools. (n.d.). *Python Modules*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_modules.asp
