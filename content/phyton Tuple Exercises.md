---
date: 2026-12-24T09:00:00+07:00
title: latihan tuple
group: tuple python
sorts: 65
terms: programming
owner: tiara sasa sabilah
description: "latihan soal tentang tuple di python"
---
## General

### Tuple Exercises
Latihan ini buat ngulang lagi materi tuple yang udah dipelajari, coba kerjain dulu sendiri dan baru lihat jawabannya.

## Attribute
| Materi | Pengertian |
|---|---|
| Akses | Mengambil item lewat indeks |
| Unpacking | Memasukkan isi tuple ke variabel |
| Loop | Membaca item satu per satu |
| Join | Menggabungkan tuple |

## Example
### Example 1: Mengakses item
**Soal:** Tampilkan item kedua dari `("apel", "pisang", "ceri")`.

**Jawaban:**

```python
buah = ("apel", "pisang", "ceri")
print(buah[1])
```

**Example 1.1**

**Soal:** Tampilkan item pertama.

**Jawaban:**

```python
t = ("a", "b", "c")
print(t[0])
```

**Example 1.2**

**Soal:** Tampilkan item terakhir.

**Jawaban:**

```python
t = (10, 20, 30)
print(t[-1])
```

**Example 1.3**

**Soal:** Ambil dua item pertama.

**Jawaban:**

```python
t = (1, 2, 3, 4)
print(t[:2])
```

**Example 1.4**

**Soal:** Ambil item dari indeks 1 sampai 3.

**Jawaban:**

```python
t = (5, 6, 7, 8, 9)
print(t[1:4])
```

**Example 1.5**

**Soal:** Cek apakah `"kopi"` ada di tuple.

**Jawaban:**

```python
t = ("teh", "kopi")
print("kopi" in t)
```

### Example 2: Menghitung item
**Soal:** Tampilkan jumlah item di dalam tuple.

**Jawaban:**

```python
angka = (4, 8, 15, 16)
print(len(angka))
```

**Example 2.1**

**Soal:** Hitung jumlah nama.

**Jawaban:**

```python
t = ("Andi", "Budi")
print(len(t))
```

**Example 2.2**

**Soal:** Hitung panjang tuple kosong.

**Jawaban:**

```python
t = ()
print(len(t))
```

**Example 2.3**

**Soal:** Hitung panjang tuple berisi satu item.

**Jawaban:**

```python
t = (7,)
print(len(t))
```

**Example 2.4**

**Soal:** Hitung panjang tuple bersarang.

**Jawaban:**

```python
t = ((1, 2), (3, 4), 5)
print(len(t))
```

**Example 2.5**

**Soal:** Hitung rata-rata nilai.

**Jawaban:**

```python
t = (70, 80, 90)
print(sum(t) / len(t))
```

### Example 3: Mengubah nilai
**Soal:** Ganti `"biru"` menjadi `"kuning"`.

**Jawaban:**

```python
warna = ("merah", "biru")
data = list(warna)
data[1] = "kuning"
warna = tuple(data)
print(warna)
```

**Example 3.1**

**Soal:** Ganti item pertama menjadi 100.

**Jawaban:**

```python
t = (1, 2)
d = list(t)
d[0] = 100
t = tuple(d)
print(t)
```

**Example 3.2**

**Soal:** Tambahkan `"melon"`.

**Jawaban:**

```python
t = ("apel",)
t += ("melon",)
print(t)
```

**Example 3.3**

**Soal:** Hapus angka 2.

**Jawaban:**

```python
t = (1, 2, 3)
d = list(t)
d.remove(2)
t = tuple(d)
print(t)
```

**Example 3.4**

**Soal:** Sisipkan `"b"` di tengah.

**Jawaban:**

```python
t = ("a", "c")
d = list(t)
d.insert(1, "b")
t = tuple(d)
print(t)
```

**Example 3.5**

**Soal:** Urutkan angka dari kecil ke besar.

**Jawaban:**

```python
t = (3, 1, 2)
t = tuple(sorted(t))
print(t)
```

### Example 4: Unpacking
**Soal:** Ambil item pertama ke `awal` dan sisanya ke `sisa`.

**Jawaban:**

