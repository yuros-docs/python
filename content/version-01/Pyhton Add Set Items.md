---
date: 2026-12-24T09:00:00+07:00
title: menambahkan item set
group: python sets
sorts: 69
terms: programming
owner: tiara sasa sabilah
description: "membahas cara menambahkan item ke dalam set di python"
---
## General

### Add Set Items
Isi set yang udah ada tidak bisa diganti, tapi kita masih bisa nambahin isi baru.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `add()` | Menambahkan satu item |
| `update()` | Menambahkan banyak item dari set atau iterable lain |

## Example
### Example 1: Menambah Satu Item
Pakai `add()` kalau mau nambah satu nilai aja.

```python
thisset = {"apple", "banana", "cherry"}
thisset.add("orange")
print(thisset)
```

**Example 1.1** 

```python
angka = {1, 2}
angka.add(3)
print(angka)
```

**Example 1.2**

```python
hewan = {"kucing"}
hewan.add("ikan")
print(hewan)
```

**Example 1.3**

```python
kosong = set()
kosong.add("pertama")
print(kosong)
```

**Example 1.4**

```python
data = {5}
data.add(5)  # sudah ada, tidak bertambah
print(data)
```

**Example 1.5**

```python
titik = {(0, 0)}
titik.add((1, 2))
print(titik)
```

### Example 2: Menggabungkan Set Lain
Pakai `update()` kalau mau masukin semua isi dari set lain.

```python
thisset = {"apple", "banana", "cherry"}
tropical = {"pineapple", "mango", "papaya"}
thisset.update(tropical)
print(thisset)
```

**Example 2.1**

```python
a = {1, 2}
a.update({3, 4})
print(a)
```

**Example 2.2**

```python
kelas = {"Andi"}
baru = {"Budi", "Sari"}
kelas.update(baru)
print(kelas)
```

**Example 2.3**

```python
x = {"a", "b"}
x.update({"b", "c"})
print(x)  # "b" tidak dobel
```

**Example 2.4**

```python
s = {1}
s.update({2}, {3})
print(s)
```

**Example 2.5**

```python
warna = {"merah"}
warna.update(set())
print(warna)
```

### Example 3: Menambah dari Iterable Lain
`update()` juga bisa dipakai buat list, tuple, string, dan *iterable* lainnya.

```python
thisset = {"apple", "banana", "cherry"}
mylist = ["kiwi", "orange"]
thisset.update(mylist)
print(thisset)
```

**Example 3.1**

```python
s = {1}
s.update([2, 3])
print(s)
```

**Example 3.2**

```python
s = {"apel"}
s.update(("jeruk", "melon"))
print(s)
```

**Example 3.3**

```python
s = set()
s.update("halo")
print(s)  # per huruf
```

**Example 3.4**

```python
s = {0}
s.update(range(1, 4))
print(s)
```

**Example 3.5**

```python
s = {"id"}
s.update({"nama": "Sari", "umur": 17})
print(s)  # hanya key yang masuk
```

## Security and Privacy
Hati-hati kalau masukin data dari pengguna, mending dicek dulu sebelum ditambahin.

## Technical Summary
`add()` rata-rata waktunya O(1). Kalau `update()`, tergantung seberapa banyak isi yang ditambahin.

## Spesifications
`add()` sama `update()` itu metode bawaan set.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Add set items*. https://www.w3schools.com/python/python_sets_add.asp
