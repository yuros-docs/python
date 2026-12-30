---
date: 2026-12-24T09:00:00+07:00
title: tantangan kode tuple
group: tuple python
sorts: 66
terms: programming
owner: tiara sasa sabilah
description: "tantangan menulis kode tentang tuple di python"
---
## General

### Code Challenge
Code Challenge ini buat latihan nulis kode tentang tuple. Coba kerjain dulu sendiri, habis itu baru di cocokan dengan jawabannya.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `max()` | Mencari nilai terbesar |
| `min()` | Mencari nilai terkecil |
| `sum()` | Menjumlahkan angka |
| `sorted()` | Mengurutkan item, hasilnya list |

## Example
### Example 1: Ubah Isi Tuple
**Tantangan:** Ganti `"banana"` menjadi `"kiwi"` di dalam tuple.

**Jawaban:**

```python
t = ("apple", "banana")
d = list(t)
d[1] = "kiwi"
t = tuple(d)
print(t)
```

**Example 1.1**

**Tantangan:** Tambahkan angka 4 ke tuple.

**Jawaban:**

```python
t = (1, 2, 3)
t += (4,)
print(t)
```

**Example 1.2**

**Tantangan:** Hapus item pertama.

**Jawaban:**

```python
t = ("a", "b", "c")
t = t[1:]
print(t)
```

**Example 1.3**

**Tantangan:** Balik urutan tuple.

**Jawaban:**

```python
t = (1, 2, 3)
print(t[::-1])
```

**Example 1.4**

**Tantangan:** Gandakan setiap angka.

**Jawaban:**

```python
t = (2, 4, 6)
print(tuple(a * 2 for a in t))
```

**Example 1.5**

**Tantangan:** Ganti semua angka 0 menjadi 1.

**Jawaban:**

```python
t = (0, 5, 0)
print(tuple(1 if a == 0 else a for a in t))
```

### Example 2: Olah Nilai
**Tantangan:** Cari nilai tertinggi.

**Jawaban:**

```python
nilai = (70, 95, 80)
print(max(nilai))
```

**Example 2.1**

**Tantangan:** Cari nilai terendah.

**Jawaban:**

```python
nilai = (70, 95, 80)
print(min(nilai))
```

**Example 2.2**

**Tantangan:** Jumlahkan semua nilai.

**Jawaban:**

```python
print(sum((10, 20, 30)))
```

**Example 2.3**

**Tantangan:** Hitung rata-rata.

**Jawaban:**

```python
t = (60, 80, 100)
print(sum(t) / len(t))
```

**Example 2.4**

**Tantangan:** Ambil nilai yang lulus (75 ke atas).

**Jawaban:**

```python
t = (50, 75, 90)
print(tuple(n for n in t if n >= 75))
```

**Example 2.5**

**Tantangan:** Hitung jumlah angka genap.

**Jawaban:**

```python
t = (1, 2, 3, 4, 6)
print(len([a for a in t if a % 2 == 0]))
```

### Example 3: Data Siswa
**Tantangan:** Bongkar data siswa lalu tampilkan.

**Jawaban:**

```python
siswa = ("Sari", 17, "XI")
nama, umur, kelas = siswa
print(nama, umur, kelas)
```

**Example 3.1**

**Tantangan:** Tampilkan semua nama dan nilai.

**Jawaban:**

```python
for n, s in (("Andi", 80), ("Sari", 90)):
    print(n, s)
```

**Example 3.2**

**Tantangan:** Cari posisi nama Budi.

**Jawaban:**

```python
print(("Andi", "Budi").index("Budi"))
```

**Example 3.3**

**Tantangan:** Hitung berapa siswa di kelas XI.

**Jawaban:**

```python
print(("X", "XI", "XI").count("XI"))
```

**Example 3.4**

**Tantangan:** Gabungkan data dua kelompok.

**Jawaban:**

```python
print(("Andi",) + ("Budi",))
```

**Example 3.5**

**Tantangan:** Urutkan nama sesuai abjad.

**Jawaban:**

```python
print(tuple(sorted(("Citra", "Andi", "Budi"))))
```

## Security and Privacy
Tidak ada dampak khusus, tapi mending pakai data contoh aja jangan data pribadi asli.

## Technical Summary
Tantangannya tentang cara ngubah isi tuple, ngolah angka, sama ngatur data sederhana.

## Spesifications
Tuple itu tipe data bawaan Python.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Python 3 | Semua contoh kode bisa dijalankan |

## Reference
W3Schools. (n.d.). *Python tuples code challenge*. https://www.w3schools.com/python/python_challenges_tuples_basics.asp
