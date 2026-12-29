# Functions – Generators

*Generator* itu fungsi yang pakai `yield`. Nilainya diberikan satu per satu, fungsinya berhenti sebentar lalu lanjut lagi. Hemat memori karena tidak menyimpan semua nilai sekaligus.

## Contoh 1: yield dasar
```python
def angka():
    yield 1
    yield 2
    yield 3

for x in angka():
    print(x)
```

## Contoh 2: Pakai next()
```python
def huruf():
    yield "A"
    yield "B"

g = huruf()
print(next(g))
print(next(g))
# next(g) sekali lagi akan memunculkan StopIteration
```

## Contoh 3: Hitung sampai n
```python
def sampai(n):
    i = 1
    while i <= n:
        yield i
        i += 1

print(list(sampai(5)))
```

## Contoh 4: Generator expression
```python
kuadrat = (x * x for x in range(5))
print(sum(kuadrat))  # 30
```

## Contoh 5: send() dan close()
```python
def penerima():
    while True:
        pesan = yield
        print("Diterima:", pesan)

g = penerima()
next(g)
g.send("halo")
g.close()
```
