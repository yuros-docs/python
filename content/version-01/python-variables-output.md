---
date: 2026-12-24T09:00:00+07:00
title: "Python Output Variables"
group: "python"
sorts: 15
terms: "programing"
owner: Rafiq Febrian
description: "Documentation output variables types in the python language"
---

## General
`Variables berguna untuk menampung isi data, mudahnya itu seperti gelas yang menampung isinya, biasanya menggunakan x y z dan mengisinya harus menggunakan tanda kutip 1 ataupun 2.`

## Attribute
`Menjelaskan apa saja yang akan menjadi output / hasil jika kita menggunakan variable.`

## Example

###  code snipet 1
```python
    x, y = "kita", "Bisa"   # Catatan: Jika ingin print harus sesuai urutan, agar tidak memunculkan error
    print(x)
    print(y) # Jika di jalankan kodenya akan menampilkan hasil yaitu Kita Bisa,
```
###  code snipet 2
```python
    x = y = z = 'Jeruk'
    print(x)
    print(y)
    prinz(z)  # Output yang akan muncul adalah Jeruk Jeruk Jeruk, karena ketiga variable tersebut isinya sama
```
###  code snipet 3
```python
    x = "Python"
    y = "itu"
    z = "seru"
    print(x, y, z) # Hasilnya akan muncul Python itu seru, # Berbeda jika kita menggunakan tanda +, karena akan memunculkan hasil Pytonituseru tanpa ada spasi
```

###  code snipet 4
```python
    x = "Python"
    y = "itu"
    z = "seru"
print(x + y + z) # Akan menampilkan hasil Pythonituseru
```
###  code snipet 5
```python
    x = 5
    y = 10
    print(x + y) # Akan menampilkan hasilnya yaitu 15, karena operator + berlaku untuk angka dan semua operator matematika bisa, tetapi jika operator + digunakan diantara angka dan huruf, akan menampilkan hasil error.
```

## Security and Privacy
None

## Technical Summary
optimal


## Spesifications
None

## Compability
| Komponen | Status Kompatibilitas | Catatan |
|---|---|---|
|Python| None| None |

## Reference

`W3Schools. (n.d.). Python - output variables. W3Schools. https://www.w3schools.com/python/python_variables_output.asp`



