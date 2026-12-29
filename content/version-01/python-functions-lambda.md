# Functions – Lambda

*Lambda* itu fungsi kecil tanpa nama. Bentuknya `lambda parameter: ekspresi`. Boleh banyak parameter, tapi isinya cuma satu ekspresi.

## Contoh 1: Satu parameter
```python
tambah10 = lambda a: a + 10
print(tambah10(5))  # 15
```

## Contoh 2: Dua parameter
```python
kali = lambda a, b: a * b
print(kali(4, 5))  # 20
```

## Contoh 3: Dengan map()
```python
print(list(map(lambda x: x * 2, [1, 2, 3])))
```

## Contoh 4: Dengan filter()
```python
print(list(filter(lambda x: x % 2 == 0, [1, 2, 3, 4])))
```

## Contoh 5: Dengan sorted()
```python
kata = ["pisang", "apel", "mangga"]
print(sorted(kata, key=lambda k: len(k)))
```

## Contoh 6: Lambda di dalam fungsi
```python
def pengali(n):
    return lambda a: a * n

dobel = pengali(2)
print(dobel(11))  # 22
```
