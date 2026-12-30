---
date: 2026-12-29T09:00:00+07:00
title: "Arrays"
group: "Python"
sorts: 12
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Menyimpan banyak nilai dengan list sebagai array"
---

---

# Arrays

## General
*Array* menyimpan banyak nilai dalam satu variabel. Python tidak punya tipe array bawaan seperti bahasa lain, jadi biasanya pakai **list**. Untuk array angka yang serius, ada module `array` atau library NumPy. Index mulai dari 0.


## Attribute
| Atribut | Keterangan |
|---|---|
| `Index` | Posisi elemen, mulai dari 0 |
| `len()` | Jumlah elemen |
| `append(), insert(), extend()` | Menambah elemen |
| `pop(), remove(), clear()` | Menghapus elemen |
| `sort(), reverse()` | Mengatur urutan |
| `copy(), count(), index()` | Menyalin, menghitung, mencari |

## Example

### code snipet 1

Membuat dan mengakses

Index 0 adalah elemen pertama dan index -1 elemen terakhir.

```python
mobil = ["Toyota", "Honda", "Suzuki"]
print(mobil[0])
print(mobil[-1])
```

### code snipet 2

Mengubah dan menghitung panjang

Elemen diganti lewat index, dan `len()` menghitung jumlahnya.

```python
mobil = ["Toyota", "Honda"]
mobil[0] = "Daihatsu"
print(mobil, len(mobil))
```

### code snipet 3

Perulangan

Perulangan `for` membaca elemen satu per satu.

```python
for m in ["Toyota", "Honda"]:
    print(m)
```

### code snipet 4

Menambah dan menghapus

`append()` menambah di akhir, `pop()` menghapus berdasarkan posisi, dan `remove()` berdasarkan nilai.

```python
a = [1, 2, 3]
a.append(4)
a.pop(0)
a.remove(3)
print(a)  # [2, 4]
```

### code snipet 5

Method lainnya

Method bawaan list untuk menyalin, menambah, menghitung, mencari, mengurutkan, membalik, dan mengosongkan.

```python
a = [3, 1, 2]
b = a.copy()
a.extend([2, 5])
a.insert(0, 9)
print(a.count(2), a.index(1))
a.sort()
a.reverse()
print(a, b)
a.clear()
print(a)
```

## Security and Privacy
Periksa index dari pengguna. Index negatif dianggap sah oleh Python sehingga perlu ditolak jika tidak diinginkan.

## Technical Summary
List dapat berisi tipe campuran. Module `array` hanya menerima satu jenis data sesuai type code.

## Spesifications
List adalah urutan yang dapat diubah (mutable). Akses di luar batas menimbulkan `IndexError`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| list | Semua versi | Didukung |
| clear() dan copy() | 3.3 | Tidak ada di versi lama |
| module array | 2 dan 3 | Bagian dari pustaka standar |
| NumPy | Library terpisah | Perlu dipasang |

## Reference
W3Schools. (n.d.). Python arrays. Retrieved December 28, 2026, from https://www.w3schools.com/python/python_arrays.asp
