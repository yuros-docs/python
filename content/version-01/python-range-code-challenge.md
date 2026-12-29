# Range – Latihan Kode

## Soal 1
Cetak angka 1 sampai 5.

**Jawaban:**
```python
for i in range(1, 6):
    print(i)
```

## Soal 2
Buat list kelipatan 5 dari 5 sampai 50.

**Jawaban:**
```python
print(list(range(5, 51, 5)))
```

## Soal 3
Jumlahkan angka 1 sampai 100.

**Jawaban:**
```python
print(sum(range(1, 101)))  # 5050
```

## Soal 4
Hitung mundur dari 10 ke 1.

**Jawaban:**
```python
print(list(range(10, 0, -1)))
```

## Soal 5
Cek apakah 15 ada di `range(0, 30, 3)`.

**Jawaban:**
```python
print(15 in range(0, 30, 3))  # True
```
