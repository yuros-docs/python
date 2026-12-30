---
date: 2026-12-28 16:00:00 +0700
title: himpunan Python
group: python sets
sorts: 68
terms: programming
owner: tiara sasa sabilah
description: membahas pengertian dan cara membuat set di python
---
## General
**Sets**  
Set dipakai untuk menyimpan beberapa nilai dalam satu variabel, set tidak berurutan, tidak punya indeks, dan tidak boleh ada nilai ganda. Item yang sudah ada tidak bisa diganti, tapi kita bisa menambah atau menghapus item.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `{}` | Membuat set yang ada isinya |
| `set()` | Membuat set, termasuk set kosong |
| `len()` | Menghitung jumlah item |
| `type()` | Melihat tipe data |

## Examples
**Examples 1: Membuat Set**    
thisset = {"apple", "banana", "cherry"}  
print(thisset)  

**Example 1.1**  
angka = {1, 2, 3}  
print(angka)  

**Example 1.2**  
hewan = {"kucing", "ikan"}  
print(hewan)  

**Example 1.3**  
huruf = {"a", "b", "c"}  
print(huruf)  

**Example 1.4**  
nilai = {70.5, 80.0}  
print(nilai)  

**Example 1.5**  
hari = {"Senin", "Selasa"}    
print("Senin" in hari)  

**Examples 2: Tidak Boleh Duplikat**  
thisset = {"apple", "banana", "cherry", "apple"}  
print(thisset)  

**Example 2.1**  
angka = {1, 1, 2, 2}  
print(angka)  

**Example 2.2**  
nama = {"Andi", "Andi"}  
print(len(nama))  

**Example 2.3**  
data = [5, 5, 6]  
print(set(data))

**Example 2.4**  
print({True, 1, 2})  # True dan 1 dianggap sama  

**Example 2.5**  
print({False, 0})  # False dan 0 dianggap sama  

**Examples 3: Panjang Set**     
thisset = {"apple", "banana", "cherry"}  
print(len(thisset))  

**Example 3.1**  
print(len({1, 2, 3, 4}))  

**Example 3.2**  
print(len({"a"}))  

**Example 3.3**  
kosong = set()  
print(len(kosong))  

**Example 3.4**  
print(len({9, 9, 9}))

**Example 3.5**  
print(len(set("banana")))  

**Examples 4: Tipe Data dalam Set**    
set1 = {"abc", 34, True, 40, "male"}  
print(set1)  
print(type(set1))  

**Example 4.1**  
print({"apel", "jeruk"})  

**Example 4.2**  
print({1, 5, 7})  

**Example 4.3**  
print({True, False})  

**Example 4.4**  
print({(1, 2), (3, 4)})  # tuple boleh  

**Example 4.5**  
print({"Sari", 17, 3.5})  

**Examples 5: Constructor set()**    
thisset = set(("apple", "banana", "cherry"))  
print(thisset)  

**Example 5.1**  
print(set([1, 2, 3]))  

**Example 5.2**  
print(set("halo"))  

**Example 5.3**  
print(set(range(5)))  

**Example 5.4**  
kosong = set()  
print(type(kosong))  

**Example 5.5**  
t = ("x", "y", "x")  
print(set(t))  

## Security and Privacy
Tidak ada dampak khusus. Set tidak mengenkripsi data.

## Technical Summary
Mengecek apakah suatu item ada di dalam set rata-rata membutuhkan waktu O(1) dan urutan tampilan set bisa berbeda-beda.

## Specifications
Set adalah tipe data bawaan Python.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_sets.asp
