---
date: 2026-12-24T09:00:00+07:00
title: set
group: python sets
sorts: 67
terms: programming
owner: tiara sasa sabilah
description: "membahas pengertian dan cara membuat set di python"
---
## General

### Sets
Set dipakai buat nyimpen beberapa nilai dalam satu variabel. Isinya tidak berurutan, tidak punya indeks, dan tidak boleh ada yang dobel. Isi yang udah ada tidak bisa diganti, tapi kita masih bisa nambah atau hapus isinya.

## Attribute
| Fungsi/Perintah | Pengertian |
|---|---|
| `{}` | Membuat set yang ada isinya |
| `set()` | Membuat set, termasuk set kosong |
| `len()` | Menghitung jumlah item |
| `type()` | Melihat tipe data |

## Example
### Example 1: Membuat Set
Set ditulisnya pakai kurung kurawal `{}`.

```python
thisset = {"apple", "banana", "cherry"}
print(thisset)
```

**Example 1.1**

```python
angka = {1, 2, 3}
print(angka)
```

**Example 1.2**

```python
hewan = {"kucing", "ikan"}
print(hewan)
```

**Example 1.3**

```python
huruf = {"a", "b", "c"}
print(huruf)
```

**Example 1.4**

```python
nilai = {70.5, 80.0}
print(nilai)
```

**Example 1.5**

```python
hari = {"Senin", "Selasa"}
print("Senin" in hari)
```

### Example 2: Tidak Boleh Duplikat
Kalau ada nilai yang sama, yang disimpan cuma satu.

```python
thisset = {"apple", "banana", "cherry", "apple"}
print(thisset)
```

**Example 2.1**

```python
angka = {1, 1, 2, 2}
print(angka)
```

**Example 2.2**

```python
nama = {"Andi", "Andi"}
print(len(nama))
```

**Example 2.3**

```python
data = [5, 5, 6]
print(set(data))
```

**Example 2.4**

```python
print({True, 1, 2})  # True dan 1 dianggap sama
```

**Example 2.5**

```python
print({False, 0})  # False dan 0 dianggap sama
```

### Example 3: Panjang Set
`len()` dipakai buat ngitung jumlah isinya.

```python
thisset = {"apple", "banana", "cherry"}
print(len(thisset))
```

**Example 3.1**

```python
print(len({1, 2, 3, 4}))
```

**Example 3.2**

```python
print(len({"a"}))
```

**Example 3.3**

```python
kosong = set()
print(len(kosong))
```

**Example 3.4**

```python
print(len({9, 9, 9}))
```

**Example 3.5**

```python
print(len(set("banana")))
```

### Example 4: Tipe Data dalam Set
Set bisa diisi macam-macam tipe data, asalkan tipenya *hashable*, contohnya teks, angka, sama tuple.

```python
set1 = {"abc", 34, True, 40, "male"}
print(set1)
print(type(set1))
```

**Example 4.1**

```python
print({"apel", "jeruk"})
```

**Example 4.2**

```python
print({1, 5, 7})
```

**Example 4.3**

```python
print({True, False})
```

**Example 4.4**

```python
print({(1, 2), (3, 4)})  # tuple boleh
```

**Example 4.5**

```python
print({"Sari", 17, 3.5})
```

### Example 5: Constructor set()
Set juga bisa dibuat pakai `set()`. Kalau mau bikin set kosong harus pakai `set()`, soalnya `{}` itu dianggap dictionary.

```python
thisset = set(("apple", "banana", "cherry"))
print(thisset)
```

**Example 5.1**

```python
print(set([1, 2, 3]))
```

**Example 5.2**

```python
print(set("halo"))
```

**Example 5.3**

```python
print(set(range(5)))
```

**Example 5.4**

```python
kosong = set()
print(type(kosong))
```

**Example 5.5**

```python
t = ("x", "y", "x")
print(set(t))
```

## Security and Privacy
Tidak ada dampak khusus, cuma perlu diingat set itu tidak mengacak data.

## Technical Summary
mengecek suatu nilai ada di dalam set itu rata-rata waktunya O(1), urutan tampilan isi set bisa beda-beda.

## Spesifications
Set itu tipe data bawaan Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python sets*. https://www.w3schools.com/python/python_sets.asp