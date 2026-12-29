# Functions – Latihan Kode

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
```
