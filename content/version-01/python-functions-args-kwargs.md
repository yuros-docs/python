# Functions – *args / **kwargs

`*args` menampung banyak argument posisi jadi **tuple**. `**kwargs` menampung banyak keyword argument jadi **dictionary**. Dipakai kalau jumlah argumentnya belum pasti. Penentunya adalah tanda `*` dan `**`, sedangkan namanya bebas.

## Contoh 1: *args
```python
def daftar(*args):
    print(args)

daftar("a", "b", "c")
```

## Contoh 2: Menjumlahkan semua angka
```python
def total(*angka):
    return sum(angka)

print(total(1, 2, 3, 4))  # 10
```

## Contoh 3: **kwargs
```python
def profil(**data):
    for kunci, nilai in data.items():
        print(kunci, ":", nilai)

profil(nama="Budi", umur=20)
```

## Contoh 4: Digabung
```python
def pesan(meja, *menu, **catatan):
    print(meja, menu, catatan)

pesan(3, "nasi", "teh", pedas=True)
```

## Contoh 5: Membongkar (unpacking)
```python
def jumlah(a, b, c):
    return a + b + c

angka = [1, 2, 3]
data = {"a": 4, "b": 5, "c": 6}
print(jumlah(*angka))  # 6
print(jumlah(**data))  # 15
```

Urutan parameternya: parameter biasa, lalu `*args`, lalu `**kwargs`.
