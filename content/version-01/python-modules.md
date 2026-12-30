---
date: 2026-12-28T21:00:00+07:00
title: Python Modules
group: Python
sorts: 2
terms: programing
owner: Arinil Haq Ahmad
description: Penjelasan tentang cara membuat dan memakai module di Python.
---

## General

Module adalah file berisi kode Python (misalnya fungsi atau variabel) yang bisa dipakai di program lain. File module harus berakhiran `.py`. Sedangkan nama filenya tidak ada aturan khusus.

## Attribute

| Nama | Fungsi |
|---|---|
| `import` | Memakai module |
| `as` | Memberi nama lain (alias) pada module |
| `from ... import` | Mengambil sebagian isi module |
| `dir()` | Menampilkan daftar nama dan fungsi di dalam module |
| `platform` | Salah satu module bawaan Python |

## Example

Menyimpan sebuah file dengan nama `undangan.py`.
```python
def greeting(name):
  print("Hello, " + name)

person1 = {
  "name": "Kevin",
  "age": 20,
  "country": "Indonesia"
}
```

### code snipet 1-Memanggil fungsi dari module
```python
import undangan

undangan.greeting("Kevin")
```

**Penjelasan:** Fungsi `greeting` ada di `undangan.py`, lalu dipanggil dari program ini.

**Output:**
```text
Hello, Kevin
```

### code snipet 2-Mengambil variabel dari module
```python
import undangan

a = undangan.person1["age"]
print(a)
```

**Penjelasan:** Mengambil nilai `age` dari dictionary `person1` di dalam module.

**Output:**
```text
20
```

### code snipet 3-Memakai alias
```python
import undangan as und

a = und.person1["name"]
print(a)
```

**Penjelasan:** Nama `undangan` disingkat menjadi `und` supaya lebih pendek.

**Output:**
```text
Kevin
```

### code snipet 4-Mengambil sebagian isi dengan from
```python
from undangan import person1

print(person1["country"])
```

**Penjelasan:** Hanya `person1` yang diambil, jadi tidak perlu menulis `undangan.` di depannya.

**Output:**
```text
Indonesia
```

### code snipet 5-Melihat isi module dengan dir()
```python
import platform

x = dir(platform)
print(x)
```

**Penjelasan:** `dir()` menampilkan semua nama yang ada di dalam module `platform`.

**Output:** Belum terlihat

## Security and Privacy

Tidak ada dampak khusus ke keamanan atau privasi.

## Technical Summary

Module membantu memecah program menjadi beberapa file supaya rapi dan kodenya bisa dipakai berulang. Isi module dipanggil dengan `nama_module.nama_isi`, kecuali jika diambil dengan `from ... import`.

## Spesifications

Tidak ada spesifikasi teknis khusus untuk materi ini.

## Compability

| Teknologi | Keterangan |
|---|---|
| Python 3 | Didukung |
| Python 2 | `import` didukung, sebagian nama module bawaan berbeda |
| MicroPython | `import` didukung, tapi module bawaannya terbatas |
| Windows, macOS, Linux | Didukung, cara `import` sama, hasil `platform.system()` berbeda di tiap sistem |

## Reference

- W3Schools. (n.d.). *Python Modules*. Diakses 28 Desember 2026, dari https://www.w3schools.com/python/python_modules.asp
