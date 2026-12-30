---
date: 2026-12-28 18:50:00 +0700
title: set loop
group: python sets
sorts: 72
terms: programming
owner: tiara sasa sabilah
description: membahas cara melakukan perulangan pada set di python
---
## General
**Loop Sets**  
Kita bisa membaca semua item di dalam set memakai perulangan `for`. Karena set tidak punya indeks, itemnya tidak bisa dipanggil pakai nomor urut.

## Attributes
| Fungsi/Perintah | Pengertian |
|---|---|
| `for` | Membaca item satu per satu |
| `sorted()` | Mengurutkan item, hasilnya list |
| `enumerate()` | Memberi nomor urut saat perulangan |

## Examples
**Examples 1: Loop dengan for**   
thisset = {"apple", "banana", "cherry"}  
for x in thisset:  
    print(x)  

**Example 1.1**  
for a in {1, 2, 3}:  
    print(a)  

**Example 1.2**  
total = 0  
for n in {10, 20, 30}:  
    total += n  
print(total)  

**Example 1.3**  
for h in {"kucing", "ikan"}:  
    print(h.upper())  

**Example 1.4**  
for n in {1, 2, 3, 4}:  
    if n % 2 == 0:  
        print(n, "genap")  

**Example 1.5**  
for i, nama in enumerate(sorted({"Citra", "Andi"}), 1):  
    print(i, nama)  

## Security and Privacy
Tidak ada dampak khusus.

## Technical Summary
Membaca semua item set membutuhkan waktu O(n).

## Specifications
Set adalah *iterable*, jadi bisa langsung dipakai di perulangan `for`.

## Compatibility
Semua contoh bisa dijalankan di Python 3.

## References
W3Schools: https://www.w3schools.com/python/python_sets_loop.asp 
