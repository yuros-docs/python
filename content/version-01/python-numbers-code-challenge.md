---
date: 2026-12-30T13:48:00+07:00
title: "Python Numbers - Code Challenge"
group: "Python"
sorts: 21
terms: "programming"
owner: ZakiiH
description: "Latihan praktik membedakan tipe data angka int, float, dan complex di Python"
---

## General
Bagian ini isinya latihan singkat dari W3Schools buat ngecek apakah kita sudah paham cara nulis tiga tipe angka di Python. Di sini kita diminta bikin tiga variabel: `x` diisi angka bulat (`5`), `y` diisi angka desimal (`3.14`), dan `z` diisi angka kompleks (`2+3j`), lalu mencetak tipe masing-masing pakai `type()`.

## Attribute
- **Isi Tantangan**: Variabel `x = 5`, `y = 3.14`, dan `z = 2+3j`
- **Perintah Cek**: `print(type(...))`

## Example

### code snippet 1
```python
x = 5
print(type(x))
```

### code snippet 2
```python
y = 3.14
print(type(y))
```

### code snippet 3
```python
z = 2 + 3j
print(type(z))
```

### code snippet 4
```python
x = 5
y = 3.14
z = 2 + 3j

print(type(x))
print(type(y))
print(type(z))
```

### code snippet 5
```python
angka = 5
desimal = float(angka)
print(desimal)
```

## Security and Privacy
- Kalau ngitung uang pakai `float` biasa kadang suka ada selisih koma tipis banget di belakang. Buat aplikasi keuangan, lebih aman pakai modul `decimal`

## Technical Summary
- Huruf `j` pada angka kompleks harus nempel sama angka (misal `1j`), kalau cuma nulis `j` aja bakal dianggap nama variabel

## Spesifications
- 

## Compability

| Contoh Kode | Python 3.x | JavaScript | Java / C++ | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| `y = 3.14` | `float` | `Number` | `double` | Koma desimal wajib pakai tanda titik (`.`) |
| `z = 2 + 3j` | `complex` | Nggak didukung | Nggak didukung | Fitur matematika bawaan Python |

## Reference
W3Schools. (n.d.). Python numbers. https://www.w3schools.com/python/python_numbers.asp

