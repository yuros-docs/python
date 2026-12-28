---
date: 2026-12-28 11:01:00 +0700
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
Contoh code dalam materi turtle colors di W3Schools  

1. Tekan sebuah kunci: Bergerak maju saat tombol spasi ditekan

   import turtle

   t = turtle.Turtle()  
   screen = turtle.Screen()  

   def move():  
     t.forward(20)  

   screen.onkey(move, "space")  
   screen.listen()  

   turtle.done()

2. Tombol panah: Arahkan turtle dengan tombol panah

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

3. Klik mouse: Pindahkan turtle ke tempat pengguna mengklik

import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

screen.onclick(t.goto)  

turtle.done()  

4. Fungsi klik kamu nsendiri: Menggambar titik di tempat pengguna mengklik

import turtle  

t = turtle.Turtle()  
screen = turtle.Screen()  

def draw_dot(x, y):  
    t.penup()  
    t.goto(x, y)  
    t.dot(20, "red")  

screen.onclick(draw_dot)  

turtle.done()  
   
## Example

Conain of example of code

###  code snipet 1
- Tekan sebuah kunci: Bergerak mundur saat tombol hapus spasi belakang ditekan

   import turtle

   t = turtle.Turtle()  
   screen = turtle.Screen()  

   def move():  
     t.forward(20)  

   screen.onkey(move, "backspace")  
   screen.listen()  

   turtle.done()

###  code snipet 2
- Tombol panah: Arahkan turtle dengan tombol panah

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

###  code snipet 3 
- Fungsi klik kamu nsendiri: Menggambar lingkaran di tempat pengguna mengklik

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

###  code snipet 4

###  code snipet 5

## Security and Privacy

Contain of information about security and privacy

## Technical Summary
Contain of information about tecnical things


## Spesifications

Contain of information about technology spesification

## Compability

Contain of compability of subject to another technology, using table for this kind of informtion.

## Reference

list of reference for documentation compilation, Use APA Style of citation
- ref 1
- ref 2
