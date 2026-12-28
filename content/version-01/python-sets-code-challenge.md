---
date: 2026-12-29
title: "Code Challenge"
group: "Python Sets"
sorts: 3
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python Sets -- Code Challenge Translation"
---

## Permasalahan
1. Create a set called colors with the values `"red", "green", "blue"`
2. Print the set
3. Add "yellow" to the set using add()
4. Remove "green" from the set using discard()
5. Print the number of items using len()
## Solusi
``` python 
colors = {"red", "green", "blue"}

print(colors)

colors.add("yellow")

colors.discard("green")

print(len(colors))

```
## Output
```
3
```
Penjelasannya: 
- colors membuat set berisi tiga warna.
- print(colors) menampilkan isi set.
- add("yellow") menambahkan warna kuning.
- discard("green") menghapus warna hijau.
- len(colors) menghitung jumlah elemen yang tersisa, yaitu 3.

## Reference
- W3Schools. (n.d.). Python sets code challenge. https://www.w3schools.com/python/python_challenges_sets_basics.asp (Diakses pada 29 Desember 2026).