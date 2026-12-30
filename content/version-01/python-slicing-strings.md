---
date: 2026-12-30T15:01:00+07:00
title: "Slicing Strings"
group: "Python"
sorts: 25
terms: "programming"
owner: ZakiiH
description: "Cara memotong dan mengambil sebagian isi teks di Python menggunakan indeks awal, akhir, maupun indeks negatif"
---

## General
Slicing Strings adalah teknik buat memotong dan mengambil sebagian potongan kata dari sebuah kalimat. Caranya tinggal tulis nama variabel diikuti kurung siku berisi titik dua, formatnya `[awal:akhir]`. Yang perlu diingat: hitungan huruf pertama selalu dimulai dari `0`, dan huruf pada posisi `akhir` nggak ikut terbawa (berhenti tepat satu langkah sebelumnya).

Kalau angka `awal` dikosongkan (`[:5]`), Python otomatis memotong dari huruf paling depan. Kalau angka `akhir` dikosongkan (`[2:]`), Python mengambil sisa teks sampai habis ke belakang. Kita juga bisa pakai angka minus (`-`) buat mulai menghitung mundur dari ujung belakang kalimat.

## Attribute
- **Format Dasar**: `teks[awal:akhir]` (posisi `akhir` tidak ikut diambil)
- **Potong dari Depan**: `teks[:akhir]`
- **Potong sampai Habis**: `teks[awal:]`
- **Indeks Negatif**: `teks[-5:-2]` (menghitung mundur dari karakter terakhir)

## Example

### code snippet 1
```python
b = "Hello, World!"
print(b[2:5])
```

### code snippet 2
```python
b = "Hello, World!"
print(b[:5])
```

### code snippet 3
```python
b = "Hello, World!"
print(b[2:])
```

### code snippet 4
```python
b = "Hello, World!"
print(b[-5:-2])
```

### code snippet 5
```python
kode = "ID-2026-ZAKII"
tahun = kode[3:7]
print(tahun)
```

## Security and Privacy
- Teknik slicing sering dipakai buat menyensor data pribadi (data masking) sebelum ditampilkan ke layar, misalnya cuma menampilkan 4 digit terakhir nomor HP atau rekening (`nomor[-4:]`)

## Technical Summary
- Operasi slicing di Python aman dari error `IndexError`; kalau angka akhir yang ditulis melebihi panjang teks aslinya, Python cukup mengambil sampai karakter terakhir saja tanpa bikin program berhenti

## Spesifications
- 

## Compability

| Teknik Potong Teks | Python 3.x | JavaScript | Java | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Ambil Sebagian Teks | `b[2:5]` | `b.slice(2, 5)` | `b.substring(2, 5)` | Sintaks kurung siku Python jauh lebih singkat |
| Indeks Negatif | `b[-5:-2]` | `b.slice(-5, -2)` | Tidak didukung langsung | Sangat praktis buat ambil bagian belakang teks |

## Reference
- W3Schools. (n.d.). Python - Slicing strings. https://www.w3schools.com/python/python_strings_slicing.asp
