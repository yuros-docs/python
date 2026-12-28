# Try...Except

Dipakai supaya program tidak langsung berhenti saat ada error.

| Blok | Gunanya |
|---|---|
| `try` | Kode yang dicoba |
| `except` | Dijalankan kalau ada error |
| `else` | Dijalankan kalau tidak ada error |
| `finally` | Selalu dijalankan |

## Dasar
```python
try:
    print(x)  # x belum dibuat
except:
    print("Ada error")
```

## Beberapa jenis error
```python
try:
    print(x)
except NameError:
    print("x belum dibuat")
except:
    print("Error lain")
```

## else dan finally
```python
try:
    print("Halo")
except:
    print("Gagal")
else:
    print("Aman")
finally:
    print("Selesai")
```

`finally` cocok untuk bersih-bersih, misalnya menutup file.

```python
try:
    f = open("catatan.txt")
    try:
        f.write("halo")  # gagal karena file dibuka untuk dibaca
    except:
        print("Gagal menulis")
    finally:
        f.close()
except:
    print("Gagal membuka file")
```

## Membuat error sendiri: raise
```python
x = -1
if x < 0:
    raise Exception("Angka tidak boleh negatif")
```

Jenis errornya bisa ditentukan:

```python
x = "halo"
if not type(x) is int:
    raise TypeError("Harus angka bulat")
```
