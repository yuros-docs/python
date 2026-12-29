# Range

`range()` membuat urutan angka yang tidak bisa diubah, sering dipakai di perulangan. Bentuknya `range(mulai, berhenti, langkah)`. Angka `berhenti` **tidak ikut**. Kalau `mulai` dan `langkah` tidak diisi, nilainya 0 dan 1.

## Contoh 1: Satu angka
```python
print(list(range(5)))  # [0, 1, 2, 3, 4]
```

## Contoh 2: Mulai dan berhenti
```python
print(list(range(2, 6)))  # [2, 3, 4, 5]
```

## Contoh 3: Dengan langkah
```python
print(list(range(0, 11, 2)))
```

## Contoh 4: Hitung mundur
```python
for i in range(5, 0, -1):
    print(i)
```

## Contoh 5: Index, slicing, cek isi, dan panjang
```python
r = range(0, 20, 2)
print(r[3])     # 6
print(r[:3])    # range(0, 6, 2)
print(8 in r)   # True
print(len(r))   # 10
```
