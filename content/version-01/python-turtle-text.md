---
date: 2026-12-28T10:23:00+07:00
title: turtle text
group: python turtle
sorts: 8
terms: programing
owner: Nadiya Noviana Lestari
description: untuk menulis teks pada modul turtle
---

## General

1. Tulisan Teks  
Gunakan write() untuk menulis teks di tempat turtle berada. Teks dimulai di turtle, dan secara default ditulis dengan font kecil.
2. Font dan Ukuran  
Gunakan font untuk memilih nama font, ukuran dan gayanya. Font adalah sebuah tuple dengan tiga nilai: nama font, ukuran, dan gaya. Gayanya bisa "normal", "bold", atau "italic". 
3. Ratakan Teks  
Gunakan align untuk memilih di mana teks akan ditempatkan, dibandingkan dengan turtle. Bisa "left" (default), "center", atau "right". Gunakan hideturtle() untuk menyembunyikan turtle, sehingga tidak menutupi teks. 
4. Beri Label Pada Gambar  
Gerakkan turtle dengan penup() dan goto(), lalu tulis teks di atas gambar. Cara kerjanya teks akan mengambil warna pena, jadi kodenya mengubah warnanya menjadi hitam sebelum menulis.
5. Ubah teks  
Gunakan clear() untuk menghapus semua yang sudah digambar dan ditulis oleh turtle. Setelah itu, kamu bisa menulis teks baru. Jadi clear() tidak memindahkan turtle. Gunakan ini saat teks perlu diubah seperti skor dalam permainan.

## Attribute  
Contoh code dalam materi turtle text di W3Schools  

1. Tulisan teks: Menulis beberapa teks

``` python
   import turtle

   t = turtle.Turtle()  
   t.write("Hello!")  

   turtle.done()
```

2. Font dan ukuran: Menulis teks dengan font yang lebih besar

``` python
   import turtle

   t = turtle.Turtle()  
   t.write("Hello!",  
           font=("Arial", 24, "normal"))  

   turtle.done()  
```

3. Ratakan teks: Memusatkan teks di atas turtle

``` python
   import turtle  

   t = turtle.Turtle()  
   t.hideturtle  
   t.write("Hello!", align="center",  
           font=("Arial", 24, "bold"))  

   turtle.done()  
```

4. Beri label pada gambar: Menulis sebuah kata di dalam lingkaran

``` python
   import turtle

   t = turtle.Turtle()  
   t.color("orange")  
   t.begin_fill()  
   t.circle(50)  
   t.end_fill()  

   t.penup()  
   t.goto(0, 40)  
   t.color("black")  
   t.write("sun", align="center",  
           font=("Arial", 16, "bold"))  
   t.hideturtle()

   turtle.done()  
```

5. Ubah teks: Teks "Ready" dengan "Go!"

``` python
   import turtle

   t = turtle.Turtle()  
   t.hideturtle()  
   t.write("Ready", align="center",  
           font=("Arial, 24, "bold"))  
   t.clear()  
   t.write("Go!", align="center",  
           font=("Arial", 24, "bold"))  

   turtle.done()
```

## Example

###  code snipet 1
- Tulisan teks: Menulis beberapa teks

``` python
   import turtle

   t = turtle.Turtle()  
   t.write("Password Berhasil")  

   turtle.done()  
```

###  code snipet 2
- Font dan ukuran: Menulis teks dengan font yang lebih kecil

``` python
   import turtle

   t = turtle.Turtle()  
   t.write("Password Berhasil",  
           font=("Arial", 5, "bold"))  

   turtle.done()  
```
  
###  code snipet 3
- Ratakan teks: Memusatkan teks di kiri turtle

``` python
   import turtle  

   t = turtle.Turtle()  
   t.hideturtle  
   t.write("Password Berhasil", align="left",  
           font=("Arial", 5, "bold"))  

   turtle.done()
```

###  code snipet 4
- Beri label pada gambar: Menulis sebuah kata di dalam kotak

``` python
   import turtle

   t = turtle.Turtle()  
   t.color("orange")  
   t.begin_fill()
   for i in range(4):   
     t.forward(50)
     t.left(90)    
   t.end_fill()  

   t.penup()  
   t.goto(0, 40)  
   t.color("black")  
   t.write("Password Berhasil", align="left",  
           font=("Arial", 5, "bold"))  
   t.hideturtle()

   turtle.done()
```

###  code snipet 5 
- Ubah teks: Teks "Password Berhasil" dengan "Berhasil"

``` python
   import turtle

   t = turtle.Turtle()  
   t.hideturtle()  
   t.write("Password Berhasil", align="left",  
           font=("Arial, 5, "bold"))  
   t.clear()  
   t.write("Berhasil", align="left",  
           font=("Arial", 5, "bold"))  

   turtle.done()
```

## Security and Privacy

menambahkan teks pada turtle tidak membutuhkan akses jaringan. Teks yang ditulis akan terlihat di layar, sehingga hindari menampilkan data pribadi atau kata sandi. 

## Technical Summary

Modul turtle masuk ke dalam bagian dari pustaka standar python dan menggunakan tkinter. Metode write() menampilkan teks pada kanvas dengan pengaturan perataan dan font.

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Menulis teks | write() |  
| Perataan | "center", "left", "right" |  
| Font dan ukuran | Nama, ukuran, gaya |
| Ubah teks | clear() |  

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah | 

## Reference

1. Python Turtle Text. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_turtle_text.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html  
