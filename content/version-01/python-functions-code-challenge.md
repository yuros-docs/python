---
date: 2026-12-29T09:00:00+07:00
title: "Functions–Latihan Kode"
group: "Python"
sorts: 9
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Latihan kode materi fungsi"
---

---

# Functions – Latihan Kode

## General
Latihan ini berisi lima soal beserta jawabannya untuk menguji pemahaman materi.

## Soal 1
Buat fungsi luas persegi panjang.

**Jawaban:**
```python
def luas(p, l):
    return p * l

print(luas(4, 3))  # 12
```

## Soal 2
Buat fungsi sapaan dengan nama default `Teman`.

**Jawaban:**
```python
def sapa(nama="Teman"):
    return "Halo " + nama

print(sapa())
```

## Soal 3
Cari angka terbesar dari argument yang jumlahnya bebas.

**Jawaban:**
```python
def terbesar(*angka):
    return max(angka)

print(terbesar(3, 9, 2))  # 9
```

## Soal 4
Urutkan data berdasarkan umur pakai lambda.

**Jawaban:**
```python
orang = [("Ani", 22), ("Budi", 19)]
print(sorted(orang, key=lambda o: o[1]))
```

## Soal 5
Buat generator bilangan genap sampai n.

**Jawaban:**
```python
def genap(n):
    for i in range(2, n + 1, 2):
        yield i

print(list(genap(10)))

## Attribute
| Atribut | Keterangan |
|---|---|
| `def` | Kata kunci untuk membuat fungsi |
| `Nama fungsi` | Identitas untuk memanggil fungsi |
| `return` | Mengirim hasil ke pemanggil |
| `pass` | Pengisi badan fungsi yang masih kosong |
| `__name__` | Menyimpan nama fungsi |

## Example

### code snipet 1

Buat fungsi luas persegi panjang.

Dua parameter dikalikan lalu hasilnya dikembalikan.

```python
def luas(p, l):
    return p * l

print(luas(4, 3))  # 12
```

### code snipet 2

Buat fungsi sapaan dengan nama default `Teman`.

Nilai default dipakai saat fungsi dipanggil tanpa argument.

```python
def sapa(nama="Teman"):
    return "Halo " + nama

print(sapa())
```

### code snipet 3

Cari angka terbesar dari argument yang jumlahnya bebas.

`*angka` menampung semua argument, lalu `max()` mengambil yang terbesar.

```python
def terbesar(*angka):
    return max(angka)

print(terbesar(3, 9, 2))  # 9
```

### code snipet 4

Urutkan data berdasarkan umur pakai lambda.

Lambda mengambil elemen kedua (umur) sebagai dasar urutan.

```python
orang = [("Ani", 22), ("Budi", 19)]
print(sorted(orang, key=lambda o: o[1]))
```

### code snipet 5

Buat generator bilangan genap sampai n.

Perulangan melangkah dua-dua dan memberikan tiap angka dengan `yield`.

```python
def genap(n):
    for i in range(2, n + 1, 2):
        yield i

print(list(genap(10)))
```

## Security and Privacy
Periksa input sebelum diproses. Jangan menulis kata sandi atau data pribadi langsung di dalam kode, dan jangan mencetaknya ke log.

## Technical Summary
Fungsi adalah objek, sehingga dapat disimpan ke variabel atau dikirim ke fungsi lain. Fungsi tanpa `return` menghasilkan `None`.

## Spesifications
Pernyataan `def` mendefinisikan fungsi saat baris tersebut dijalankan. Badan fungsi baru dieksekusi ketika dipanggil.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| def dan return | Semua versi | Didukung |
| Anotasi tipe | 3.0 | Tidak diperiksa saat program berjalan |

## Reference
https://www.w3schools.com/python/default.asp
