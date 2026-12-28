---
date: 2026-12-27
title: "Python If...Else Code Challenge"
group: "Python If...Else "
sorts: 8
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python If...Else -- Code Challenge Translation"
---

## Permasalahan
1. Create a variable age with the value 20
2. Write an if statement that prints `"Child"` if age is less than 13
3. Add an elif that prints `"Teenager"` if age is less than 18
4. Add an else that prints `"Adult"`
## Solusi
``` python 
age = 20

if age < 13:
    print("Child")
elif age < 18:
    print("Teenager")
else:
    print("Adult")
```
Program memeriksa nilai variabel age secara berurutan. Pertama, program memeriksa apakah usia kurang dari 13 tahun. Jika tidak, program memeriksa apakah usia kurang dari 18 tahun. Karena age bernilai 20, kedua kondisi tidak terpenuhi sehingga program menjalankan bagian else dan menampilkan "Adult".
## Output
```
Adult
```
Output yang dihasilkan adalah `"Adult"` karena nilai age adalah 20, sehingga tidak memenuhi kondisi usia kurang dari 13 maupun kurang dari 18 tahun.
## Reference
- W3Schools. (n.d.). Python if...else code challenge. https://www.w3schools.com/python/python_challenges_if_basics.asp (Diakses pada 27 Desember 2026).