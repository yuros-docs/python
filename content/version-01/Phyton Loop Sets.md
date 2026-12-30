---
date: 2026-12-24T09:00:00+07:00
title: perulangan set
group: python sets
sorts: 71
terms: programming
owner: tiara sasa sabilah
description: "membahas cara melakukan perulangan pada set di python"
---
## General

### Loop Sets
Semua isi set bisa dibaca pakai perulangan `for`. Karena set tidak punya indeks, isinya tidak bisa dipanggil pakai nomor urut.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Membaca item satu per satu |
| `sorted()` | Mengurutkan item, hasilnya list |
| `enumerate()` | Memberi nomor urut saat perulangan |

## Example
### Example 1: Loop dengan for
Isi set dibaca satu-satu pakai `for`. Urutan yang muncul bisa beda-beda.

```python
thisset = {"apple", "banana", "cherry"}
for x in thisset:
    print(x)
```

**Example 1.1**

```python
for a in {1, 2, 3}:
    print(a)
```

**Example 1.2**

```python
total = 0
for n in {10, 20, 30}:
    total += n
print(total)
```

**Example 1.3**

```python
for h in {"kucing", "ikan"}:
    print(h.upper())
```

**Example 1.4**

```python
for n in {1, 2, 3, 4}:
    if n % 2 == 0:
        print(n, "genap")
```

**Example 1.5**

```python
for i, nama in enumerate(sorted({"Citra", "Andi"}), 1):
    print(i, nama)
```

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
Baca semua isi set waktunya O(n), jadi makin banyak isinya, makin lama juga.

## Spesifications
Set itu *iterable*, jadi bisa langsung dipakai di perulangan `for`.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Loop sets*. https://www.w3schools.com/python/python_sets_loop.asp