---
date: 2026-12-29T09:00:00+07:00
title: "Functions"
group: "Python"
sorts: 1
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Dasar pembuatan dan pemanggilan fungsi di Python"
---

---

# Functions

## General
*Function* (fungsi) itu kumpulan kode yang dikasih nama dan baru jalan kalau dipanggil. Gunanya supaya tidak perlu menulis kode yang sama berkali-kali. Dibuat pakai `def`, dan isinya harus menjorok (indentasi). Nama fungsi diawali huruf atau `_`, hanya boleh huruf, angka, dan `_`, serta huruf besar/kecil dibedakan.

## Contoh 1: Membuat dan memanggil
```python
def sapa():
    print("Halo!")

sapa()
```

## Contoh 2: Dipanggil berkali-kali
```python
def garis():
    print("-----")

garis()
garis()
```

## Contoh 3: Mengembalikan nilai
```python
def angka_favorit():
    return 7

print(angka_favorit())
```

## Contoh 4: Mengubah suhu
```python
def ke_celsius(f):
    return (f - 32) * 5 / 9

print(ke_celsius(212))  # 100.0
```

## Contoh 5: Fungsi kosong dengan pass
```python
def nanti():
    pass  # belum ada isi
```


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

Membuat dan memanggil

`def` membuat fungsi, lalu fungsi dijalankan dengan menulis namanya diikuti tanda kurung.

```python
def sapa():
    print("Halo!")

sapa()
```

### code snipet 2

Dipanggil berkali-kali

Sekali dibuat, fungsi bisa dipanggil berulang tanpa menulis ulang isinya.

```python
def garis():
    print("-----")

garis()
garis()
```

### code snipet 3

Mengembalikan nilai

`return` mengirim nilai keluar dari fungsi sehingga bisa dicetak atau disimpan.

```python
def angka_favorit():
    return 7

print(angka_favorit())
```

### code snipet 4

Mengubah suhu

Parameter `f` menerima suhu Fahrenheit, lalu hasil konversi ke Celsius dikembalikan.

```python
def ke_celsius(f):
    return (f - 32) * 5 / 9

print(ke_celsius(212))  # 100.0
```

### code snipet 5

Fungsi kosong dengan pass

Badan fungsi tidak boleh kosong, jadi `pass` dipakai sebagai pengisi sementara.

```python
def nanti():
    pass  # belum ada isi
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
