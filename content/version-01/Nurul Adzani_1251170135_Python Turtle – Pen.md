---
date: 2026-12-27T14:00:00+07:00
title: "Python Turtle – Pen"
group: "Python"
sorts: 164
terms: "Programing"
owner: Nurul Adzani
description: "Mengatur pena kura-kura: penup(), pendown(), pensize(), hideturtle(), dan showturtle()."
---

## General

Kura-kura menggambar dengan sebuah pena.

- **Pena turun (pen down):** kura-kura menggambar saat bergerak. Ini kondisi default.
- **Pena naik (pen up):** kura-kura bergerak tanpa menggambar. Pakai `penup()` dan `pendown()` untuk mengaturnya.
- **Ukuran pena:** `pensize(n)` mengatur ketebalan garis dalam piksel (default 1). Ukuran baru berlaku untuk garis setelah perubahan.
- **Menyembunyikan kura-kura:** `hideturtle()` menyembunyikannya, `showturtle()` menampilkannya lagi. Kura-kura yang tersembunyi tetap bisa menggambar.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Modul | `turtle` (pustaka standar Python) |
| Keyword/fungsi utama | `penup()`, `pendown()`, `pensize()`, `hideturtle()`, `showturtle()`, `isdown()` |

## Example

### code snipet 1

**Pena turun secara default**

```python
import turtle

t = turtle.Turtle()
print(t.isdown())
t.penup()
print(t.isdown())
t.pendown()
print(t.isdown())

turtle.done()
```

Output:

```
True
False
True
```

`isdown()` mengecek apakah pena sedang turun. Awalnya `True`, jadi kura-kura selalu menggambar.

### code snipet 2

**Garis putus-putus dengan `penup()` dan `pendown()`**

```python
import turtle

t = turtle.Turtle()
t.forward(40)
t.penup()
t.forward(40)
t.pendown()
t.forward(40)
t.penup()
t.forward(40)
t.pendown()
t.forward(40)

turtle.done()
```

Hasil (jendela turtle): tiga garis pendek dengan dua celah di antaranya.

Kura-kura bergerak 200 piksel, tetapi hanya menggambar saat pena turun.

### code snipet 3

**Mengatur ukuran pena**

```python
import turtle

t = turtle.Turtle()
t.pensize(8)
t.forward(120)

turtle.done()
```

Hasil (jendela turtle): satu garis tebal sepanjang 120.

Ukuran default 1, jadi garis ini jauh lebih tebal dari biasanya.

### code snipet 4

**Mengubah ukuran pena saat menggambar**

```python
import turtle

t = turtle.Turtle()
t.pensize(2)
t.forward(40)
t.pensize(6)
t.forward(40)
t.pensize(12)
t.forward(40)

turtle.done()
```

Hasil (jendela turtle): satu garis lurus yang makin lama makin tebal (tiga bagian).

Ukuran baru hanya berlaku untuk garis setelah perubahan.

### code snipet 5

**Menyembunyikan dan menampilkan kura-kura**

```python
import turtle

t = turtle.Turtle()
t.hideturtle()
t.forward(100)
t.showturtle()
t.left(90)
t.forward(50)

turtle.done()
```

Hasil (jendela turtle): garis mendatar sepanjang 100 (digambar saat kura-kura tersembunyi), lalu garis ke atas sepanjang 50 dengan kura-kura terlihat di ujungnya.

Kura-kura yang disembunyikan tetap menggambar, hanya tidak terlihat.

## Security and Privacy

- Modul turtle tidak mengakses jaringan maupun file, dan hanya menggambar di jendela grafis, sehingga risikonya rendah.
- Jangan menamai file program `turtle.py`. Python akan mengimpor file itu, bukan modul turtle yang asli (*shadowing*).
- Seperti program Python lain, jangan menjalankan kode turtle dari sumber yang tidak tepercaya, karena kode tersebut tetap bisa menjalankan perintah Python apa pun.
- Contoh tidak memproses data pribadi.

## Technical Summary

- Status pena (naik atau turun) menentukan apakah gerakan meninggalkan garis. Status ini bisa dicek dengan `isdown()`.
- `penup()` hanya mengubah status pena. Posisi kura-kura tetap bisa berubah lewat `forward()`, `goto()`, dan lainnya.
- `pensize()` mengubah ketebalan garis yang digambar setelahnya, bukan garis yang sudah ada.
- `hideturtle()` hanya menyembunyikan ikon kura-kura, bukan menghentikan penggambaran.

## Spesifications

- Bahasa: Python 3, modul `turtle`.
- Ukuran pena default: 1. Nilai pada contoh: 8 (contoh 3) dan 2, 6, 12 (contoh 4).
- Contoh 1 memakai `print()` untuk menampilkan status pena sebagai teks.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Modul `turtle` termasuk pustaka standar |
| Windows dan macOS (installer python.org) | Didukung | Installer python.org menyertakan `tkinter`, yang dibutuhkan turtle |
| Linux | Perlu pengecekan | Sebagian distribusi memisahkan `tkinter`. Di Ubuntu/Debian: `sudo apt install python3-tk` |
| Server atau SSH tanpa layar grafis | Tidak didukung | Turtle membuka jendela grafis, jadi butuh lingkungan dengan tampilan layar |
| Editor online W3Schools | Sebagian | Berjalan di browser. Beberapa fitur turtle yang jarang dipakai hanya jalan di komputer sendiri |
| Nama file program | Perhatian | Jangan menamai file `turtle.py` karena akan mengganti modul turtle yang asli |

## Reference

- W3Schools. (2026). *Python turtle pen*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_turtle_pen.asp
- W3Schools. (2026). *Python turtle module*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/ref_module_turtle.asp
- Python Software Foundation. (2001). *turtle — Turtle graphics*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
