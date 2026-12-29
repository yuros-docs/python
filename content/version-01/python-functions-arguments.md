# Functions – Arguments

*Argument* itu data yang dikirim ke fungsi. *Parameter* adalah nama penampungnya di `def`, sedangkan argument adalah nilai aslinya. Jumlahnya harus pas, kecuali ada nilai default.

## Contoh 1: Satu argument
```python
def sapa(nama):
    print("Halo", nama)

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
