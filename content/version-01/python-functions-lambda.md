---
date: 2026-12-29T09:00:00+07:00
title: "Functions-Lambda"
group: "Python"
sorts: 6
terms: "programming"
owner: "Renayla Nawwaf Putri Marenda"
description: "Fungsi singkat tanpa nama"
---

---

# Functions – Lambda

## General
*Lambda* itu fungsi kecil tanpa nama. Bentuknya `lambda parameter: ekspresi`. Boleh banyak parameter, tapi isinya cuma satu ekspresi.

## Contoh 1: Satu parameter
```python
tambah10 = lambda a: a + 10
print(tambah10(5))  # 15
```

## Contoh 2: Dua parameter
```python
kali = lambda a, b: a * b
print(kali(4, 5))  # 20
```

## Contoh 3: Dengan map()
```python
print(list(map(lambda x: x * 2, [1, 2, 3])))
```

## Contoh 4: Dengan filter()
```python
print(list(filter(lambda x: x % 2 == 0, [1, 2, 3, 4])))
```

## Contoh 5: Dengan sorted()
```python
kata = ["pisang", "apel", "mangga"]
print(sorted(kata, key=lambda k: len(k)))
```

## Contoh 6: Lambda di dalam fungsi
```python
def pengali(n):
    return lambda a: a * n

dobel = pengali(2)

## Attribute
| Atribut | Keterangan |
|---|---|
| `lambda` | Kata kunci pembuat fungsi anonim |
| `Parameter` | Boleh nol atau lebih |
| `Ekspresi` | Satu ekspresi yang otomatis menjadi hasil |

## Example

### code snipet 1

Satu parameter

Lambda ini menerima satu angka dan menambahkan 10.

```python
tambah10 = lambda a: a + 10
print(tambah10(5))  # 15
```

### code snipet 2

Dua parameter

Parameter dipisahkan dengan koma, sama seperti fungsi biasa.

```python
kali = lambda a, b: a * b
print(kali(4, 5))  # 20
```

### code snipet 3

Dengan map()

`map()` menerapkan lambda ke setiap item.

```python
print(list(map(lambda x: x * 2, [1, 2, 3])))
```

### code snipet 4

Dengan filter()

`filter()` hanya menyimpan item yang menghasilkan `True`.

```python
print(list(filter(lambda x: x % 2 == 0, [1, 2, 3, 4])))
```

### code snipet 5

Dengan sorted()

`key` menentukan dasar pengurutan, di sini panjang kata.

```python
kata = ["pisang", "apel", "mangga"]
print(sorted(kata, key=lambda k: len(k)))
```

### code snipet 6

Lambda di dalam fungsi

Fungsi luar membuat lambda baru yang mengingat nilai `n`.

```python
def pengali(n):
    return lambda a: a * n

dobel = pengali(2)
print(dobel(11))  # 22
```

## Security and Privacy
Jangan membuat lambda dari teks masukan pengguna memakai `eval()` karena kode berbahaya dapat ikut dijalankan.

## Technical Summary
Lambda tidak dapat berisi pernyataan seperti `return` atau perulangan `for`. Namanya tercatat sebagai `<lambda>`.

## Spesifications
Sintaks: `lambda parameter: ekspresi`.

## Compability
| Teknologi / fitur | Versi Python | Keterangan |
|---|---|---|
| lambda | 2 dan 3 | Didukung |
| Membongkar tuple di parameter | Hanya Python 2 | Dihapus di Python 3 |

## Reference
https://www.w3schools.com/python/default.asp
