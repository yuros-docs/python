---  
date: 2026-12-28T09:50:00+07:00 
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

``` python
   import turtle

   t = turtle.Turtle()  
   t.begin_fill()  
   for i in range(4):  
     t.forward(100)  
     t.left(90)  
   t.end_fill()  

   turtle.done  
```

2. Warna isi: Isi kotak dengan kuning

``` python
   import turtle
      
   t = turtle.Turtle()  
   t.fillcolor("yellow")  
   t.begin_fill()  
   for i in range(4):  
     t.forward(100)  
     t.left(90)  

   turtle.done()  
```

4. Warna pena dan warna isi: Menggambar segitiga dengan garis tepi merah dan isi kuning

``` python
   import turtle  

   t = turtle.Turtle()  
   t.color("red", "yellow")  
   t.begin_fill()  
   for i in range(3):  
     t.forward(100)  
     t.left(120)  
   t.end_fill()  

   turtle.done()  
```

5. Warna pena dan warna isi: Menggambar lingkaran oranye

``` python
   import turtle

   t = turtle.Turtle()  
   t.color("orange")  
   t.begin_fill()  
   t.circle(50)  
   t.end_fill()

   turtle.done()
```

6. Gambar titik: Menggambar titik merah

``` python
   import turtle  

   t = turtle.Turtle()    
   t.dot(50, "red")  

   turtlr.done()
```

## Example

### code snipet 1
- Isi bentuk: Menggambar segitiga yang diisi  

``` python
  import turtle  

  t = turtle.Turtle()  
  t.begin_fill()  
  for i in range(3):  
     t.forward(50)  
     t.left(120)  
  t.end_fill()  

  turtle.done()
```

### code snipet 2
- Warna isi: Isi kotak dengan Hijau

``` python
  import turtle  

  t = turtle.Turtle()  
  t.fillcolor("green")  
  t.begin_fill()  
  for i in range(3):  
     t.forward(50)  
     t.left(120)  
  t.end_fill()  

  turtle.done()
```

### code snipet 3
- Warna pena dan warna isi: Menggambar kotak dengan garis tepi hijau dan isi abu-abu

``` python
  import turtle  

  t = turtle.Turtle()  
  t.color("green", "gray")  
  t.begin_fill()  
  for i in range(4):  
     t.forward(50)  
     t.left(90)  
  t.end_fill()  

  turtle.done()
```

### code snipet 4
- Warna pena dan warna isi: Menggambar kotak ungu

``` python
  import turtle  

  t = turtle.Turtle()  
  t.color("purple")  
  t.begin_fill()  
  for i in range(4):  
     t.forward(50)  
     t.left(90)  
  t.end_fill()  

  turtle.done()
```

### code snipet 5  
- Gambar titik: Menggambar titik ungu

``` python
  import turtle

  t = turtle.Turtle()  
  t.dot(50, "purple")  

  turtlr.done()    
```

## Security and Privacy  

Menggambar bentuk dengan turtle tidak memerlukan akses jaringan, sehingga ada keamanan dan privasi khusus.

## Technical Summary  

Untuk mengisi bentuk dengan warna, pagil begin_fill() sebelum mulai menggambar dan end_fill() sesudahnya. warna isinya diatur oleh fillcolor() atau color(). Warna isian default adalah hitam.  

## Spesifications  

| **Nama Item** | **Keterangan** |
|---|---| 
| Memulai | t.begin_fill() | 
| Mengakhiri | t.end_fill() | 
| Warna isi | t.fillcolor("yellow") |
| Warna pena dan isi | t.color("red", "yellow") |  

## Compability  

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |   

## Reference  

1. Python Turtle Fill. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_turtle_fill.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html  
