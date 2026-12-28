---
date: 2026-12-29
title: "Code Challenge"
group: "Python dictionary"
sorts: 14 
terms: "Python"
owner: Nadaa Rifdah Humaida
description: "Python dictionary -- Code Challenge Translation"
---

## Permasalahan
1. Create a dictionary called car with the keys "brand", **"model"**, **"year"** and values **"Ford"**, **"Mustang"**, **2024**
2. Print the value of the **"model"** key
3. Add a new key **"color"** with the value **"red"**
4. Remove the **"brand"** key using pop()
5. Print the dictionary

## Solusi
``` python 
car = {
    "brand": "Ford",
    "model": "Mustang",
    "year": 2024
}
print(car["model"])
car["color"] = "red"
car.pop("brand")
print(car)
```
## Output
```
Mustang
{'model': 'Mustang', 'year': 2024, 'color': 'red'}
```
Penjelasannya: 
- car digunakan untuk membuat dictionary yang berisi tiga key, yaitu "brand", "model", dan "year" beserta nilainya.
- print(car["model"]) digunakan untuk menampilkan nilai dari key "model", yaitu "Mustang".
- car["color"] = "red" digunakan untuk menambahkan key baru "color" dengan nilai "red".
- car.pop("brand") digunakan untuk menghapus key "brand" beserta nilainya dari dictionary.
- print(car) digunakan untuk menampilkan isi dictionary setelah penambahan dan penghapusan elemen. Hasilnya berisi key "model", "year", dan "color".
## Reference
- W3Schools. (n.d.). Python dictionaries code challenge. https://www.w3schools.com/python/python_challenges_dictionaries_basics.asp (Diakses pada 29 Desember 2026). 