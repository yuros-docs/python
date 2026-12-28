# Iterators – Latihan Kode

**Ingat:** *iterator* itu objek yang ngasih data satu per satu. `iter()` buat bikin iterator, `next()` buat ambil item berikutnya. Kalau datanya habis, muncul `StopIteration`.

## Soal 1
Ambil dua buah pertama dari tuple pakai iterator.

```python
buah = ("apel", "mangga", "jeruk")
it = iter(buah)
print(next(it))  # apel
print(next(it))  # mangga
```

## Soal 2
Buat iterator yang menghitung dari 1 sampai 3.

```python
class Hitung:
    def __iter__(self):
        self.angka = 1
        return self

    def __next__(self):
        if self.angka > 3:
            raise StopIteration  # tanda sudah selesai
        nilai = self.angka
        self.angka += 1
        return nilai

for x in Hitung():
    print(x)  # 1, 2, 3
```


