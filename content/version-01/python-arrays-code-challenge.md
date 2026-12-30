---
date: 2026-12-29T09:00:00+07:00
title: "Arrays–Latihan Kode"
group: "Python"
sorts: 13
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Latihan kode materi array"
---

---

## General
Latihan ini berisi lima soal beserta jawabannya untuk menguji pemahaman materi.

## Soal 1
Cetak elemen kedua dari list warna.

**Jawaban:**
```python
warna = ["merah", "biru", "hijau"]
print(warna[1])
```

## Soal 2
Tambahkan `ungu` di akhir list.

**Jawaban:**
```python
warna = ["merah"]
warna.append("ungu")
print(warna)
```

## Soal 3
Hapus angka 20 dari list.

**Jawaban:**
```python
a = [10, 20, 30]
a.remove(20)
print(a)
```

## Soal 4
Hitung rata-rata nilai.

**Jawaban:**
```python
nilai = [80, 90, 100]
print(sum(nilai) / len(nilai))  # 90.0
```

## Soal 5
Urutkan dari besar ke kecil.

**Jawaban:**
```python
a = [4, 1, 7]
a.sort(reverse=True)
print(a)  # [7, 4, 1]
```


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

Cetak elemen kedua dari list warna.

Elemen kedua berada di index 1.

```python
warna = ["merah", "biru", "hijau"]
print(warna[1])
```

### code snipet 2

Tambahkan `ungu` di akhir list.

`append()` menambahkan data di posisi paling akhir.

```python
warna = ["merah"]
warna.append("ungu")
print(warna)
```

### code snipet 3

Hapus angka 20 dari list.

`remove()` menghapus nilai pertama yang cocok.

```python
a = [10, 20, 30]
a.remove(20)
print(a)
```

### code snipet 4

Hitung rata-rata nilai.

Rata-rata adalah total nilai dibagi jumlah data.

```python
nilai = [80, 90, 100]
print(sum(nilai) / len(nilai))  # 90.0
```

### code snipet 5

Urutkan dari besar ke kecil.

`reverse=True` mengurutkan dari besar ke kecil.

```python
a = [4, 1, 7]
a.sort(reverse=True)
print(a)  # [7, 4, 1]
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
https://www.w3schools.com/python/default.asp

