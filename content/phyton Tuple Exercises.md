---
date: 2026-12-28 15:40:00 +0700
title: latihan tuple
group: tuple python
sorts: 66
terms: programming
owner: tiara sasa sabilah
description: latihan soal tentang tuple di python
---
## General
**Tuple Exercises**  
Latihan ini dipakai untuk mengulang materi tuple dan mengetahui pemahaman tetang tuple sudah sampai mana, coba kerjakan dulu sebelum melihat jawabannya.

## Attributes
| Materi | Pengertian |
|---|---|
| Akses | Mengambil item lewat indeks |
| Unpacking | Memasukkan isi tuple ke variabel |
| Loop | Membaca item satu per satu |
| Join | Menggabungkan tuple |

## Examples
**Examples 1: Mengakses item**  
**1. Soal:** Tampilkan item kedua dari `("apel", "pisang", "ceri")`.  
**Jawaban:**  
buah = ("apel", "pisang", "ceri")  
print(buah[1])  
 
**2. Soal:** Tampilkan item pertama.  
**Jawaban:**  
t = ("a", "b", "c")
print(t[0])  
 
**3. Soal:** Tampilkan item terakhir.  
**Jawaban:**  
t = (10, 20, 30)  
print(t[-1])  
 
**4. Soal:** Ambil dua item pertama.  
**Jawaban:** 
t = (1, 2, 3, 4)  
print(t[:2])  
 
**5. Soal:** Ambil item dari indeks 1 sampai 3.  
**Jawaban:**  
t = (5, 6, 7, 8, 9)  
print(t[1:4])  
 
**6. Soal:** Cek apakah `"kopi"` ada di tuple.  
**Jawaban:**  
t = ("teh", "kopi")  
print("kopi" in t)  

**Examples 2: Menghitung item**  
**1. Soal:** Tampilkan jumlah item di dalam tuple.  
**Jawaban:**  
angka = (4, 8, 15, 16)  
print(len(angka))  
 
**2. Soal:** Hitung jumlah nama.  
**Jawaban:**  
t = ("Andi", "Budi")  
print(len(t))  
 
**3. Soal:** Hitung panjang tuple kosong.  
**Jawaban:**  
t = ()  
print(len(t))  
 
**4. Soal:** Hitung panjang tuple berisi satu item.  
**Jawaban:**   
t = (7,)  
print(len(t))  
 
**5. Soal:** Hitung panjang tuple bersarang.  
**Jawaban:**  
t = ((1, 2), (3, 4), 5)  
print(len(t))  
 
**6. Soal:** Hitung rata-rata nilai.  
**Jawaban:**  
t = (70, 80, 90)  
print(sum(t) / len(t))  

**Examples 3: Mengubah nilai**   
**1. Soal:** Ganti `"biru"` menjadi `"kuning"`.  
**Jawaban:**  
warna = ("merah", "biru")  
data = list(warna)  
data[1] = "kuning"  
warna = tuple(data)  
print(warna)  
 
**2. Soal:** Ganti item pertama menjadi 100.  
**Jawaban:**  
t = (1, 2)
d = list(t)  
d[0] = 100  
t = tuple(d)  
print(t)  
 
**3. Soal:** Tambahkan `"melon"`.  
**Jawaban:**  
t = ("apel",)  
t += ("melon",)  
print(t)  
  
**4. Soal:** Hapus angka 2.  
**Jawaban:**  
t = (1, 2, 3)  
d = list(t)   
d.remove(2)  
t = tuple(d)  
print(t)  
  
**5. Soal:** Sisipkan `"b"` di tengah.  
**Jawaban:**  
t = ("a", "c")  
d = list(t)  
d.insert(1, "b")  
t = tuple(d)  
print(t)  

**6. Soal:** Urutkan angka dari kecil ke besar.  
**Jawaban:**  
t = (3, 1, 2)  
t = tuple(sorted(t))  
print(t)  

**Examples 4: Unpacking**   
**1. Soal:** Ambil item pertama ke `awal` dan sisanya ke `sisa`.  
**Jawaban:**  
nilai = (90, 80, 70)  
awal, *sisa = nilai  
print(awal, sisa)  

