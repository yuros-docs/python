---
date: 2026-12-29T09:00:00+07:00
title: "Functions – *args / **kwargs"
group: "Python"
sorts: 3
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Menerima jumlah argument yang tidak tentu"
---

---

# Functions – *args / **kwargs

## General
`*args` menampung banyak argument posisi jadi **tuple**. `**kwargs` menampung banyak keyword argument jadi **dictionary**. Dipakai kalau jumlah argumentnya belum pasti. Penentunya adalah tanda `*` dan `**`, sedangkan namanya bebas.

## Contoh 1: *args
```python
def daftar(*args):
    print(args)

daftar("a", "b", "c")
```

## Contoh 2: Menjumlahkan semua angka
```python
def total(*angka):
    return sum(angka)

print(total(1, 2, 3, 4))  # 10
```

## Contoh 3: **kwargs
```python
def profil(**data):
    for kunci, nilai in data.items():
        print(kunci, ":", nilai)

profil(nama="Budi", umur=20)
```

## Contoh 4: Digabung
```python
def pesan(meja, *menu, **catatan):
    print(meja, menu, catatan)

pesan(3, "nasi", "teh", pedas=True)
```

## Contoh 5: Membongkar (unpacking)
```python
def jumlah(a, b, c):
    return a + b + c

angka = [1, 2, 3]
data = {"a": 4, "b": 5, "c": 6}
print(jumlah(*angka))  # 6
print(jumlah(**data))  # 15
```

Urutan parameternya: parameter biasa, lalu `*args`, lalu `**kwargs`.


Urutan parameternya: parameter biasa, lalu `*args`, lalu `**kwargs`.

## Attribute
| Atribut | Keterangan |
|---|---|
| `*args` | Menampung argument posisi sebagai tuple |
| `**kwargs` | Menampung argument keyword sebagai dictionary |
| `* saat memanggil` | Membongkar list atau tuple |
| `** saat memanggil` | Membongkar dictionary |

## Example

### code snipet 1

*args

Semua argument terkumpul menjadi satu tuple bernama `args`.

```python
def daftar(*args):
    print(args)

daftar("a", "b", "c")
```

### code snipet 2

Menjumlahkan semua angka

Jumlah angka bebas karena semuanya masuk ke tuple yang dijumlahkan `sum()`.

```python
def total(*angka):
    return sum(angka)

print(total(1, 2, 3, 4))  # 10
```

### code snipet 3

**kwargs

Setiap keyword menjadi pasangan kunci dan nilai di dictionary.

```python
def profil(**data):
    for kunci, nilai in data.items():
        print(kunci, ":", nilai)

profil(nama="Budi", umur=20)
```

### code snipet 4

Digabung

Argument pertama masuk ke `meja`, sisanya ke `menu`, dan yang bernama ke `catatan`.

```python
def pesan(meja, *menu, **catatan):
    print(meja, menu, catatan)

pesan(3, "nasi", "teh", pedas=True)
```

### code snipet 5

Membongkar (unpacking)

Tanda `*` memecah list dan `**` memecah dictionary menjadi argument terpisah.

```python
def jumlah(a, b, c):
    return a + b + c

angka = [1, 2, 3]
data = {"a": 4, "b": 5, "c": 6}
print(jumlah(*angka))  # 6
print(jumlah(**data))  # 15
```

## Security and Privacy
Jangan meneruskan `**kwargs` dari pengguna tanpa disaring karena bisa mengisi opsi yang tidak seharusnya diubah.

## Technical Summary
`args` bertipe `tuple` dan `kwargs` bertipe `dict` yang urutannya mengikuti urutan penulisan.

## Spesifications
Urutan penulisan: parameter biasa, `*args`, parameter keyword saja, lalu `**kwargs`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| *args dan **kwargs | 2 dan 3 | Didukung |
| Urutan kwargs terjaga | 3.6 | Berdasarkan PEP 468 |
| Unpacking lebih dari satu | 3.5 | Berdasarkan PEP 448 |

## Reference
https://www.w3schools.com/python/default.asp

Urutan parameternya: parameter biasa, lalu `*args`, lalu `**kwargs`.
