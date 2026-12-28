---  
date: 2026-12-28   
title: turtle fill   
group: python turtle
sorts: 7  
terms: programing
owner: Nadiya Noviana Lestari  
description: untuk pengaturan warna pada modul turtle  
---  

## General  

1. Isi bentuk  
Untuk mengisi sebuah bentuk dengan warna, perlu menggunakan begin_fill() sebelum mulai menggambar bentuknya untuk memanggil, dan end_fill() setelahnya. Jika tidak ada keterangan warna sebelum begin_fill() hasilnya akan berwarna hitam.
2. Warna Isi  
Gunakan fillcolor() untuk mennetukan warna isi. Untuk penggilan fillcolor() hasil akhirya pada garis luar akan tetap berwarna hitam, karena warna pena belum dimasukkan dan bagian dalam akan berubah sesuai awrna yang dipilih.
3. Warna Pena dan Warna Isi  
Gunakan color() untuk mengatur warna pena dan isi secara bersamaan. Nantinya warna pertama akan menjadi warna pena, dan warna kedua untuk warna isi. Jika hanya ingin memberi satu warna, hasilnya akan digunakan untuk pena dan isi.
4. Gambar Titik  
Gunakan dot() untuk menggambar lingkaran penuh di tempat turtle berada. Angka pertama akan digunakan untuk ukuran titik, dan yang kedua digunakan untuk warna. Ini akan berbeda dengan circle(), karena titik digambar di sekitar turtle, dan tidak memerlukan begin_fill() dan end_fill().

## Attribute  
Contoh code dalam materi turtle fill di W3Schools  

1. Isi bentuk: Menggambar kotak yang diisi

   import turtle

   t = turtle.Turtle()  
   t.begin_fill()  
   for i in range(4):  
     t.forward(100)  
     t.left(90)  
   t.end_fill()  

   turtle.done  

2. Warna isi: Isi kotak dengan kuning

   import turtle   
   t = turtle.Turtle()  
   t.begin_fill()  
   for i in range(4):  
     t.forward(100)  
     t.left(90)  

   turtle.done()  

3. Warna pena dan warna isi: Menggambar segitiga dengan garis tepi merah dan isi kuning

   import turtle  

   t = turtle.Turtle()  
   t.color("red", "yellow")  
   t.begin_fill()  
   for i in range(3):  
     t.forward(100)  
     t.left(120)  
   t.end_fill()  

   turtle.done()  

4. Warna pena dan warna isi: Menggambar lingkaran oranye

   import turtle

   t = turtle.Turtle()  
   t.color("orange")  
   t.begin_fill()  
   t.circle(50)  
   t.end_fill()

   turtle.done()

5. Gambar titik: Menggambar titik merah

   import turtle  

   t = turtle.Turtle()    
   t.dot(50, "red")  

   turtlr.done()

## Example
