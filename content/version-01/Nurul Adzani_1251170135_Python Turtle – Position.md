---
date: 2026-12-27T14:00:00+07:00
title: "Python Turtle – Position"
group: "Python"
sorts: 165
terms: "Programing"
owner: Nurul Adzani
description: "Mengatur posisi dan arah kura-kura: goto(), setheading(), home(), dan position()."
---

## General

Setiap titik di jendela turtle punya posisi `(x, y)`. `x` adalah jarak ke kanan dari tengah (negatif = kiri), `y` adalah jarak ke atas dari tengah (negatif = bawah). Tengah jendela adalah `(0, 0)`, tempat kura-kura mulai.

- **`goto(x, y)`:** memindahkan kura-kura langsung ke posisi itu (menggambar garis bila pena turun). Arah hadap tidak berubah.
- **Mulai di tempat lain:** `penup()`, `goto()`, lalu `pendown()`.
- **`setheading(derajat)`:** membuat kura-kura menghadap arah yang pasti (0 = kanan, 90 = atas).
- **`home()`:** kembali ke `(0, 0)` dan menghadap kanan.
- **`position()`:** menampilkan posisi kura-kura saat ini.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Modul | `turtle` (pustaka standar Python) |
| Keyword/fungsi utama | `goto()`, `setheading()`, `home()`, `position()`, `heading()` |

## Example

### code snipet 1

**Pergi ke suatu posisi dengan `goto()`**

```python
import turtle

t = turtle.Turtle()
t.goto(-100, -50)
print(t.position())

turtle.done()
```

Output:

```
(-100.00,-50.00)
```

Hasil (jendela turtle): garis miring dari tengah ke kiri bawah.

`x` negatif berarti ke kiri, `y` negatif berarti ke bawah.

### code snipet 2

**Mulai menggambar dari tempat lain**

```python
import turtle

t = turtle.Turtle()
t.penup()
t.goto(-120, 80)
t.pendown()
t.forward(150)

turtle.done()
```

Hasil (jendela turtle): garis mendatar sepanjang 150 yang dimulai dari kiri atas (bukan dari tengah).

Pena diangkat dulu supaya tidak ada garis dari tengah ke titik awal.

### code snipet 3

**Menghadap arah tertentu dengan `setheading()`**

```python
import turtle

t = turtle.Turtle()
t.setheading(270)
t.forward(80)
print(t.heading())

turtle.done()
```

Output:

```
270.0
```

Hasil (jendela turtle): garis lurus ke bawah sepanjang 80.

270 derajat artinya menghadap bawah, langsung tanpa perlu belok bertahap.

### code snipet 4

**Kembali ke awal dengan `home()`**

```python
import turtle

t = turtle.Turtle()
t.forward(80)
t.left(90)
t.forward(80)
t.home()
print(t.position())
print(t.heading())

turtle.done()
```

Output:

```
(0.00,0.00)
0.0
```

Hasil (jendela turtle): dua garis (ke kanan lalu ke atas), lalu garis miring pulang ke tengah.

Setelah `home()`, kura-kura di `(0, 0)` dan menghadap kanan lagi.

### code snipet 5

**Mengetahui posisi dengan `position()`**

```python
import turtle

t = turtle.Turtle()
t.forward(60)
t.left(90)
t.forward(90)
print(t.position())

turtle.done()
```

Output:

```
(60.00,90.00)
```

Hasil (jendela turtle): garis ke kanan sejauh 60, lalu ke atas sejauh 90.

Kura-kura bergerak 60 ke kanan dan 90 ke atas, jadi posisinya `(60, 90)`.

## Security and Privacy

- Modul turtle tidak mengakses jaringan maupun file, dan hanya menggambar di jendela grafis, sehingga risikonya rendah.
- Jangan menamai file program `turtle.py`. Python akan mengimpor file itu, bukan modul turtle yang asli (*shadowing*).
- Seperti program Python lain, jangan menjalankan kode turtle dari sumber yang tidak tepercaya, karena kode tersebut tetap bisa menjalankan perintah Python apa pun.
- Contoh tidak memproses data pribadi.

## Technical Summary

- Sistem koordinat: pusat jendela `(0, 0)`, sumbu `x` ke kanan, sumbu `y` ke atas.
- `goto()` memindahkan kura-kura langsung ke titik tujuan tanpa memutarnya.
- `setheading()` mengatur arah mutlak, sedangkan `left()` dan `right()` mengatur arah relatif.
- `home()` setara dengan kembali ke `(0, 0)` dan menghadap kanan.
- `position()` mengembalikan koordinat dengan dua angka di belakang koma.

## Spesifications

- Bahasa: Python 3, modul `turtle`.
- Titik awal: `(0, 0)`, arah awal: 0 derajat.
- Contoh 1, 3, 4, dan 5 memakai `print()` untuk menampilkan posisi atau arah sebagai teks.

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

- W3Schools. (2026). *Python turtle position*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_turtle_position.asp
- W3Schools. (2026). *Python turtle module*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/ref_module_turtle.asp
- Python Software Foundation. (2001). *turtle — Turtle graphics*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
