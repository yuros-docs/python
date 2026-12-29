---
date: 2026-12-26T05:00:00+07:00
title: "python none"
group: "python"
sorts: 134
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about none in the python programming language"
---

## General

`None` adalah konstanta khusus di Python yang menandakan tidak adanya nilai. Tipe datanya adalah `NoneType`, dan `None` merupakan satu-satunya objek dari tipe tersebut. Berbeda dengan angka `0` atau teks kosong `""`, `None` benar-benar berarti kosong.

### NoneType
Variabel dapat diberi nilai `None` untuk menandakan tidak ada nilai atau belum diatur.
```python
x = None
print(x)
```

Gunakan `type()` untuk melihat tipe data dari nilai `None`.
```python
x = None
print(type(x))
```
Outputnya adalah `<class 'NoneType'>`.

### Membandingkan dengan None
Untuk membandingkan suatu nilai dengan `None`, gunakan operator identitas `is` atau `is not`.

Contoh menggunakan `is`:
```python
result = None
if result is None:
  print("No result yet")
else:
  print("Result is ready")
```

Contoh menggunakan `is not`:
```python
result = None
if result is not None:
  print("Result is ready")
else:
  print("No result yet")
```

### True atau False
Dalam konteks boolean, `None` bernilai `False`.
```python
print(bool(None))
```
Outputnya adalah `False`.

### Fungsi yang Mengembalikan None
Fungsi yang tidak memiliki perintah `return` secara eksplisit akan mengembalikan `None` secara otomatis.
```python
def myfunc():
  x = 5

x = myfunc()
print(x)
```
Outputnya adalah `None`.

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `None` | Konstanta khusus untuk menandakan tidak adanya nilai atau belum diatur. |
| `NoneType` | Tipe data bawaan milik nilai `None`. |
| `type()` | Fungsi untuk mengecek tipe data suatu nilai, hasilnya `<class 'NoneType'>` untuk `None`. |
| `is` / `is not` | Operator identitas untuk membandingkan suatu nilai dengan `None`. |
| `bool()` | Fungsi untuk menguji kebenaran nilai; `bool(None)` menghasilkan `False`. |
| `return` | Jika tidak ditulis atau tidak diberi nilai, fungsi otomatis mengembalikan `None`. |


## Example

### code snipet 1
```python
nama_pengguna = None
if nama_pengguna is None:
  print("Nama belum diisi")
nama_pengguna = "Budi"
print(nama_pengguna)
```
Hasil:
```text
Nama belum diisi
Budi
```
`None` dipakai sebagai nilai awal variabel sebelum data tersedia, lalu diganti saat data sudah ada.


### code snipet 2
```python
pesan = None
if pesan:
  print("Ada pesan masuk")
else:
  print("Belum ada pesan")
```
Hasil: Belum ada pesan
Karena `None` bernilai `False` dalam kondisi `if`, bagian `else` yang dijalankan.


### code snipet 3
```python
def sapa(nama):
  print("Halo,", nama)

hasil = sapa("Siti")
print(hasil)
```
Hasil:
```text
Halo, Siti
None
```
Fungsi ini memang mencetak teks, tetapi karena tidak ada `return`, nilai yang masuk ke variabel `hasil` tetap `None`.

### code snipet 4
```python
diskon = 15
if diskon is not None:
  print(f"Diskon tersedia: {diskon}%")
else:
  print("Tidak ada diskon")
```
Hasil: Diskon tersedia: 15%
Operator `is not` dipakai untuk memastikan variabel sudah terisi sebelum diproses.


### code snipet 5
```python
def cari_genap(angka):
  if angka % 2 == 0:
    return angka

hasil = cari_genap(7)
if hasil is None:
  print("Bukan angka genap")
```
Hasil: Bukan angka genap
Saat syarat `if` tidak terpenuhi, fungsi selesai tanpa menjalankan `return` sehingga mengembalikan `None`.


## Security and Privacy
none

## Technical Summary
none
## Spesifications
none
## Compability
`None` dan `NoneType` adalah fitur bawaan Python yang didukung di semua versi Python 3, serta sudah tersedia di Python 2 meskipun versi tersebut tidak lagi didukung secara resmi. Fitur ini berjalan di Windows, macOS, dan Linux sesuai interpreter Python yang terpasang.
## Reference

- https://www.w3schools.com/python/python_none.asp