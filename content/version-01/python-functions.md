# Functions

*Function* (fungsi) itu kumpulan kode yang dikasih nama dan baru jalan kalau dipanggil. Gunanya supaya tidak perlu menulis kode yang sama berkali-kali. Dibuat pakai `def`, dan isinya harus menjorok (indentasi). Nama fungsi diawali huruf atau `_`, hanya boleh huruf, angka, dan `_`, serta huruf besar/kecil dibedakan.

## Contoh 1: Membuat dan memanggil
```python
def sapa():
    print("Halo!")

sapa()
```

## Contoh 2: Dipanggil berkali-kali
```python
def garis():
    print("-----")

garis()
garis()
```

## Contoh 3: Mengembalikan nilai
```python
def angka_favorit():
    return 7

print(angka_favorit())
```

## Contoh 4: Mengubah suhu
```python
def ke_celsius(f):
    return (f - 32) * 5 / 9

print(ke_celsius(212))  # 100.0
```

## Contoh 5: Fungsi kosong dengan pass
```python
def nanti():
    pass  # belum ada isi
```
