# Arrays

*Array* menyimpan banyak nilai dalam satu variabel. Python tidak punya tipe array bawaan seperti bahasa lain, jadi biasanya pakai **list**. Untuk array angka yang serius, ada module `array` atau library NumPy. Index mulai dari 0.

## Contoh 1: Membuat dan mengakses
```python
mobil = ["Toyota", "Honda", "Suzuki"]
print(mobil[0])
print(mobil[-1])
```

## Contoh 2: Mengubah dan menghitung panjang
```python
mobil = ["Toyota", "Honda"]
mobil[0] = "Daihatsu"
print(mobil, len(mobil))
```

## Contoh 3: Perulangan
```python
for m in ["Toyota", "Honda"]:
    print(m)
```

## Contoh 4: Menambah dan menghapus
```python
a = [1, 2, 3]
a.append(4)
a.pop(0)
a.remove(3)
print(a)  # [2, 4]
```

## Contoh 5: Method lainnya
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
