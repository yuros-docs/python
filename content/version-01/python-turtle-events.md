---
date: 2026-12-28T11:01:00+07:00
title: turtle events
group: python turtle
sorts: 9
terms: programing
owner: Nadiya Noviana Lestari
description: untuk merespons tombol
---

## General

1. Kendalikan Turtle  
Sebuah event adalah sesuatu yang dilakukan pengguna, seperti menekan tombol atau mengklik mouse.
Turtle bisa menjalankan sebuah fungsi ketika sebuah event terjadi. Ini memungkinkan pengguna mengontrol turtle saat program sedang berjalan.
2. Tekan Sebuah Kunci  
Gunakan onkey() untuk menjalankan fungsi saat sebuah tombol ditekan. screen = turtle.Screen() digunakan untuk mendapatkan jendela tempat turtle menggambar.
screen.onkey(move, "space") digunakan untuk menjalankan move() setiap kali tombol spasi ditekan.
screen.listen() digunakan untuk membuat jendela mendengar penekanan tombol.
- Catatan: Tulis move tanpa menggunakan tanda kurung, kalau pakai tanda kurung, fungsinya langsung dijalankan sekali, bukan sat tombol ditekan.
- Jika tidak terjadi apapun saat menekan tombol, coba untuk klik gambar terlebih dahulu, supaya bisa menerima tekanan. 
3. Tombol Panah  
Hubungkan setiap tombol panah ke fungsinya masing-masing, untuk menggerakkan turtle. Tombol panah disebut "Up", "Down", "Left", dan "Right".
Tombol huruf ditulis sebagai hurufnya seperti "a".
4. Klik Mouse  
Gunakan onclick() untuk menjalankan fungsi saat pengguna mengklik di jendela. Fungsi ini mendapatkan posisi x dan y dari klik tersebut.
Menggunakan t.goto untuk mengambil x dan y, jadi bisa digunakan langsung sebagai fungsi klik. Sekali lagi, tidak ada tanda kurung setelahnya.
5. Fungsi Klik Kamu Sendiri  
Buat fungsi dengan parameter x dan y, untuk menentukan apa yang terjadi ketika pengguna mengklik.

## Attribute
Contoh code dalam materi turtle events di W3Schools  

1. Tekan sebuah kunci: Bergerak maju saat tombol spasi ditekan

``` python
   import turtle

   t = turtle.Turtle()  
   screen = turtle.Screen()  

   def move():  
     t.forward(20)  

   screen.onkey(move, "space")  
   screen.listen()  

   turtle.done()
```

2. Tombol panah: Arahkan turtle dengan tombol panah

``` python
import turtle   

t = turtle.Turtle()  
screen = turtle.Screen()  

def forward():  
    t.forward(20)  

def left():  
    t.left(30)  

def right():  
    t.right(30)  

screen.onkey(forward, "Up")  
screen.onkey(left, "Left")  
screen.onkey(right, "Right")  
screen.listen()  

turtle.done()  
```

3. Klik mouse: Pindahkan turtle ke tempat pengguna mengklik

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

screen.onclick(t.goto)  

turtle.done()  
```

4. Fungsi klik kamu nsendiri: Menggambar titik di tempat pengguna mengklik

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

def draw_dot(x, y):  
    t.penup()  
    t.goto(x, y)  
    t.dot(20, "red")  

screen.onclick(draw_dot)  

turtle.done()  
```
   
## Example

###  code snipet 1
- Tekan sebuah kunci: Bergerak mundur saat tombol hapus spasi belakang ditekan

``` python
   import turtle

   t = turtle.Turtle()  
   screen = turtle.Screen()  

   def move():  
     t.forward(20)  

   screen.onkey(move, "backspace")  
   screen.listen()  

   turtle.done()  
```

###  code snipet 2
- Tombol panah: Arahkan turtle dengan tombol panah

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  
t.left(90)  

def forward():
    t.forward(20)  

def down():  
    t.dawn(20)  
    
screen.onkey(forward, "Up")  
screen.onkey(down, "down")  
screen.listen()  

turtle.done()  
```

###  code snipet 3 
- Fungsi klik kamu nsendiri: Menggambar lingkaran di tempat pengguna mengklik

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  
t.pencolor("green")  

def draw_circle(x, y):  
    t.penup()  
    t.goto(x, y)   
    t.pendown  
    t.circle(50)  

screen.onclick(draw_circle)  

turtle.done()  
```

###  code snipet 4
- Fungsi klik kamu nsendiri: Menggambar kotak di tempat pengguna mengklik

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  
t.pencolor("purple")  

def draw_square(x, y):  
    t.penup()  
    t.goto(x, y)   
    t.pendown  
    for i in range(4):  
      t.forward(50)  
      t.left(90)  

screen.onclick(draw_square)  

turtle.done()  
```

###  code snipet 5
-Fungsi klik kamu nsendiri: Menggambar segituga di tempat pengguna mengklik

``` python
import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  
t.pencolor("gray")  

def draw_triangle(x, y):  
    t.penup()  
    t.goto(x, y)   
    t.pendown  
    for i in range(3):  
      t.forward(50)  
      t.left(120)  

screen.onclick(draw_triangle)  

turtle.done()  
```

## Security and Privacy

TUrtle events tidak membutuhkan akses jaringan dan programnya hanya akan menerima tombol saat jendelanya aktif.  

## Technical Summary

Turtle menggunakan tkinter. Nanti program akan menghubungkan sebuah fungsi dengan event, lalu fungsi tersebut dijalankan saat event terjadi.  

## Spesifications

| **Nama Item** | **Keterangan** |  
|---|---|  
| Tombol kunci | onkey() |  
| Tombol panah | "up", "down", "left", "right" |  
| Klik mouse | onclick() |
| Menerima keyboard | listen() | 

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah | 

## Reference

1. Python Turtle Events. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_turtle_events.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html