**2. Soal:** Bongkar tiga item.
**Jawaban:**  
a, b, c = (1, 2, 3)  
print(a, b, c)  

**3. Soal:** Tukar nilai `x` dan `y`.  
**Jawaban:**  
x, y = 5, 9  
x, y = y, x  
print(x, y)  

**4. Soal:** Ambil item terakhir.  
**Jawaban:**  
*awal, akhir = (1, 2, 3)  
print(akhir)  

**5. Soal:** Ambil item tengah sebagai list.  
**Jawaban:**  
a, *tengah, z = (1, 2, 3, 4)  
print(tengah)  
 
**6. Soal:** Ambil nama saja.  
**Jawaban:**  
nama, _ = ("Sari", 17)
print(nama)  

**Examples 5: Loop**   
**1. Soal:** Tampilkan semua nama satu per satu.  
**Jawaban:**  
nama = ("Andi", "Sari")  
for n in nama:  
    print(n)  

**2. Soal:** Tampilkan setiap angka dikali 10.  
**Jawaban:**  
for a in (1, 2, 3):  
    print(a * 10)  
 
**3. Soal:** Jumlahkan semua angka.  
**Jawaban:**  
total = 0  
for a in (4, 5, 6):  
    total += a  
print(total)  
 
**4. Soal:** Tampilkan angka genap saja.  
**Jawaban:**  
for a in (1, 2, 3, 4):  
    if a % 2 == 0:  
        print(a)  
 
**5. Soal:** Tampilkan nomor dan nama hari.   
**Jawaban:**  
for i, h in enumerate(("Senin", "Selasa"), 1):   
    print(i, h)  
 
**6. Soal:** Tampilkan isi tuple pakai `while`.  
**Jawaban:**  
t = ("x", "y")  
i = 0  
while i < len(t):  
    print(t[i])  
    i += 1  
 
**Examples 6: Join**  
**1. Soal:** Gabungkan dua tuple.  
**Jawaban:**  
a = (1, 2)  
b = (3, 4)  
print(a + b)  

**2. Soal:** Gabungkan dua tuple huruf.  
**Jawaban:**  
print(("a",) + ("b",))  

**3. Soal:** Gabungkan tiga tuple.   fdngf
**Jawaban:**  
print((1,) + (2,) + (3,))  
 
**4. Soal:** Ulang tuple tiga kali.  
**Jawaban:**  
print(("hai",) * 3)  

**5. Soal:** Buat tuple berisi empat angka nol.  
**Jawaban:**  
print((0,) * 4)  
 
**6. Soal:** Gabungkan lalu hitung panjangnya.  
**Jawaban:**  
t = (1, 2) + (3, 4, 5)  
print(len(t))   

**Examples 7: Method**   
**1. Soal:** Hitung berapa kali angka 5 muncul.  
**Jawaban:**  
angka = (5, 2, 5, 9, 5)  
print(angka.count(5))  
 
**2. Soal:** Hitung huruf `"a"`.  
**Jawaban:**  
print(("a", "b", "a").count("a"))  
 
**3. Soal:** Cari posisi angka 30.  
**Jawaban:**   
print((10, 20, 30).index(30))  
 
**3. Soal:** Hitung nilai `True`.   
**Jawaban:**  
print((True, True, False).count(True))  
 
**4. Soal:** Hitung nilai yang tidak ada.  
**Jawaban:**  
print((1, 2).count(9))  
 
**5. Soal:** Cari angka 4 mulai dari indeks 1.  
**Jawaban:**  
print((4, 1, 4, 2).index(4, 1))  

## Security and Privacy
Tidak ada dampak khusus.  

## Technical Summary
Latihan mencakup akses, pengubahan, unpacking, perulangan, penggabungan, dan method tuple.  

## Specifications
Tuple adalah tipe data bawaan Python.  

## Compatibility
Semua jawaban bisa dijalankan di Python 3.  

## References
W3Schools: https://www.w3schools.com/python/python_tuples_exercises.asp 
