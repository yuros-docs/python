---
date: 2026-12-28 20:00:00 +0700
title: frozenset
group: python sets
sorts: 74
terms: programming
owner: tiara sasa sabilah
description: Membahas frozenset, yaitu set yang tidak bisa diubah di Python
---
##General
**Frozenset**  
Frozenset adalah versi set yang *immutable*. Isinya unik dan tidak berurutan seperti set, tapi tidak bisa ditambah atau dihapus setelah dibuat.

## Attributes
| Fungsi | Pengertian |
|---|---|
| `frozenset()` | Membuat frozenset |
| `union()` | Menggabungkan item |
| `issubset()` | Mengecek apakah semua item ada di set lain |
| `issuperset()` | Mengecek apakah berisi semua item set lain |
| `isdisjoint()` | Mengecek apakah tidak ada item yang sama |

## Examples
**Examples 1: Membuat Frozenset**   
x = frozenset({"apple", "banana", "cherry"})  
print(x)  
print(type(x))  

**Example 1.1**  
print(frozenset([1, 2, 2]))  

**Example 1.2**  
print(frozenset(("a", "b")))  

**Example 1.3**  
print(frozenset("halo"))  

**Example 1.4**  
print(frozenset(range(4)))  

**Example 1.5**  
kosong = frozenset()  
print(len(kosong))  

**Examples 2: Tidak Bisa Diubah**  
x = frozenset({1, 2})  
try:  
    x.add(3)  
except AttributeError:  
    print("Tidak bisa ditambah")  

**Example 2.1**  
x = frozenset({1})  
print(hasattr(x, "add"))  

**Example 2.2**  
x = frozenset({1})  
print(hasattr(x, "remove"))  

**Example 2.3**  
x = frozenset({1})  
y = x | {2}  # objek baru  
print(x, y)  

**Example 2.4**  
kunci = {frozenset({"a", "b"}): 10}  
print(kunci[frozenset({"b", "a"})])  

**Example 2.5**  
dalam = frozenset({1})  
luar = {dalam, frozenset({2})}  
print(len(luar))  

**Examples 3: Operasi Himpunan**    
a = frozenset({1, 2, 3})  
b = frozenset({3, 4})  
print(a.union(b))  

**Example 3.1**  
a = frozenset({1, 2})  
print(a & {2, 3})  

**Example 3.2**   
a = frozenset({1, 2})  
print(a - {2})  

**Example 3.3**
a = frozenset({1, 2})  
print(a ^ {2, 3})  

**Example 3.4**  
a = frozenset({1, 2})  
print(a.copy())  

**Example 3.5**  
a = frozenset({"x"})  
print(a.union(["y", "z"]))  

**Examples 4: Method Pengecekan**  
a = frozenset({1, 2})  
b = frozenset({1, 2, 3})  
print(a.issubset(b))  

**Example 4.1**  
print(frozenset({1, 2, 3}).issuperset({1}))  

**Example 4.2**  
print(frozenset({1}).isdisjoint({2}))  

**Example 4.3**  
print(frozenset({1, 2}) <= {1, 2})  

**Example 4.4**  
print(frozenset({1, 2}) < {1, 2})  

**Example 4.5**  
print(frozenset({5, 6}) > {5})  

## Security and privacy
Frozenset mencegah isinya diubah, tapi tidak mengenkripsi data.

## Technical summary
Karena tidak bisa diubah, frozenset bisa dipakai sebagai key dictionary atau item di dalam set, cek item rata-rata O(1).

## Specifications
Frozenset adalah tipe data bawaan Python.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_frozenset.asp
