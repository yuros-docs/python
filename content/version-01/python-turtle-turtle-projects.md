---
date: 2026-12-28 13:23:00 +0700
title: turtle projects
group: python
sorts: 68
terms: programming
owner: Nadiya Noviana Lestari 
description: proyek menggambar dengan menggabungkan materi di turtle  
---

## General

1. Satukan Semuanya  
Di bab ini, akan menggunakan apa yang telah dipelajari sebelumnya untuk menggambar bintang, dua spiral, dan sebuah pola.
2. Gambar Bintang  
Sebuah bintang dengan lima titik digambar dengan lima garis. Turtle akan berputar 144 drajat di setiap titik.
Kenapa 144 derajat? Saat turtle menggambar bintang, dia berputar penuh dua kalui, yaitu 2 x 360 = 720 derajat. Dengan 5 detik, setiap putaran adalah 750 / 5 = 144 derajat.  
3. Gambar Spiral  
Spiral berbentuk kotak itu seperti kotak, tapi setiap garis sedikit lebih panjang dari yang sebelumnya.
Variabel loop i menghitung 0, 1, 2, 3, dan seterusnya. Saat turtle bergerak i * 5 piksel leih panjang dari garis sebelumnya.
4. Sebuah Spiral Berwarna  
Ini adalah spiral dari halaman pertama tutorial ini. Ini menggunakan daftar warna, dan putaran 91 derajat alih-alih 90. Derajat ekstra ini memutar spiral sedikit lebih banyak untuk setiap garis.
5. Sebuah Pola Kotak  
Pola ini terbuat dari 36 kotak, dengan sedikit putaran di antara setiap kotak.
 
## Attribute
Contoh code dalam materi turtle projects di W3Schools 

1. Gambar bintang: Menggambar sebuah bintang

```python
import turtle  

t = turtle.Turtle()  
for i in range(5):  
    t.forward(150)  
    t.right(144)  

turtle.done()   
```

2. Gambar spiral: Menggambar sebuah spiral

```python
import turtle  

t = turtle.Turtle()  
for i in range(50):  
    t.forward(i * 5)  
    t.left(90)  

turtle.done() 
```

3. Sebuah spiral berwarna: Menggambar sebuah spiral berwarna

```python
import turtle

t = turtle.Turtle()  
t.pensize(2)  

colors = ["red", "orange", "blue", "green"] 

for i in range(100):  
 t.pencolor(colors[i % 4])  
 t.forward(i * 2)  
 t.left(91)  

turtle.done()  
```

- colors[i % 4] memilih satu warna dari daftar. Operator modulus % memberikan sisa setelah pebagian, jadi i % 4 menghitung 0, 1, 2, 3, 0, 1, 2, 3, dan seterusnya. Dengan cara itu, keempat warna terus berulang.  

4. Sebuah pola kotak: Menggambar pola kotak

```python
import turtle  

t = turtle.Turtle()  
t.speed(0)  

def square(size):  
    for i in range(4):  
        t.forward(size)  
        t.left(90)  

for i in range(36):  
    square(90)  
    t.left(10)  

turtle.done()  
```

- urtle berputar 10 derajat setelah setiap kotak. 36 putaran masing-masing 10 derajat itu sama dengan 360 derajat, satu putaran penuh. Karena Polanya punya banyak garis, jadi t.speed(0) bikin turtle menggambar dengan cepat.

## Example

###  code snipet 1
- Gambar bintang: Menggambar bintang dengan 7 sudut

```python
import turtle  

t = turtle.Turtle()  
for i in range(7):  
    t.forward(150)  
    t.right(3 * 360 / 7)  

turtle.done()  
```

###  code snipet 2
- Gambar spiral: Menggambar spiral segitiga

```python
import turtle  

t = turtle.Turtle()  
for i in range(50):  
    t.forward(i * 5)  
    t.left(120)  

turtle.done()  
```

###  code snipet 3
- Sebuah spiral berwarna: Menggambar sebuah spiral segitiga berwarna

```python
import turtle  

t = turtle.Turtle()  
t.pensize(2)  

colors = ["purple", "gold",
          "gray", "pink"]  

for i in range(100):  
    t.pencolor(colors[i % 4])  
    t.forward(i * 3)  
    t.left(121)  

turtle.done()  
```

###  code snipet 4
- Sebuah pola: Menggambar pola segitiga

```python
import turtle  

t = turtle.Turtle()  
t.speed(0)  

def triangle(size):  
    for i in range(3):  
        t.forward(size)  
        t.left(120)  

for i in range(36):  
    triangle(90)  
    t.left(10)  

turtle.done()  
```

###  code snipet 5
- Sebuah pola: Menggambar pola lingkaran

```python
import turtle  

t = turtle.Turtle()  
t.speed(0)  

for i in range(36):  
    t.circle(90)  
    t.left(10)  

turtle.done() 
```

## Security and Privacy

proyek turtle tidak membutuhkan akses jaringan dan pengumpulan data pribadi.  

## Technical Summary

Proyek dibuat dengan modul turtle menggunakan perulangan for, pengaturan sudut, dan warna.  

## Spesifications

| **Nama Item** | **Keterangan** |  
|---|---|  
| Gerak | forward(), left(), right() |  
| Warna | pencolor(), color() |  
| Kecepatan | speed() |  

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |   

## Reference

1. Python Turtle Projects. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_turtle_projects.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html 
