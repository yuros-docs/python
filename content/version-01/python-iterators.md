# Iterators

*Iterator* itu objek yang memberikan item satu per satu. List, tuple, string, set, dan dictionary disebut *iterable*, artinya bisa diambil iteratornya pakai `iter()`. Iterator punya method `__iter__()` dan `__next__()`.

## Contoh 1: Dari tuple
```python
it = iter(("apel", "jeruk"))
print(next(it))
print(next(it))
```

## Contoh 2: Dari string
```python
it = iter("abc")
print(next(it))  # a
```

## Contoh 3: Perulangan for (iterator dipakai otomatis)
```python
for x in [1, 2, 3]:
    print(x)
```

## Contoh 4: Membuat iterator sendiri
```python
class Angka:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        x = self.a
        self.a += 1
        return x

it = iter(Angka())
print(next(it), next(it))  # 1 2
```

## Contoh 5: Menghentikan dengan StopIteration
```python
class Batas:
    def __iter__(self):
        self.a = 1
        return self

    def __next__(self):
        if self.a > 3:
            raise StopIteration
        x = self.a
        self.a += 1
        return x

print(list(Batas()))  # [1, 2, 3]
```
