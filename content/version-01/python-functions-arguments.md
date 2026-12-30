
date: 2026-12-29T09:00:00+07:00
title: "Functions-Arguments"
group: Python
sorts: 2
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Cara mengirim data ke fungsi Python"
---

---

# Functions – Arguments

## General
*Argument* itu data yang dikirim ke fungsi. *Parameter* adalah nama penampungnya di `def`, sedangkan argument adalah nilai aslinya. Jumlahnya harus pas, kecuali ada nilai default.

Argument posisi harus ditulis sebelum keyword argument. Fungsi juga bisa mengembalikan tipe apa saja, misalnya list, tuple, atau dictionary.

## Contoh 1: Satu argument
```python
def sapa(nama):
    print("Halo", nama)---

sapa("Sinta")
```

## Contoh 2: Nilai default
```python
def asal(kota="Bogor"):
    print("Dari", kota)

asal()
asal("Depok")
```

## Contoh 3: Keyword argument (urutan bebas)
```python
def hewan(jenis, nama):
    print(jenis, nama)

hewan(nama="Mochi", jenis="kucing")
```

## Contoh 4: Mengirim list
```python
def tampil(buah):
    for b in buah:
        print(b)

tampil(["apel", "jeruk"])
```

## Contoh 5: Hanya posisi (/) dan hanya keyword (*)
```python
def hitung(a, b, /, *, c):
    return a + b + c

print(hitung(1, 2, c=3))  # 6
```

Argument posisi harus ditulis sebelum keyword argument. Fungsi juga bisa mengembalikan tipe apa saja, misalnya list, tuple, atau dictionary.


## Attribute
| Atribut | Keterangan |
|---|---|
| `Parameter` | Nama penampung pada definisi |
| `Argument` | Nilai yang dikirim saat memanggil |
| `Default value` | Nilai cadangan jika argument tidak diisi |
| `/` | Parameter sebelumnya hanya boleh lewat posisi |
| `*` | Parameter sesudahnya hanya boleh lewat keyword |

## Example

### code snipet 1

Satu argument

Teks `Sinta` dikirim ke parameter `nama`.

```python
def sapa(nama):
    print("Halo", nama)

sapa("Sinta")
```

### code snipet 2

Nilai default

Jika argument tidak diisi, fungsi memakai nilai default `Bogor`.

```python
def asal(kota="Bogor"):
    print("Dari", kota)

asal()
asal("Depok")
```

### code snipet 3

Keyword argument (urutan bebas)

Dengan menyebut nama parameter, urutan penulisan tidak berpengaruh.

```python
def hewan(jenis, nama):
    print(jenis, nama)

hewan(nama="Mochi", jenis="kucing")
```

### code snipet 4

Mengirim list

List dikirim utuh sebagai satu argument, lalu isinya dibaca satu per satu.

```python
def tampil(buah):
    for b in buah:
        print(b)

tampil(["apel", "jeruk"])
```

### code snipet 5

Hanya posisi (/) dan hanya keyword (*)

`a` dan `b` harus dikirim lewat posisi, sedangkan `c` harus disebut namanya.

```python
def hitung(a, b, /, *, c):
    return a + b + c

print(hitung(1, 2, c=3))  # 6
```

## Security and Privacy
Validasi tipe dan rentang nilai dari pengguna. Hindari list atau dictionary sebagai nilai default karena isinya dipakai bersama antar pemanggilan.

## Technical Summary
Nilai default dihitung satu kali saat fungsi didefinisikan. Objek yang dikirim tidak disalin otomatis.

## Spesifications
Jenis parameter: posisi saja, posisi atau keyword, `*args`, keyword saja, dan `**kwargs`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| Parameter keyword saja (*) | 3.0 | Tidak ada di Python 2 |
| Parameter posisi saja (/) | 3.8 | Error sintaks di versi lama |

## Reference
https://www.w3schools.com/python/default.asp
