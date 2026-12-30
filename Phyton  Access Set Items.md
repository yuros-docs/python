---
date: 2026-12-28 13:15:00 +0700
title: mengakses item himpunan
group: python sets
sorts: 69
terms: programming
owner: tiara sasa sabilah
description: membahas cara mengakses item set di Python
---
## General
**Access Set Items**  
Item di dalam set tidak bisa diakses melalui indeks atau key. Caranya pakai perulangan `for`, atau cek keberadaan item pakai `in` dan `not in`.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Membaca item satu per satu |
| `in` | Mengecek item ada di dalam set |
| `not in` | Mengecek item tidak ada di dalam set |

## Examples
**Examples 1: Loop Item Set**    
thisset = {"apple", "banana", "cherry"}  
for x in thisset:  
    print(x)  

**Example 1.1**  
for a in {1, 2, 3}:  
    print(a)  

**Example 1.2**  
for h in {"kucing", "ikan"}:  
    print("Hewan:", h)  

**Example 1.3**  
for n in {10, 20}:  
    print(n * 2)  

**Example 1.4**  
total = 0  
for n in {5, 15, 25}:  
    total += n  
print(total)  

**Example 1.5**  
for k in sorted({"c", "a", "b"}):  
    print(k)  # tampil berurutan  

**Examples 2: Cek Item dengan in**  
thisset = {"apple", "banana", "cherry"}  
print("banana" in thisset)  

**Example 2.1**  
print(2 in {1, 2, 3})  

**Example 2.2**  
print("apel" in {"jeruk", "melon"})  

**Example 2.3**  
hari = {"Sabtu", "Minggu"}  
if "Minggu" in hari:  
    print("Libur")  

**Example 2.4**  
vokal = {"a", "i", "u", "e", "o"}  
print("b" in vokal)  

**Example 2.5**  
nama = {"Andi", "Sari"}  
cari = "Sari"  
print(cari in nama)  

**Examples 3: Cek Item dengan not in**  
thisset = {"apple", "banana", "cherry"}  
print("banana" not in thisset)  

**Example 3.1**  
print(5 not in {1, 2, 3})  

**Example 3.2**  
print("kopi" not in {"teh", "kopi"})  

**Example 3.3**  
daftar = {"Andi"}  
if "Budi" not in daftar:  
    print("Budi belum terdaftar")  

**Example 3.4**  
angka = {2, 4, 6}  
print(3 not in angka)  

**Example 3.5**  
warna = {"merah"}  
print("Merah" not in warna)  # huruf besar kecil dibedakan  

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
Perulangan seluruh item membutuhkan waktu O(n), sedangkan pengecekan dengan `in` rata-rata O(1).

## Specifications
`in` dan `not in` adalah operator keanggotaan di Python.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

# References
W3Schools: https://www.w3schools.com/python/python_sets_access.asp
