---
date: 2026-12-27T14:00:00+07:00
title: "Python Encapsulation – Code Challenge"
group: "Python"
sorts: 156
terms: "Programing"
owner: Nurul Adzani
description: "Tantangan kode encapsulation di Python: class ScoreBoard dengan atribut private dan method getter."
---

## General

Tantangan ini menguji pemahaman **encapsulation**: menyimpan data sebagai atribut private lalu mengambilnya lewat method getter.

Instruksi:

1. Buat class `ScoreBoard`.
2. Tambahkan `__init__` dengan parameter `score` dan simpan sebagai atribut private.
3. Tambahkan method `get_score` yang mengembalikan nilai score private tersebut.
4. Buat objek `s1` dengan score 0.
5. Cetak score dari `s1`.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Code challenge (latihan interaktif) |
| Keyword/sintaks | `self.__score`, `return`, `print()` |
| Konsep | atribut private dan getter |

## Example

### code snipet 1

**Membuat class `ScoreBoard`**

```python
class ScoreBoard:
  pass
```

Tidak ada output. `pass` hanya pengisi sementara karena class belum punya isi.

### code snipet 2

**Menambah `__init__` dengan atribut private**

```python
class ScoreBoard:
  def __init__(self, score):
    self.__score = score
```

Tidak ada output. `score` disimpan sebagai `__score` (private).

### code snipet 3

**Menambah method `get_score`**

```python
class ScoreBoard:
  def __init__(self, score):
    self.__score = score

  def get_score(self):
    return self.__score
```

Tidak ada output. Method ini baru berjalan saat dipanggil.

### code snipet 4

**Membuat objek `s1`**

```python
class ScoreBoard:
  def __init__(self, score):
    self.__score = score

  def get_score(self):
    return self.__score

s1 = ScoreBoard(0)
```

Tidak ada output. Objek dibuat dengan score awal 0.

### code snipet 5

**Mencetak score `s1`**

```python
class ScoreBoard:
  def __init__(self, score):
    self.__score = score

  def get_score(self):
    return self.__score

s1 = ScoreBoard(0)
print(s1.get_score())
```

Output:

```
0
```

Nilai private diambil lewat `get_score()`, bukan langsung dari `__score`.

## Security and Privacy

- Atribut private (`__score`) mencegah akses langsung secara tidak sengaja, tetapi bukan perlindungan keamanan mutlak karena masih bisa diakses lewat nama hasil name mangling (`_ScoreBoard__score`).
- Untuk data yang benar-benar sensitif, gunakan mekanisme keamanan sebenarnya (enkripsi, hak akses).
- Contoh memakai data fiktif dan tidak memproses data pribadi.

## Technical Summary

- `self.__score` otomatis dinamai ulang menjadi `_ScoreBoard__score` di dalam objek.
- `get_score()` berada di dalam class, sehingga boleh membaca `__score`.
- Tanpa setter, nilai `score` tidak bisa diubah lewat cara resmi setelah objek dibuat.

## Spesifications

- Bahasa: Python 3.
- Struktur program: 1 class, 1 getter, 1 objek.
- Keluaran akhir program lengkap: `0`.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Sintaks class standar, jalan di semua versi Python 3 |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Editor (VS Code, IDLE, editor online W3Schools) | Didukung | Hanya butuh interpreter Python |
| Bahasa OOP lain (Java, C++) | Konsep serupa | Konsepnya sama, sintaksnya berbeda |

## Reference

- W3Schools. (2026). *Python encapsulation code challenge*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_challenges_encapsulation.asp
- W3Schools. (2026). *Python encapsulation*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_encapsulation.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
