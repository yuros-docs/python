---
date: 2026-12-27T14:00:00+07:00
title: "DSA – Lists and Arrays"
group: "Python - DSA"
sorts: 5
terms: "programing"
owner: Nada Rajwa Insania
description: "List sebagai array dinamis di Python"
---

## General
List di Python berfungsi seperti array yang ukurannya bisa berubah. Kalau isinya angka dengan tipe sama semua, bisa juga pakai modul array.

## Attribute
| Atribut | Keterangan |
|---|---|
| index | Posisi elemen, dimulai dari 0 |
| len() | Jumlah elemen |
| slice | Potongan list [awal:akhir:langkah] |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Membuat dan mengakses

```python
nums = [7, 2, 9, 4]
print(nums[0], nums[-1], nums[1:3])
```

### code snipet 2: Menambah dan menghapus

```python
nums.append(5); nums.insert(1, 8); nums.remove(9)
print(nums, nums.pop())
```

### code snipet 3: Nilai minimum

```python
terkecil = nums[0]
for n in nums:
    if n < terkecil:
        terkecil = n
print(terkecil)
```

### code snipet 4: List comprehension

```python
print([n * n for n in nums if n % 2 == 0])
```

### code snipet 5: Modul array

```python
from array import array
a = array("i", [1, 2, 3])
a.append(4)
print(a)
```

## Security and Privacy
Indeks negatif itu sah di Python, jadi cek dulu indeks yang datang dari pengguna.

## Technical Summary
Ambil lewat indeks O(1), append rata-rata O(1). Sisip atau hapus di depan dan tengah O(n).

## Spesifications
Python 3, hanya pustaka standar. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Cukup pustaka standar |
| Jupyter Notebook | Ya | Jalankan sel berurutan |
| Java, C++, JavaScript | Konsep saja | Sintaks perlu ditulis ulang |

## Reference
- W3Schools. (n.d.). *Lists and Arrays with Python*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_dsa_lists.asp
