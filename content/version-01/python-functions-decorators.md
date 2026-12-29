# Functions – Decorators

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
