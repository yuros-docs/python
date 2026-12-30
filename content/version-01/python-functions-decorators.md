---
date: 2026-12-29T09:00:00+07:00
title: "Functions–Decorators"
group: "Python"
sorts: 5
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Menambah perilaku fungsi dengan decorator"
---

---

# Functions – Decorators

## General
*Decorator* itu fungsi yang membungkus fungsi lain untuk menambah perilaku, tanpa mengubah isi fungsi aslinya. Dipasang dengan `@nama_decorator` di atas fungsi.

## Contoh 1: Decorator dasar
```python
def hias(f):
    def bungkus():
        print("--- mulai ---")
        f()
        print("--- selesai ---")
    return bungkus

@hias
def halo():
    print("Halo")

halo()
```

## Contoh 2: Mengubah hasil
```python
def besar(f):
    def bungkus():
        return f().upper()
    return bungkus

@besar
def nama():
    return "python"

print(nama())
```

## Contoh 3: Fungsi dengan argument
```python
def catat(f):
    def bungkus(*args, **kwargs):
        print("Memanggil", f.__name__)
        return f(*args, **kwargs)
    return bungkus

@catat
def tambah(a, b):
    return a + b

print(tambah(2, 3))
```

## Contoh 4: Decorator punya argument
```python
def ulang(n):
    def hias(f):
        def bungkus():
            for _ in range(n):
                f()
        return bungkus
    return hias

@ulang(3)
def hai():
    print("Hai")

hai()
```

## Contoh 5: Dua decorator + menjaga nama asli
```python
import functools

def tebal(f):
    @functools.wraps(f)
    def bungkus():
        return "**" + f() + "**"
    return bungkus

def seru(f):
    @functools.wraps(f)
    def bungkus():
        return f() + "!"
    return bungkus

@tebal
@seru
def kata():
    return "wow"

print(kata())  # **wow!**
print(kata.__name__)  # kata
```


## Attribute
| Atribut | Keterangan |
|---|---|
| `@nama` | Sintaks pemasangan decorator |
| `Wrapper` | Fungsi pembungkus |
| `*args, **kwargs` | Meneruskan semua argument |
| `functools.wraps` | Menjaga nama dan dokumentasi fungsi asli |

## Example

### code snipet 1

Decorator dasar

`hias` menambahkan teks sebelum dan sesudah fungsi `halo` dijalankan.

```python
def hias(f):
    def bungkus():
        print("--- mulai ---")
        f()
        print("--- selesai ---")
    return bungkus

@hias
def halo():
    print("Halo")

halo()
```

### code snipet 2

Mengubah hasil

Decorator mengambil hasil fungsi lalu mengubahnya menjadi huruf besar.

```python
def besar(f):
    def bungkus():
        return f().upper()
    return bungkus

@besar
def nama():
    return "python"

print(nama())
```

### code snipet 3

Fungsi dengan argument

`*args` dan `**kwargs` membuat wrapper bisa dipakai untuk fungsi dengan argument apa pun.

```python
def catat(f):
    def bungkus(*args, **kwargs):
        print("Memanggil", f.__name__)
        return f(*args, **kwargs)
    return bungkus

@catat
def tambah(a, b):
    return a + b

print(tambah(2, 3))
```

### code snipet 4

Decorator punya argument

Lapisan paling luar menerima pengaturan, yaitu berapa kali fungsi diulang.

```python
def ulang(n):
    def hias(f):
        def bungkus():
            for _ in range(n):
                f()
        return bungkus
    return hias

@ulang(3)
def hai():
    print("Hai")

hai()
```

### code snipet 5

Dua decorator + menjaga nama asli

Decorator terdekat diterapkan lebih dulu, dan `functools.wraps` menjaga nama fungsi asli.

```python
import functools

def tebal(f):
    @functools.wraps(f)
    def bungkus():
        return "**" + f() + "**"
    return bungkus

def seru(f):
    @functools.wraps(f)
    def bungkus():
        return f() + "!"
    return bungkus

@tebal
@seru
def kata():
    return "wow"

print(kata())  # **wow!**
print(kata.__name__)  # kata
```

## Security and Privacy
Gunakan decorator dari sumber tepercaya karena dapat membaca dan mengubah argument serta hasil fungsi. Jangan mencatat data rahasia pada decorator logging.

## Technical Summary
`@hias` setara dengan `fungsi = hias(fungsi)`. Decorator bertumpuk diterapkan dari yang paling dekat dengan fungsi.

## Spesifications
Decorator adalah objek yang dapat dipanggil, menerima fungsi atau class, lalu mengembalikan objek pengganti.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| Decorator fungsi | 2.4 | PEP 318 |
| Decorator class | 2.6 | PEP 3129 |

## Reference
https://www.w3schools.com/python/default.asp
