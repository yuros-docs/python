---
date: 2026-12-27T14:00:00+07:00
title: "Python Turtle – Intro"
group: "Python"
sorts: 162
terms: "Programing"
owner: Nurul Adzani
description: "Pengenalan modul turtle di Python: menggambar dengan kode, forward(), turtle.done(), dan shape()."
---

## General

**Turtle** adalah modul Python untuk menggambar dengan kode. Kita memberi perintah ke seekor kura-kura di layar, dan saat bergerak, ia menggambar garis di belakangnya.

Kerangka dasar program: `import turtle`, buat kura-kura dengan `t = turtle.Turtle()` (ini juga membuka jendela gambar), beri perintah seperti `t.forward(100)`, lalu akhiri dengan `turtle.done()` agar jendela tetap terbuka.

Kura-kura mulai di tengah jendela, menghadap ke kanan. Python membedakan huruf besar dan kecil: modul `turtle` huruf kecil, tetapi `Turtle()` diawali huruf T besar. Bentuk kura-kura bisa diubah dengan `shape()`: `"arrow"`, `"circle"`, `"square"`, `"triangle"`, `"turtle"`, atau `"classic"` (default).

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Modul | `turtle` (pustaka standar Python) |
| Keyword/fungsi utama | `import turtle`, `Turtle()`, `forward()`, `shape()`, `turtle.done()` |
| Menjalankan | simpan sebagai file `.py`, lalu `python namafile.py` |

## Example

### code snipet 1

**Menggambar garis pertama**

```python
import turtle

t = turtle.Turtle()
t.forward(150)

turtle.done()
```

Hasil (jendela turtle): garis lurus sepanjang 150 dari tengah jendela ke kanan.

### code snipet 2

**Posisi dan arah awal kura-kura**

```python
import turtle

t = turtle.Turtle()
print(t.position())
print(t.heading())

turtle.done()
```

Output:

```
(0.00,0.00)
0.0
```

Kura-kura mulai di titik tengah (0, 0) dan menghadap ke kanan (arah 0 derajat).

### code snipet 3

**Nama variabel bebas**

```python
import turtle

kura = turtle.Turtle()
kura.forward(200)

turtle.done()
```

Hasil (jendela turtle): garis lurus sepanjang 200 ke kanan.

Nama variabel bebas (di sini `kura`), tetapi `Turtle()` tetap memakai T besar.

### code snipet 4

**Mengubah bentuk menjadi kura-kura**

```python
import turtle

t = turtle.Turtle()
t.shape("turtle")
t.forward(100)

turtle.done()
```

Hasil (jendela turtle): garis sepanjang 100, dengan ujungnya berbentuk kura-kura (bukan panah).

### code snipet 5

**Bentuk lain**

```python
import turtle

t = turtle.Turtle()
t.shape("triangle")
t.forward(120)

turtle.done()
```

Hasil (jendela turtle): garis sepanjang 120, dengan ujungnya berbentuk segitiga.

Bentuk lain yang bisa dicoba: `"circle"` dan `"square"`.

## Security and Privacy

- Modul turtle tidak mengakses jaringan maupun file, dan hanya menggambar di jendela grafis, sehingga risikonya rendah.
- Jangan menamai file program `turtle.py`. Python akan mengimpor file itu, bukan modul turtle yang asli (*shadowing*).
- Seperti program Python lain, jangan menjalankan kode turtle dari sumber yang tidak tepercaya, karena kode tersebut tetap bisa menjalankan perintah Python apa pun.
- Contoh tidak memproses data pribadi.

## Technical Summary

- `turtle.Turtle()` membuat objek kura-kura sekaligus membuka jendela gambar. Modul ini memakai `tkinter` untuk grafiknya.
- `forward(n)` menggerakkan kura-kura `n` piksel searah hadapnya. Saat bergerak dengan pena turun, garis tergambar.
- `turtle.done()` menjaga jendela tetap terbuka sampai ditutup pengguna.
- `position()` mengembalikan posisi `(x, y)` dan `heading()` mengembalikan arah dalam derajat (0 = kanan).

## Spesifications

- Bahasa: Python 3, modul `turtle` (membutuhkan `tkinter`).
- Titik awal: (0, 0) di tengah jendela, arah hadap 0 derajat (kanan).
- Contoh bergambar dijalankan sebagai file `.py` di komputer sendiri, hasilnya berupa jendela turtle.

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

- W3Schools. (2026). *Python turtle graphics*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_turtle.asp
- W3Schools. (2026). *Python turtle module*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/ref_module_turtle.asp
- Python Software Foundation. (2001). *turtle — Turtle graphics*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
