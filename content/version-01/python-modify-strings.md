---
date: 2026-12-30T14:51:00+07:00
title: "Modify Strings"
group: "Python"
sorts: 26
terms: "programming"
owner: ZakiiH
description: "Cara mengubah huruf besar/kecil, menghapus spasi berlebih, mengganti kata, dan memecah teks di Python"
---

## General
Python punya banyak fungsi bawaan (built-in methods) yang praktis buat merapikan atau mengubah tampilan teks tanpa perlu ribet bikin kode dari nol. Kita bisa mengubah semua huruf jadi kapital atau kecil semua, menghapus spasi kosong yang nggak sengaja ketik di awal dan akhir kalimat, mengganti kata tertentu dengan kata baru, sampai memecah satu kalimat menjadi daftar (list) berisi potongan kata.

## Attribute
- **`.upper()`**: Mengubah semua huruf menjadi HURUF BESAR
- **`.lower()`**: Mengubah semua huruf menjadi huruf kecil
- **`.strip()`**: Menghapus spasi kosong di bagian paling awal dan paling akhir teks
- **`.replace(lama, baru)`**: Mengganti kata atau huruf tertentu dengan yang baru
- **`.split(pemisah)`**: Memecah teks menjadi beberapa bagian dalam bentuk list

## Example

### code snippet 1
```python
a = "Hello, World!"
print(a.upper())
```

### code snippet 2
```python
a = "Hello, World!"
print(a.lower())
```

### code snippet 3
```python
a = " Hello, World! "
print(a.strip())
```

### code snippet 4
```python
a = "Hello, World!"
print(a.replace("H", "J"))
```

### code snippet 5
```python
a = "Hello, World!"
print(a.split(","))
```

## Security and Privacy
- Sebelum menyimpan alamat email atau username ke database, sebaiknya dirapikan dulu pakai `.strip().lower()` supaya nggak ada akun ganda cuma gara-gara beda huruf kapital atau spasi di ujung

## Technical Summary
- Semua metode di atas nggak mengubah variabel teks aslinya secara langsung, melainkan menghasilkan salinan teks baru yang sudah dimodifikasi

## Spesifications
- P

## Compability

| Fungsi Ubah Teks | Python 3.x | JavaScript | Java | Catatan |
| :--- | :--- | :--- | :--- | :--- |
| Huruf Besar / Kecil | `.upper()` / `.lower()` | `.toUpperCase()` / `.toLowerCase()` | `.toUpperCase()` / `.toLowerCase()` | Nama fungsi di Python lebih pendek |
| Hapus Spasi Ujung | `.strip()` | `.trim()` | `.trim()` | Fungsi sama, cuma beda istilah nama metode |

## Reference
- W3Schools. (n.d.). Python - Modify strings. https://www.w3schools.com/python/python_strings_modify.asp
