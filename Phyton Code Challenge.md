---
date: 2026-12-28 12:45:00 +0700
title: tantangan kode tuple
group: tuple python
sorts: 67
terms: programming
owner: tiara sasa sabilah
description: tantangan menulis kode tentang tuple di Python
---
## General
**code Challenge**  
Code Challenge dipakai untuk melatih kemampuan menulis kode tuple. Coba kerjakan sendiri dulu, baru cocokkan dengan jawabannya.

## Attributes
| Fungsi | Pengertian |
|---|---|
| `max()` | Mencari nilai terbesar |
| `min()` | Mencari nilai terkecil |
| `sum()` | Menjumlahkan angka |
| `sorted()` | Mengurutkan item, hasilnya list |

## Examples
**Examples 1: Ubah Isi Tuple**   
**Tantangan 1.1:** Ganti `"banana"` menjadi `"kiwi"` di dalam tuple.  
**Jawaban:**  
t = ("apple", "banana")  
d = list(t)  
d[1] = "kiwi"  
t = tuple(d)  
print(t)  

**Tantangan 1.2:** Tambahkan angka 4 ke tuple.  
**Jawaban:**  
t = (1, 2, 3)  
t += (4,)  
print(t)  

**Tantangan 1.3:** Hapus item pertama.  
**Jawaban:**  
t = ("a", "b", "c")  
t = t[1:]  
print(t)  

**Tantangan 1.4:** Balik urutan tuple.  
**Jawaban:**  
t = (1, 2, 3)  
print(t[::-1])  

**Tantangan 1.5:** Gandakan setiap angka.  
**Jawaban:**  
t = (2, 4, 6)  
print(tuple(a * 2 for a in t))  

**Tantangan 1.6:** Ganti semua angka 0 menjadi 1.  
**Jawaban:**  
t = (0, 5, 0)  
print(tuple(1 if a == 0 else a for a in t))  

**Examples 2: Olah Nilai**
**Tantangan 2.1:** Cari nilai tertinggi.  
**Jawaban:**  
nilai = (70, 95, 80)  
print(max(nilai))  

**Tantangan 2.2:** Cari nilai terendah.  
**Jawaban:**  
nilai = (70, 95, 80)  
print(min(nilai))  

**Tantangan 2.3:** Jumlahkan semua nilai.  
**Jawaban:**  
print(sum((10, 20, 30)))  

**Tantangan 2.4:** Hitung rata-rata.  
**Jawaban:**  
t = (60, 80, 100)  
print(sum(t) / len(t))  

**Tantangan 2.5:** Ambil nilai yang lulus (75 ke atas)  
**Jawaban:**  
t = (50, 75, 90)  
print(tuple(n for n in t if n >= 75))  

**Tantangan:** Hitung jumlah angka genap.  
**Jawaban:**  
t = (1, 2, 3, 4, 6)  
print(len([a for a in t if a % 2 == 0]))  

**Examples 3: Data Siswa**
**Tantangan 3.1:** Bongkar data siswa lalu tampilkan.  
**Jawaban:**  
siswa = ("Sari", 17, "XI")  
nama, umur, kelas = siswa  
print(nama, umur, kelas)  

**Tantangan 3.2:** Tampilkan semua nama dan nilai.  
**Jawaban:**  
for n, s in (("Andi", 80), ("Sari", 90)):  
    print(n, s)   

**Tantangan 3.3:** Cari posisi nama Budi.  
**Jawaban:**  
print(("Andi", "Budi").index("Budi"))  

**Tantangan 3.4:** Hitung berapa siswa di kelas XI.  
**Jawaban:**  
print(("X", "XI", "XI").count("XI"))  

**Tantangan 3.5:** Gabungkan data dua kelompok.  
**Jawaban:**  
print(("Andi",) + ("Budi",))  

**Tantangan 3.6:** Urutkan nama sesuai abjad.
**Jawaban:**  
print(tuple(sorted(("Citra", "Andi", "Budi"))))  

## Security and Privacy
Tidak ada dampak khusus, sebaiknya pakai data contoh saja bukan data pribadi asli.

## Technical Summary
Tantangan mencakup mengubah isi tuple, mengolah angka, dan mengelola data sederhana.

## Specifications
Tuple adalah tipe data bawaan Python.

## Compatibility
Semua jawaban bisa dijalankan di Python 3.

# References
W3Schools: https://www.w3schools.com/python/python_challenges_tuples_basics.asp 