```python
nilai = (90, 80, 70)
awal, *sisa = nilai
print(awal, sisa)
```

**Example 4.1**

**Soal:** Bongkar tiga item.

**Jawaban:**

```python
a, b, c = (1, 2, 3)
print(a, b, c)
```

**Example 4.2**

**Soal:** Tukar nilai `x` dan `y`.

**Jawaban:**

```python
x, y = 5, 9
x, y = y, x
print(x, y)
```

**Example 4.3**

**Soal:** Ambil item terakhir.

**Jawaban:**

```python
*awal, akhir = (1, 2, 3)
print(akhir)
```

**Example 4.4**

**Soal:** Ambil item tengah sebagai list.

**Jawaban:**

```python
a, *tengah, z = (1, 2, 3, 4)
print(tengah)
```

**Example 4.5**

**Soal:** Ambil nama saja.

**Jawaban:**

```python
nama, _ = ("Sari", 17)
print(nama)
```

### Example 5: Loop
**Soal:** Tampilkan semua nama satu per satu.

**Jawaban:**

```python
nama = ("Andi", "Sari")
for n in nama:
    print(n)
```

**Example 5.1**

**Soal:** Tampilkan setiap angka dikali 10.

**Jawaban:**

```python
for a in (1, 2, 3):
    print(a * 10)
```

**Example 5.2**

**Soal:** Jumlahkan semua angka.

**Jawaban:**

```python
total = 0
for a in (4, 5, 6):
    total += a
print(total)
```

**Example 5.3**

**Soal:** Tampilkan angka genap saja.

**Jawaban:**

```python
for a in (1, 2, 3, 4):
    if a % 2 == 0:
        print(a)
```

**Example 5.4**

**Soal:** Tampilkan nomor dan nama hari.

**Jawaban:**

```python
for i, h in enumerate(("Senin", "Selasa"), 1):
    print(i, h)
```

**Example 5.5**

**Soal:** Tampilkan isi tuple pakai `while`.

**Jawaban:**

```python
t = ("x", "y")
i = 0
while i < len(t):
    print(t[i])
    i += 1
```

### Example 6: Join
**Soal:** Gabungkan dua tuple.

**Jawaban:**

```python
a = (1, 2)
b = (3, 4)
print(a + b)
```

**Example 6.1**

**Soal:** Gabungkan dua tuple huruf.

**Jawaban:**

```python
print(("a",) + ("b",))
```

**Example 6.2**

**Soal:** Gabungkan tiga tuple.

**Jawaban:**

```python
print((1,) + (2,) + (3,))
```

**Example 6.3**

**Soal:** Ulang tuple tiga kali.

**Jawaban:**

```python
print(("hai",) * 3)
```

**Example 6.4**

**Soal:** Buat tuple berisi empat angka nol.

**Jawaban:**

```python
print((0,) * 4)
```

**Example 6.5**

**Soal:** Gabungkan lalu hitung panjangnya.

**Jawaban:**

```python
t = (1, 2) + (3, 4, 5)
print(len(t))
```

### Example 7: Method
**Soal:** Hitung berapa kali angka 5 muncul.

**Jawaban:**

```python
angka = (5, 2, 5, 9, 5)
print(angka.count(5))
```

**Example 7.1**

**Soal:** Hitung huruf `"a"`.

**Jawaban:**

```python
print(("a", "b", "a").count("a"))
```

**Example 7.2**

**Soal:** Cari posisi angka 30.

**Jawaban:**

```python
print((10, 20, 30).index(30))
```

**Example 7.3**

**Soal:** Hitung nilai `True`.

**Jawaban:**

```python
print((True, True, False).count(True))
```

**Example 7.4**

**Soal:** Hitung nilai yang tidak ada.

**Jawaban:**

```python
print((1, 2).count(9))
```

**Example 7.5**

**Soal:** Cari angka 4 mulai dari indeks 1.

**Jawaban:**

```python
print((4, 1, 4, 2).index(4, 1))
```

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
Latihannya tentang cara ngambil isi tuple, ngubah, unpacking, perulangan, menggabungkan, dan metode tuple.

## Spesifications
Tuple itu tipe data bawaan Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python - Tuple exercises*. https://www.w3schools.com/python/python_tuples_exercises.asp
