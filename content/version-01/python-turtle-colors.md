---  
date: 2026-12-28T09:00:00+07:00
title: turtle colors  
group: python turtle
sorts: 5   
terms: programing
owner: Nadiya Noviana Lestari  
description: untuk pengaturan warna pada modul turtle  
---  

## General

1. Warna Pena  
Warna pena digunakan untuk mengatur warna pada garis dengan menggunakan pencolor()
2. Ganti Warna saat Menggambar  
Untuk mengganti warna pena bisa dilakukan sesering yang diinginkan. Warna-warna baru yang dipilih akan dipakai untuk garis-garis yang digambar setelah diganti.
3. Nama Warna  
Turtle mengetahui banyak warna contohnya "red", "green", "blue", "yellow", "orange", "purple", "pink", "brown", "gray", "black", dan "white".
Selain itu, ada banyak nama di dalam daftar warna HTML yang dapat bekerja juga, seperti "lightblue" dan "gold".  
4. Warna Hex  
Bisa juga menggunakan code warna hex, sama seperti di HTML dan CSS.
Warna hex dimulai dengan tanda "#", Bisa juga menggunakan pemilihan warna yang telah tersedia pada W3Schools untuk menentukan kode hex dari warna apapun.
5. Warna Latar Belakang  
Gunakan turtle.bgcolor() untuk mengatur warna latar jendela. Menggunakan turtle.bgcolor() bukan t.bgcolor(), karena warna latar belakang milik jendela, bukan turtle.  

## Attribute  
Contoh code dalam materi turtle colors di W3Schools  

1. Warna pena: Membuat gambar garis merah

``` python
   import turtle

   t = turtle.Turtle()  
   t.pencolor("red")  
   t.forward(100)

   turtle.done()
```

- Dengan kode ini garis besar pada turtle juga mendapatkan warna pena.  

2. Ganti warna saat menggambar: Menggambar garis dalam tiga warna

``` python
  import turtle  

  t = turtle.Turtle()  
  t.pencolor("red")  
  t.forward(100)  
  t.left(90)  
  t.pencolor("blue")  
  t.forward(100)  
  t.left(100)  
  t.pencolor("green")  
  t.forward(100)  

  turtle.done()  
```

3. Warna hex: Menggambar garis berwarna hijau di W3Schools

``` python
  import turtle  

  t = turtle.Turtle()  
  t.pencolor("#04AA6D")  
  t.forward(100)  

  turtle.done()  
```

4. Warna latar belakang: Membuat latar berwarna biru terang

``` python
  import turtle  

  turtle.bgcolor("lightblue")  

  t = turtle.Turtle()  
  t.forward(100)  

  turtle.done()  
```

## Example

### code snipet 1  
- Warna pena: Membuat gambar garis biru  

``` python
  import turtle

  t = turtle.Turtle()  
  t.pencolor("blue")
  t.forward(50)

  turtle.done()
```

### code snipet 2  
- Ganti warna saat menggambar: Menggambar garis dalam 4 warna

``` python
  import turtle  

  t = turtle.Turtle()  
  t.pencolor("black")  
  t.forward(50)  
  t.left(90)  
  t.pencolor("yellow")  
  t.forward(50)  
  t.left(90)  
  t.pencolor("gray")  
  t.forward(50)  
  t.left(90)  
  t.pencolor("pink")  
  t.forward(50)

  turtle.done()
```

### code snipet 3  
- Warna hex: Menggambar garis berwarna biru 

``` python
  import turtle  

  t = turtle.Turtle()  
  t.pencolor("#0f04aa")  
  t.forward(50)  

  turtle.done()
```

### code snipet 4
- Warna latar belakang: Membuat latar belakang berwarna emas

``` python
  import turtle
  
  turtle.bgcolor("gold")  

  t = turtle.Turtle()  
  t.forward(50)

  turtle.done()
```

### code snipet 5
- Warna latar belakang: Membuat latar belakang berwarna abu-abu

``` python
  import turtle
  
  turtle.bgcolor("gray")

  t = turtle.Turtle()
  t.forward(50)

  turtle.done()  
```

## Security and Privacy   

Metode warna pada turtle tidak membutuhkan akses jaringan dan tidak mengumpulkan data pribadi, sehingga tidak ada keamanan dan privasi khusus.  

## Technical Summary   

Modul turtle masuk ke dalam bagian dari pustaka standar python dan menggunakan tkinter untuk menggambar grafis. Warnanya dapat diterapkan pada pena, kode hex, dan latar belakang.  

## Spesifications  

| **Nama Item** | **Keterangan** | 
|---|---|   
| Warna pena | pencolor() |  
| Warna latar belakang | turtle.bgcolor() |  
| Format warna | nama ("red") atau kode hex ("#04AA6D") |  

## Compability  

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |   

## Reference  

1. Python Turtle Colors. (t.t.). W3Schools. Diambil 27 Desember 2026, dari https://www.w3schools.com/python/python_turtle_colors.asp
2. turtle—Turtle graphics. (t.t.). Python documentation. Diambil 27 Desember 2026, dari https://docs.python.org/3/library/turtle.html  
