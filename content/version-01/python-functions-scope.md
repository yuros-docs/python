# Functions – Scope

*Scope* itu wilayah tempat variabel bisa dikenali. Python mencari variabel dengan urutan **LEGB**: Local, Enclosing, Global, Built-in.

## Contoh 1: Local
```python
def f():
    x = 10  # hanya ada di dalam f
    print(x)

f()
```

## Contoh 2: Global
```python
x = 5
def f():
    print(x)

f()
print(x)
```

## Contoh 3: Nama sama, variabel beda
```python
x = 1
def f():
    x = 2
    print(x)  # 2

f()
print(x)  # 1
```

## Contoh 4: Kata kunci global
```python
hitung = 0
def tambah():
    global hitung
    hitung += 1

tambah()
print(hitung)  # 1
```

## Contoh 5: Kata kunci nonlocal
```python
def luar():
    pesan = "awal"
    def dalam():
        nonlocal pesan
        pesan = "diubah"
    dalam()
    return pesan

print(luar())
```
