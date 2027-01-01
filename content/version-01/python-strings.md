---
date: 2026-12-30T15:05:00+07:00
title: "Python Strings"
group: "Python"
sorts: 24
terms: "programming"
owner: ZakiiH
description: "Pengenalan dasar teks (string) di Python, cara penulisan multi-baris, mengambil huruf per indeks, dan mengecek kata"
---

## General
Di Python, string itu tipe data buat menyimpan teks atau kalimat. Cara bikinnya gampang, tinggal apit tulisannya pakai tanda kutip satu (`'...'`) atau kutip dua (`"..."`), dua-duanya sama aja. Kalau teksnya panjang dan berbaris-baris (multiline), tinggal pakai tiga tanda kutip (`"""..."""` atau `'''...'''`).

teks itu dianggap kayak deretan huruf (array), jadi kita bisa ambil huruf tertentu pakai kurung siku `[]` (hitungan indeksnya mulai dari `0`), ngitung panjang teks pakai `len()`, sampai ngecek apakah suatu kata ada di dalam kalimat pakai kata kunci `in` atau `not in`.

## Attribute
- **Penulisan Teks**: Kutip satu `'...'`, kutip dua `"..."`, atau kutip tiga `"""..."""` untuk banyak baris
- **Alat Bantu Dasar**: `len()` untuk hitung jumlah karakter, `in` / `not in` untuk cek keberadaan kata, dan `for` untuk mengulang tiap huruf

## Example

### code snippet 1
```python
print("Hello")
print('Hello')
```

### code snippet 2
```python
a = """Lorem ipsum dolor sit amet,
consectetur adipiscing elit,
sed do eiusmod tempor incididunt."""
print(a)
```

### code snippet 3
```python
a = "Hello, World!"
print(a[1])
print(len(a))
```

### code snippet 4
```python
for x in "banana":
    print(x)
```

### code snippet 5
```python
txt = "The best things in life are free!"
print("free" in txt)
print("expensive" not in txt)
```

## Security and Privacy
- Kalau nerima input teks dari pengguna (misalnya kolom komentar atau pencarian), pastikan teksnya dicek dulu panjangnya pakai `len()` supaya nggak kepanjangan dan membebani memori server

## Technical Summary
- Teks (string) di Python bersifat immutable (nggak bisa diubah langsung per hurufnya setelah dibuat) dan otomatis pakai standar pengkodean UTF-8, jadi emoji maupun huruf asing bisa langsung ditulis tanpa error

## Spesifications
- 

## Compability

| Fitur String | Python 3.x | JavaScript | Java / C++ | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Teks Banyak Baris | `"""..."""` | `` `...` `` (Backtick) | `"""..."""` (Java 15+) | Python sudah mendukung ini sejak lama |
| Cek Kata dalam Teks | `"kata" in txt` | `txt.includes("kata")` | `txt.contains("kata")` | Peka huruf besar dan kecil (case-sensitive) |

## Reference
-  W3Schools. (n.d.). Python strings. https://www.w3schools.com/python/python_strings.asp
