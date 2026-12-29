---
date: 2026-12-27T14:00:00+07:00
title: "Python Turtle – Move and Turn"
group: "Python"
sorts: 163
terms: "Programing"
owner: Nurul Adzani
description: "Menggerakkan dan membelokkan kura-kura: forward(), backward(), left(), right(), dan speed()."
---

## General

- **Bergerak:** `forward(n)` maju `n` piksel, `backward(n)` mundur. Saat mundur, kura-kura tidak berbalik.
- **Belok:** `left(derajat)` dan `right(derajat)` membelokkan kura-kura tanpa memindahkannya. Satu putaran penuh adalah 360 derajat. Jika mulai menghadap kanan: `left(90)` menghadap atas, `left(180)` kiri, `left(270)` bawah, `left(360)` kanan lagi.
- **Persegi:** maju dan belok kiri 90 derajat, diulang empat kali.
- **Kecepatan:** `speed()` bernilai 0 sampai 10. Nilai 1 paling lambat, 10 cepat, dan 0 paling cepat (gambar langsung muncul sekaligus).

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Modul | `turtle` (pustaka standar Python) |
| Keyword/fungsi utama | `forward()`, `backward()`, `left()`, `right()`, `speed()` |

## Example

### code snipet 1

**Maju dan mundur**

```python
import turtle

t = turtle.Turtle()
t.forward(50)
t.backward(200)
print(t.position())

turtle.done()
```

Output:

```
(-150.00,0.00)
```

Hasil (jendela turtle): garis lurus mendatar: ke kanan sejauh 50, lalu mundur melewati titik awal ke kiri.

Setelah mundur, kura-kura tetap menghadap kanan.

### code snipet 2

**Belok kiri dan kanan**

```python
import turtle

t = turtle.Turtle()
t.forward(80)
t.left(90)
t.forward(80)
t.right(90)
t.forward(80)
print(t.heading())

turtle.done()
```

Output:

```
0.0
```

Hasil (jendela turtle): garis seperti anak tangga (ke kanan, naik, lalu ke kanan lagi).

Belok kiri 90 lalu belok kanan 90 membuat kura-kura menghadap kanan lagi, jadi `heading()` bernilai 0.0.

### code snipet 3

**Belok dengan derajat berbeda**

```python
import turtle

t = turtle.Turtle()
t.left(180)
t.forward(100)
print(t.heading())

turtle.done()
```

Output:

```
180.0
```

Hasil (jendela turtle): garis lurus mendatar ke kiri sepanjang 100.

Belok 180 derajat (setengah putaran) membuat kura-kura menghadap kiri.

### code snipet 4

**Menggambar persegi**

```python
import turtle

t = turtle.Turtle()
t.forward(80)
t.left(90)
t.forward(80)
t.left(90)
t.forward(80)
t.left(90)
t.forward(80)
t.left(90)

turtle.done()
```

Hasil (jendela turtle): persegi dengan sisi 80, dimulai dari tengah jendela. Kura-kura kembali ke titik awal.

### code snipet 5

**Mengatur kecepatan**

```python
import turtle

t = turtle.Turtle()
t.speed(0)
t.forward(150)
t.left(120)
t.forward(150)
print(t.speed())

turtle.done()
```

Output:

```
0
```

Hasil (jendela turtle): dua garis yang membentuk sudut, langsung muncul sekaligus.

`speed(0)` paling cepat. Ganti dengan `speed(1)` untuk melihat kura-kura berjalan pelan.

## Security and Privacy

- Modul turtle tidak mengakses jaringan maupun file, dan hanya menggambar di jendela grafis, sehingga risikonya rendah.
- Jangan menamai file program `turtle.py`. Python akan mengimpor file itu, bukan modul turtle yang asli (*shadowing*).
- Seperti program Python lain, jangan menjalankan kode turtle dari sumber yang tidak tepercaya, karena kode tersebut tetap bisa menjalankan perintah Python apa pun.
- Contoh tidak memproses data pribadi.

## Technical Summary

- Sudut diukur dalam derajat. Arah 0 derajat menghadap kanan, dan belok kiri menambah sudut (berlawanan arah jarum jam).
- `left()` dan `right()` hanya mengubah arah hadap, tidak mengubah posisi.
- `backward()` menggerakkan kura-kura ke belakang tanpa mengubah arah hadap.
- `speed()` tanpa argumen mengembalikan kecepatan saat ini.

## Spesifications

- Bahasa: Python 3, modul `turtle`.
- Contoh 1, 2, 3, dan 5 memakai `print()` supaya posisi, arah, dan kecepatan terlihat sebagai teks.
- Sisi persegi pada contoh 4: 80 piksel, sudut belok: 90 derajat.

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

- W3Schools. (2026). *Python turtle move and turn*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_turtle_move.asp
- W3Schools. (2026). *Python turtle module*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/ref_module_turtle.asp
- Python Software Foundation. (2001). *turtle — Turtle graphics*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
