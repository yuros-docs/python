---
date: 2026-12-28 19:20:00 +0700
title: gabung set 
group: python sets
sorts: 73
terms: programming
owner: tiara sasa sabilah
description: membahas cara menggabungkan dan membandingkan set di python
---
## General
**Join Sets**
Ada beberapa cara mengolah dua set: digabung, diambil yang sama, atau diambil yang berbeda.

## Attribute
| Fungsi | Pengertian |
|---|---|
| `union()` | Menggabungkan semua item |
| `update()` | Menambahkan item ke set pertama |
| `intersection()` | Mengambil item yang sama |
| `difference()` | Mengambil item yang hanya ada di set pertama |
| `symmetric_difference()` | Mengambil item yang tidak sama |

## Examples
**Examples 1: union()**  
set1 = {"a", "b", "c"}  
set2 = {1, 2, 3}  
set3 = set1.union(set2)  
print(set3)  

**Example 1.1**
a = {1, 2}  
b = {2, 3}  
print(a.union(b))  

**Example 1.2**  
a = {"a", "b"}  
b = {"c"}  
print(a.union(b)) 

**Example 1.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
print(a.union(b))  

**Example 1.4**  
a = {10}  
b = {10}  
print(a.union(b))  

**Example 1.5**  
a = set()  
b = {1, 4}  
print(a.union(b))  

**Examples 2: Operator |**  
set1 = {"a", "b", "c"}  
set2 = {1, 2, 3}  
set3 = set1 | set2  
print(set3)  

**Example 2.1**  
a = {1, 2}  
b = {2, 3}  
print(a | b)  

**Example 2.2**  
a = {"a", "b"}  
b = {"c"}  
print(a | b)  

**Example 2.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
print(a | b)  

**Example 2.4**  
a = {10}  
b = {10}  
print(a | b)  

**Example 2.5**  
a = set()  
b = {1, 4}  
print(a | b)  

## Examples 3: update()
set1 = {"a", "b", "c"}  
set2 = {1, 2, 3}  
set1.update(set2)  
print(set1)  

**Example 3.1**  
a = {1, 2}  
b = {2, 3}  
a.update(b)  
print(a)  

**Example 3.2**  
a = {"a", "b"}  
b = {"c"}  
a.update(b) 
print(a)  

**Example 3.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
a.update(b)  
print(a)  

**Example 3.4**   
a = {10}  
b = {10}  
a.update(b)  
print(a)  

**Example 3.5**  
a = set()  
b = {1, 4}  
a.update(b)  
print(a)  

**Examples 4: intersection() atau &**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
z = x.intersection(y)  
print(z)  

**Example 4.1**  
a = {1, 2}  
b = {2, 3}  
print(a & b)  

**Example 4.2**  
a = {"a", "b"}  
b = {"c"}  
print(a & b)  

**Example 4.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
print(a & b)  

**Example 4.4**  
a = {10}  
b = {10}  
print(a & b)  

**Example 4.5**  
a = set()  
b = {1, 4}  
print(a & b)  

**Examples 5: intersection_update()**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
x.intersection_update(y)  
print(x)  

**Example 5.1**  
a = {1, 2}  
b = {2, 3}  
a.intersection_update(b)  
print(a)  

**Example 5.2**  
a = {"a", "b"}  
b = {"c"}  
a.intersection_update(b)  
print(a)  

**Example 5.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
a.intersection_update(b)  
print(a)  

**Example 5.4**  
a = {10}  
b = {10}  
a.intersection_update(b)  
print(a)  

**Example 5.5**  
a = set()  
b = {1, 4}  
a.intersection_update(b)  
print(a)  

**Examples 6: difference() atau -**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
z = x.difference(y)  
print(z)  

**Example 6.1**  
a = {1, 2}  
b = {2, 3}  
print(a - b)  

**Example 6.2**  
a = {"a", "b"}  
b = {"c"}  
print(a - b)  

**Example 6.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
print(a - b)  

**Example 6.4**  
a = {10}  
b = {10}  
print(a - b)  

**Example 6.5**  
a = set()  
b = {1, 4}  
print(a - b)  

**Examples 7: difference_update()**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
x.difference_update(y)    
print(x)  

**Example 7.1**  
a = {1, 2}  
b = {2, 3}  
a.difference_update(b)  
print(a)  

**Example 7.2**  
a = {"a", "b"}  
b = {"c"}  
a.difference_update(b)  
print(a)  

**Example 7.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
a.difference_update(b)  
print(a)  

**Example 7.4**
a = {10}  
b = {10}  
a.difference_update(b)  
print(a)  

**Example 7.5**  
a = set()  
b = {1, 4}  
a.difference_update(b)  
print(a)  

**Examples 8: symmetric_difference() atau ^**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
z = x.symmetric_difference(y)  
print(z)  

**Example 8.1**  
a = {1, 2}  
b = {2, 3}  
print(a ^ b)  

**Example 8.2**  
a = {"a", "b"}  
b = {"c"}  
print(a ^ b)  

**Example 8.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
print(a ^ b)  

**Example 8.4**  
a = {10}
b = {10}
print(a ^ b)

**Example 8.5**  
a = set()  
b = {1, 4}  
print(a ^ b)  

**Examples 9: symmetric_difference_update()**  
x = {"apple", "banana", "cherry"}  
y = {"google", "microsoft", "apple"}  
x.symmetric_difference_update(y)  
print(x)  

**Example 9.1**  
a = {1, 2}  
b = {2, 3}  
a.symmetric_difference_update(b)  
print(a)  

**Example 9.2**  
a = {"a", "b"}  
b = {"c"}  
a.symmetric_difference_update(b)  
print(a)  

**Example 9.3**  
a = {5, 6, 7}  
b = {6, 7, 8}  
a.symmetric_difference_update(b)  
print(a)  

**Example 9.4**  
a = {10}  
b = {10}  
a.symmetric_difference_update(b)  
print(a)  

**Example 9.5**  
a = set()  
b = {1, 4}  
a.symmetric_difference_update(b)  
print(a)  

## Security and Privacy
Hati-hati disaat menggabungkan data pribadi dari sumber yang berbeda.

## Technical Summary
`union()` membutuhkan waktu sekitar O(n + m), dan `intersection()` rata-rata O(min(n, m)).

## Specifications
Operasi ini mengikuti operasi himpunan di matematika.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_sets_join.asp
