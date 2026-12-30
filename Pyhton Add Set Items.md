---
date: 2026-12-28 17:40:00 +0700
title: atambahkan item set
group: python sets
sorts: 70
terms: programming
owner: tiara sasa sabilah
description: membahas cara menambahkan item ke dalam set di python
---
## General
**Add Set Items**   
Item set yang sudah ada tidak bisa diganti, tapi kita bisa menambahkan item baru.

## Attributes
| Fungsi | Pengertian |
|---|---|
| `add()` | Menambahkan satu item |
| `update()` | Menambahkan banyak item dari set atau iterable lain |

## Examples
**Examples 1: Menambah Satu Item**    
thisset = {"apple", "banana", "cherry"}  
thisset.add("orange")  
print(thisset)  

**Example 1.1**  
angka = {1, 2}  
angka.add(3)  
print(angka)  

**Example 1.2**  
hewan = {"kucing"}  
hewan.add("ikan")  
print(hewan)  

**Example 1.3**  
kosong = set()  
kosong.add("pertama")  
print(kosong)  

**Example 1.4**  
data = {5}  
data.add(5)  # sudah ada, tidak bertambah  
print(data)  

**Example 1.5**  
titik = {(0, 0)}  
titik.add((1, 2))  
print(titik)  

**Examples 2: Menggabungkan Set Lain**  
thisset = {"apple", "banana", "cherry"}  
tropical = {"pineapple", "mango", "papaya"}  
thisset.update(tropical)  
print(thisset)  

**Example 2.1**  
a = {1, 2}  
a.update({3, 4})  
print(a)  

**Example 2.2**  
kelas = {"Andi"}  
baru = {"Budi", "Sari"}  
kelas.update(baru)  
print(kelas)  

**Example 2.3**  
x = {"a", "b"}  
x.update({"b", "c"})  
print(x)  # "b" tidak dobel  

**Example 2.4**  
s = {1}  
s.update({2}, {3})  
print(s)  

**Example 2.5**  
warna = {"merah"} 
warna.update(set())  
print(warna)  

**Examples 3: Menambah dari Iterable Lain**  
thisset = {"apple", "banana", "cherry"}  
mylist = ["kiwi", "orange"]  
thisset.update(mylist)  
print(thisset)  

**Example 3.1**  
s = {1}  
s.update([2, 3])  
print(s)  

**Example 3.2**  
s = {"apel"}  
s.update(("jeruk", "melon"))  
rint(s)  

**Example 3.3**  
s = set()  
s.update("halo")  
print(s)  # per huruf  

**Example 3.4**  
s = {0}  
s.update(range(1, 4))  
print(s)  

**Example 3.5**  
s = {"id"}  
s.update({"nama": "Sari", "umur": 17})  
print(s)  # hanya key yang masuk  

## Security and Privacy
Hati-hati jika memasukkan data dari pengguna, sebaiknya dicek dulu sebelum ditambahkan.

## Technical Summary
`add()` rata-rata O(1). `update()` bergantung pada jumlah item yang ditambahkan.

## Specifications
`add()` dan `update()` adalah method bawaan set.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_sets_add.asp
