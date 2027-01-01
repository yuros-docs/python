---
date: 2026-12-28T12:25:00+07:00
title: turtle animation
group: python 
sorts: 67
terms: programing
owner: Nadiya Noviana Lestari
description: Mengatur kecepatan dan gerak animasi
---

## General

1. Lebih Dari Satu Turtle  
Dapat membuat sebanyak mungkin turtle sesuai yang diinginkan, setiap turtle punya posisi, arah dan warnanya sendiri.
2. Bergerak Sendiri  
Gunakan ontimer() untuk menjalankan sebuah fungsi setelah beberapa milidetik. Jika fungsi itu menetapkan timer baru untuk dirinya sendiri, ia akan terus berjalan.
Kemudian move() menggerakkan turtle sedikit, dan meminta untuk dijalankan lagi setelah beberapa milidetik. Hasilnhya akan terlihat seperti gerakan yang mulus.
3. gambar Semua Sekaligus  
Gunakan tracer(0) untuk mematikan animasi, dan update() untuk menampilkan gambar yang sudah selesai. 
4. Balapan Turtle  
contoh ini menggabungkan dua turtle, sebuah fungsi yang membuat mereka, dan langkah acak dari modul random.

## Attribute
Contoh code dalam materi turtle animation di W3Schools   

1. Lebih dari satu turtle: Dua turtle

``` python
import turtle  

red = turtle.Turtle()  
red.color("red")  

blue = turtle.Turtle  
blue.color("blue")  
blue.left(90)  

red.forward(100)  
blue.forward(100)  

turtle.done()  
```

- Setiap turtle disimpan di variablenya sendiri, merah dan biru

2. Bergerak sendiri: Turtle yang berjalan sendiri

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

def move():  
    t.forward(5)  
    t.left(5)  
    screen.ontimer(move, 50)  

move()  

turtle.done() 
```

- move() menggerakkan turtle sedikit, dan meminta untuk dijalankan lagi setelah 50 milidetik. Itu sekitar 20 kali per detik, yang terlihat seperti gerakan yang mulus. 

3. Gambar semua sekligus:  Gambar 36 garis sekaligus

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

screen.tracer(0)  

for i in range(36):  
    t.forward(120)  
    t.backward(120)  
    t.left(10)  

screen.update()  

turtle.done()  
```

4. Balapan turtle: Balapan dua kura-kura

``` python
import turtle  
import random  

def racer(color, y):  
    t = turtle.Turtle()  
    t.color(color)  
    t.shape("turtle")  
    t.penup()  
    t.goto(-150, y)  
    t.pendown()  
    return t  

red = racer("red", 30)  
blue = racer("blue", -30)  

for i in range(25):  
    red.forward(random.randint(1, 10))  
    blue.forward(random.randint(1, 10))  

turtle.done()  
```

- racer() membuat seekor kura-kura, memindahkannya ke garis start, dan mengembalikannya. Pada setiap putaran loop, kedua kura-kura bergerak maju sejumlah pixel secara acak, dari 1 sampai 10.

## Example

###  code snipet 1
- Lebih dari satu turtle: Tiga turtle

``` python
import turtle  

purple = turtle.Turtle()  
purple.color("purple")  

gray = turtle.Turtle()   
gray.color("gray")  
gray.left(90)  

gold = turtle.Turtle()  
gold.color("gold")  
gold.left(180)  

purple.forward(100)  
gray.forward(100)  
gold.forward(100)

turtle.done()  
```
  
###  code snipet 2
- Bergerak sendiri: Turtle yang berjalan sendiri

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

def move():  
    t.forward(6)  
    t.left(6)    
    screen.ontimer(move, 30)  

move()  

turtle.done()  
```

###  code snipet 3
-Gambar semua sekligus:  Gambar 20 garis sekaligus

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

screen.tracer(0)  

for i in range(20):    
    t.forward(120)  
    t.backward(120)  
    t.left(18)  

screen.update()  

turtle.done() 
```

###  code snipet 4
- Balapan turtle: Balapan tiga kura-kura

``` python
import turtle  
import random  

def racer(color, y):  
    t = turtle.Turtle()  
    t.color(color)  
    t.shape("turtle")  
    t.penup()  
    t.goto(-150, y)  
    t.pendown()  
    return t  

gray = racer("gray", 40)  
purple = racer("purple", 0)  
green = racer("green", -40)

for i in range(25):  
    gray.forward(random.randint(1, 10))  
    purple.forward(random.randint(1, 10))  
    green.forward(random.randint(1, 10))

turtle.done() 
```

###  code snipet 5
- Balapan turtle: Balapan dua kelinci

``` python
import turtle  
import random  

def racer(color, y):  
    t = turtle.Turtle()  
    t.color(color)  
    t.shape("rabbit")  
    t.penup()  
    t.goto(-150, y)  
    t.pendown()  
    return t  

orange = racer("orange", 40)  
purple = racer("purple", -40)  

for i in range(25):  
    orange.forward(random.randint(1, 10))  
    purple.forward(random.randint(1, 10))  

turtle.done() 
```

## Security and Privacy

turtle animasi tidak membutuhkan jaringan dan tidak mengumpulkan data pribadi. Jeda waktu yang terlalu kecil atau gambar yang terlalu banyak dapat memperlambat program.  

## Technical Summary

Modul turtle menggunakan tkinter. Animasi dibuat dengan memperbarui posisi turtle secara berkala menggunakan ontimer(), dan akan dibuat menjadi lebih halus dengan tracer(0) dan update(). 

## Spesifications

| **Nama Item** | **Keterangan** |  
|---|---|  
| Menjalankan sebuah fungsi | ontimer() |  
| Menggerakkan sedikit | move() |  
| Mematikan animasi| tracer(0) |  
| Menampilkan gambar selesai | update() | 

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah | 

## Reference

1. Python Turtle Animation. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_turtle_animation.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
