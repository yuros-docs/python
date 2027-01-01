---
date: 2026-12-24T09:00:00+07:00
title: perbarui tuple
group: tuple python
sorts: 1
terms: programming
owner: tiara sasa sabilah
description: "membahas cara memperbarui isi tuple dalam python"
---

## General

### Update Tuples
Tuple merupakan tipe data dalam Python yang bersifat *immutable*, yang berarti isi tuple tidak bisa diubah, ditambahkan, ataupun dihapus secara langsung setelah dibuat. Meskipun begitu, ada cara untuk mengatasinya, yaitu mengubahnya menjadi list terlebih dahulu. Setelah isi list diperbarui, list tersebut bisa diubah kembali menjadi tuple.

## Attribute

| Fungsi | Pengertian |
|---|---|
| `list()` | Mengubah tuple menjadi list |
| `tuple()` | Mengubah list kembali menjadi tuple |
| `append()` | Menambahkan item ke dalam list |
| `remove()` | Menghapus item tertentu dari list |
| `+=` | Menggabungkan tuple dengan tuple lainnya |
| `del` | Menghapus tuple secara keseluruhan |

## Example

### Example 1: Mengubah Nilai Tuple

```python
x = ("apple", "banana", "cherry")
y = list(x)
y[1] = "kiwi"
x = tuple(y)

print(x)
```

**Example 1.1**

```python
buah = ("apel", "pisang")
data = list(buah)
data[0] = "mangga"
buah = tuple(data)
print(buah)
```

**Example 1.2**

```python
warna = ("merah", "hijau", "biru")
data = list(warna)
data[-1] = "kuning"
warna = tuple(data)
print(warna)
```

**Example 1.3**

```python
nilai = (70, 80, 90)
data = list(nilai)
data[0] += 5
nilai = tuple(data)
print(nilai)
```

**Example 1.4**

```python
angka = (1, 2, 3, 4)
data = list(angka)
data[1:3] = [20, 30]
angka = tuple(data)
print(angka)
```

**Example 1.5**

```python
kota = ("bogor", "depok")
data = list(kota)
data[0] = data[0].upper()
kota = tuple(data)
print(kota)
```

### Example 2: Tambah Item

```python
thistuple = ("apple", "banana", "cherry")
y = list(thistuple)
y.append("orange")
thistuple = tuple(y)

print(thistuple)
```

**Example 2.1**

```python
hewan = ("kucing", "ikan")
data = list(hewan)
data.append("burung")
hewan = tuple(data)
print(hewan)
```

**Example 2.2**

```python
angka = (1, 2)
data = list(angka)
data.append(3)
angka = tuple(data)
print(angka)
```

**Example 2.3**

```python
hari = ("Senin", "Rabu")
data = list(hari)
data.insert(1, "Selasa")
hari = tuple(data)
print(hari)
```

**Example 2.4**

```python
skor = (10, 20)
data = list(skor)
data.extend([30, 40])
skor = tuple(data)
print(skor)
```

**Example 2.5**

```python
nama = ()
data = list(nama)
data.append("Andi")
nama = tuple(data)
print(nama)
```

### Example 3: Menambahkan Tuple ke Tuple

```python
thistuple = ("apple", "banana", "cherry")
y = ("orange",)
thistuple += y

print(thistuple)
```

**Example 3.1**

```python
angka = (1, 2)
angka += (3,)
print(angka)
```

**Example 3.2**

```python
buah = ("apel",)
buah += ("jeruk", "melon")
print(buah)
```

**Example 3.3**

```python
a = ("a", "b")
b = ("c", "d")
a += b
print(a)
```

**Example 3.4**

```python
antrian = ("Budi", "Citra")
antrian = ("Andi",) + antrian
print(antrian)
```

**Example 3.5**

```python
data = ()
data += (True,)
print(data)
```

### Example 4: Hapus Item

```python
thistuple = ("apple", "banana", "cherry")
y = list(thistuple)
y.remove("apple")
thistuple = tuple(y)

print(thistuple)
```

**Example 4.1**

```python
hewan = ("kucing", "ikan", "burung")
data = list(hewan)
data.remove("ikan")
hewan = tuple(data)
print(hewan)
```

**Example 4.2**

```python
angka = (10, 20, 30)
data = list(angka)
data.pop()
angka = tuple(data)
print(angka)
```

**Example 4.3**

```python
warna = ("merah", "hijau", "biru")
data = list(warna)
data.pop(0)
warna = tuple(data)
print(warna)
```

**Example 4.4**

```python
huruf = ("a", "b", "c", "d")
data = list(huruf)
del data[1:3]
huruf = tuple(data)
print(huruf)
```

**Example 4.5**

```python
nilai = (50, 60, 50)
data = list(nilai)
data.remove(50)  # hanya 50 pertama yang terhapus
nilai = tuple(data)
print(nilai)
```

### Example 5: del

```python
thistuple = ("apple", "banana", "cherry")
del thistuple
print(thistuple)  # error karena tuple sudah dihapus
```

**Example 5.1**

```python
angka = (1, 2, 3)
del angka
```

**Example 5.2**

```python
buah = ("apel",)
warna = ("merah",)
del buah, warna
```

**Example 5.3**

```python
data = ((1, 2), (3, 4))
del data
```

**Example 5.4**

```python
kosong = ()
del kosong
```

**Example 5.5**

```python
kota = ("Bogor",)
del kota
try:
    print(kota)
except NameError:
    print("Tuple sudah dihapus")
```

## Security and Privacy
Tidak ada dampak khusus, hanya saja tuple tidak mengenkripsi atau menyembunyikan data yang disimpan di dalamnya.

## Technical Summary
Proses mengubah tuple sebenarnya dilakukan dengan membuat objek tuple baru, bukan mengubah tuple lama secara langsung. Semakin banyak item di dalam tuple, semakin banyak data yang perlu diproses. Proses ini memiliki kompleksitas waktu O(n).

## Spesifications
Tuple adalah tipe data bawaan Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Update tuples*. https://www.w3schools.com/python/python_tuples_update.asp
