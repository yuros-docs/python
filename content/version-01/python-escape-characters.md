---
date: 2026-12-30T14:45:00+07:00
title: "Python Escape Characters"
group: "Python"
sorts: 28
terms: "programming"
owner: ZakiiH
description: "Cara menyelipkan karakter khusus seperti tanda kutip atau baris baru di dalam teks Python"
---

## General
Kadang waktu nulis teks (string) di Python, kita perlu memasukkan karakter yang sebenarnya dilarang atau bentrok sama sintaks Python, misalnya menaruh tanda kutip ganda di dalam teks yang juga dibungkus tanda kutip ganda. Buat mengakalinya, kita pakai escape character, yaitu tanda garis miring terbalik (`\`) yang diikuti karakter yang mau kita sisipkan.

## Attribute
- **Backslash (`\`)**: Karakter utama untuk mengaktifkan escape sequence
- **Simbol Umum di W3Schools**: `\'` (kutip satu), `\"` (kutip dua), `\\` (garis miring terbalik), `\n` (baris baru), `\r` (carriage return), `\t` (tab), `\b` (backspace), `\f` (form feed), `\ooo` (nilai oktal), dan `\xhh` (nilai heksadesimal)

## Example

### code snippet 1
```python
txt = "We are the so-called \"Vikings\" from the north."
print(txt)
```

### code snippet 2
```python
txt = 'It\'s alright.'
print(txt)
```

### code snippet 3
```python
txt = "This will insert one \\ (backslash)."
print(txt)
```

### code snippet 4
```python
txt = "Hello\nWorld!"
print(txt)
```

### code snippet 5
```python
txt = "Hello\tWorld!"
print(txt)
```

## Security and Privacy
- Penulisan karakter escape yang nggak hati-hati waktu memproses input pengguna atau alamat folder file (file path) di Windows bisa memicu kesalahan pembacaan teks atau celah injeksi karakter kontrol pada log aplikasi

## Technical Summary
- Interpreter Python otomatis menerjemahkan kombinasi backslash dan karakter di sebelahnya menjadi satu karakter khusus waktu teks disimpan di memori

## Spesifications
- 

## Compability

| Fitur / Sintaks | Python 3.x | Python 2.7 | JavaScript |
| :--- | :--- | :--- | :--- |
| Escape kutip (`\"`, `\'`) | Didukung | Didukung | Didukung |
| Baris baru & Tab (`\n`, `\t`) | Didukung | Didukung | Didukung |

## Reference
- W3Schools. (n.d.). Python - Escape characters.https://www.w3schools.com/python/python_strings_escape.asp
