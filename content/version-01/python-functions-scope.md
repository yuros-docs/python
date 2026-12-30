---
date: 2026-12-29T09:00:00+07:00
title: "Functions–Scope"
group: "Python"
sorts: 4
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Wilayah berlakunya variabel di Python"
---

---

# Functions – Scope

## General
*Scope* itu wilayah tempat variabel bisa dikenali. Python mencari variabel dengan urutan **LEGB**: Local, Enclosing, Global, Built-in.

## Contoh 1: Local
```python
def f():
    x = 10  # hanya ada di dalam f
    print(x)

f()
```

## Contoh 2: Global
```python
x = 5
def f():
    print(x)

f()
print(x)
```

## Contoh 3: Nama sama, variabel beda
```python
x = 1
def f():
    x = 2
    print(x)  # 2

f()
print(x)  # 1
```

## Contoh 4: Kata kunci global
```python
hitung = 0
def tambah():
    global hitung
    hitung += 1

tambah()
print(hitung)  # 1
```

## Contoh 5: Kata kunci nonlocal
```python
def luar():
    pesan = "awal"
    def dalam():
        nonlocal pesan
        pesan = "diubah"
    dalam()
    return pesan

print(luar())
```


## Attribute
| Atribut | Keterangan |
|---|---|
| `Local` | Variabel di dalam fungsi |
| `Enclosing` | Variabel milik fungsi pembungkus |
| `Global` | Variabel tingkat module |
| `Built-in` | Nama bawaan Python |
| `global` | Mengubah variabel global |
| `nonlocal` | Mengubah variabel fungsi pembungkus |

## Example

### code snipet 1

Local

Variabel `x` hanya dikenal selama fungsi berjalan.

```python
def f():
    x = 10  # hanya ada di dalam f
    print(x)

f()
```

### code snipet 2

Global

Variabel di luar fungsi bisa dibaca dari dalam maupun luar.

```python
x = 5
def f():
    print(x)

f()
print(x)
```

### code snipet 3

Nama sama, variabel beda

Dua variabel bernama `x` ini berbeda karena scope-nya berbeda.

```python
x = 1
def f():
    x = 2
    print(x)  # 2

f()
print(x)  # 1
```

### code snipet 4

Kata kunci global

`global` membuat perubahan berlaku pada variabel di luar fungsi.

```python
hitung = 0
def tambah():
    global hitung
    hitung += 1

tambah()
print(hitung)  # 1
```

### code snipet 5

Kata kunci nonlocal

`nonlocal` mengubah variabel milik fungsi pembungkus.

```python
def luar():
    pesan = "awal"
    def dalam():
        nonlocal pesan
        pesan = "diubah"
    dalam()
    return pesan

print(luar())
```

## Security and Privacy
Batasi variabel global karena dapat diubah dari banyak tempat. Simpan data sensitif dalam scope sesempit mungkin, meskipun scope bukan pengaman data.

## Technical Summary
Pencarian nama mengikuti aturan LEGB. Membaca variabel local sebelum diisi menimbulkan `UnboundLocalError`.

## Spesifications
Scope ditentukan oleh posisi penulisan kode (lexical scoping).

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| global | 2 dan 3 | Didukung |
| nonlocal | 3.0 | Tidak ada di Python 2 |

## Reference
https://www.w3schools.com/python/default.asp

```
