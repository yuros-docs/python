---
date: 2026-12-28 17:59:00 +0700
title: hapus item set
group: python sets
sorts: 71
terms: programming
owner: tiara sasa sabilah
description: membahas cara menghapus item set di python
---
## General
**Remove Set Items**  
Untuk menghapus item set bisa pakai `remove()`, `discard()`, atau `pop()`. Kalau mau mengosongkan set pakai `clear()`, dan kalau mau menghapus set-nya pakai `del`.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `remove()` | Menghapus item, error kalau tidak ada |
| `discard()` | Menghapus item, tidak error kalau tidak ada |
| `pop()` | Menghapus satu item sembarang |
| `clear()` | Mengosongkan set |
| `del` | Menghapus set sepenuhnya |

## Examples
**Examples 1: remove()**    
thisset = {"apple", "banana", "cherry"}  
thisset.remove("banana")  
print(thisset)  

**Example 1.1**  
a = {1, 2, 3}  
a.remove(2)  
print(a)   

**Example 1.2**  
h = {"kucing", "ikan"}  
h.remove("ikan")  
print(h)  

**Example 1.3**  
s = {"x"}  
s.remove("x")  
print(s)  # set()  

**Example 1.4**  
s = {1}  
if 5 in s:  
    s.remove(5)  
print(s)  

**Example 1.5**  
s = {1}  
try:  
    s.remove(9)  
except KeyError:  
    print("Item tidak ada")  

**Examples 2: discard()**  
thisset = {"apple", "banana", "cherry"}  
thisset.discard("banana")  
print(thisset)  

**Example 2.1**  
a = {1, 2, 3}  
a.discard(1)  
print(a)  

**Example 2.2**  
s = {"apel"}  
s.discard("jeruk")  
print(s)  

**Example 2.3**  
s = set()  
s.discard(1)  
print(s)  

**Example 2.4**  
nama = {"Andi", "Budi"}  
nama.discard("Budi")  
print(nama)  

**Example 2.5**  
s = {1, 2, 3, 4}  
for n in (2, 4, 6):  
    s.discard(n)  
print(s)  

**Examples 3: pop()**  
thisset = {"apple", "banana", "cherry"}  
x = thisset.pop()  
print(x)  
print(thisset)  

**Example 3.1**   
a = {10, 20}  
print(a.pop())  
print(a)  

**Example 3.2**   
s = {"satu"}  
item = s.pop()  
print(item, s)  

**Example 3.3**   
s = {1, 2, 3}  
s.pop()  
print(len(s))  

**Example 3.4**   
s = {4, 5, 6}  
while s:  
    print(s.pop())  

**Example 3.5**  
s = set()  
try:  
    s.pop()  
except KeyError:  
    print("Set kosong")  

**Examples 4: clear()**    
thisset = {"apple", "banana", "cherry"}  
thisset.clear()  
print(thisset)  

**Example 4.1**  
a = {1, 2}  
a.clear()  
print(a)  

**Example 4.2**  
h = {"ikan"}  
h.clear()  
print(len(h))  

**Example 4.3**  
s = {True}  
s.clear()  
print(type(s))  

**Example 4.4**  
s = {1}  
s.clear()  
s.add(2)  
print(s)  

**Example 4.5**  
a = {1, 2}  
b = a  
a.clear()  
print(b)  # ikut kosong  

**Examples 5: del**  
thisset = {"apple", "banana", "cherry"}  
del thisset  
print(thisset)  # NameError  

**Example 5.1**  
a = {1}  
del a  

**Example 5.2**  
x = {1}  
y = {2}  
del x, y  

**Example 5.3**  
s = set()  
del s  

**Example 5.4**  
a = {1, 2}  
b = a  
del a  
print(b)  # set masih ada lewat b  

**Example 5.5**  
s = {"z"}  
del s  
try:  
    print(s)  
except NameError:  
    print("Set sudah dihapus")  

## Security and Privacy
`del` dan `clear()` tidak menjamin data benar-benar hilang dari memori jadi jangan diandalkan untuk menghapus data rahasia.

## Technical Summary
`remove()`, `discard()`, dan `pop()` rata-rata O(1). `clear()` O(n).

## Specifications
`remove()`, `discard()`, `pop()`, dan `clear()` adalah method bawaan set.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_sets_remove.asp
