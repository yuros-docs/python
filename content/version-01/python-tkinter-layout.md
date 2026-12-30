---
date: 2026-12-28T23:54:00+07:00
title: tkinter layout
group: python
sorts: 5
terms: programing
owner: Nadiya Noviana Lestari
description: Mengatur posisi widget
---

## General

1. Tempatkan Widget  
Layout merupakan sebuah cara widget ditempatkan di jendela. Tkinter memiliki dua cara umum untuk melakukannya.
  a. pack() untuk menempatkan widget setelah yang lainnya.  
  b. grid() untuk menempatkan widget ke dalam barisan dan kolom.   
2. pack()  
Secara default, pack() akan menaruh setiap widget di bawah yang sebelumnya, di tengah.
3. Sisi Demi Sisi  
Gunakan side="left" untuk menempatkan widget secara bersebelahan dari kiri.
4. Jaral Antar Widget  
Gunakan padx dan pady di dalam pack() agar jarak di sekitar widget bertambah.
5. Isi lebar  
Gunakan fill="x" untuk membuat widget menjadi memanjang ke seluruh lebar jendela. x adalah horizontal, dari sebelah kiri ke kanan.
6. grid()  
 grid() digunakan untuk menempatkan widget dalam baris dan kolom, seperti tabel. Baris dan kolom akan dihitung mulai dari 0.
7. Mengelompokkan Widget ke Dalam Frame  
Frame merupakan sebuah kotak kosong yang dapat menampung widget lain. Widget saat di dalam frame memiliki tata letak tersendiri, jadi bisa menggunkan grid() di dalam frame, dan pack() di luar frame.

## Attribute
Contoh code dalam materi tkinter layout di W3Schools

1. pack(): Tiga tombol di atas satu sama lain

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack()  
button2 = tk.Button(window, text="Two")  
button2.pack()  
button3 = tk.Button(window, text="Three")  
button3.pack()  

window.mainloop()
```
2. Sisi demi sisi: Tiga tombol sejajar

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack(side="left")  
button2 = tk.Button(window, text="Two")  
button2.pack(side="left")  
button3 = tk. Button(window, text=Three")  
button3.pack(side="left")  

window.mainloop()
```

- Tombol-tombol ini akan di tempatkan setengah jalan ke bawah jendela. Karena pack() memberikan setiap tombol tinggi penuh jendela, dan menepatkan tombolnya di bagian tengah.

3. Jarak antar widget: Tambahkan jarak antar tombol

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack(side="left", padx=10)  
button2 = tk.Button(window, text="Two")  
button2.pack(side="left", padx=10)  
button3 = tk.Button(window, text="Three")  
button3.pack(side="left", padx=10)  

window.mainloop()
```

- Di bagian bab label tkinter, padx dan pady digunakan untuk menambahkan ruang di dalam tabel. Sedangka di pack, digunakan untuk menambahkan ruang di luar widget.

4. Isi lebar: Sebuah bilah hijau di sepanjang atas

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="My App",  
                bg="#04AA6D",  
                fg="white")  
label.pack(fill_"x")  

window.mainloop()
```

5. grid(): Sebuah form kecil dengan grid()

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label1 = tk.Label(window, text="Name")  
label1.grid(row=0, column=0)  
entry1 = tk,Entry(window)  
entry1.grid(row=0, column=1)  

label2 = tk.Labe;(window, text="Email")  
label2.grid(row=1, colimn=0)  
entry2 = tk.Entry(window)  
entry2.grid(row=1, column=1)  

window.mainloop()
```

- Formulir berada di pojok kiri atas jendela. grid() akan memulai dari sana, dan tidak akan memusatkan widget.
- Catatan: Gunakan salah satu pack() atau grid() untuk widget di jendela yang sama, jangan menggunakan keduanya. Menvampurkan keduanya dalam jendela yang sama akan menghasilkan error.

6. Megelompokkan witged ke dalam frame: Sebuah form di dalam frame, dengan tombol di bawahnya

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")mm

form = tk.Frame(window)  
form.pack(pady=10)  

label1 = tk.Label(form, text="Name")  
label1.grid(row=0, column=0)  
entry1 = tk.Entry(form)  
entry.grid(row=0, column=1)  

label2 = tk.Label(form, text="Email")  
label2.grid(row=1, column=0)  
entry2 = tk.Entry(form)  
entyr2.grid(row=1, column=1)  

button = tk.Button(window, text="Send")  
button.pack()  

window.mainloop()
```

- Label dan kolon teks ditempatkan di form, bukan di jendela. Frame sendiri akan ditempatkan dengan pack(), jadi formnya berada di tengah, dan tombol kirimnya berada di bawahnhya.

## Example

###  code snipet 1
- pack(): Empat tombol di atas satu sama lain

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack()  
button2 = tk.Button(window, text="Two")  
button2.pack()  
button3 = tk.Button(window, text="Three")  
button3.pack()
button4 = tk.Button(window, text="four")  
button4.pack()

window.mainloop()
```

###  code snipet 2
- Sisi demi sisi: Empat tombol sejajar

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack(side="left")  
button2 = tk.Button(window, text="Two")  
button2.pack(side="left")  
button3 = tk. Button(window, text=Three")  
button3.pack(side="left")  
button4 = tk. Button(window, text=four")  
button4.pack(side="left")

window.mainloop()
```

###  code snipet 3
- Jarak antar widget: Tambahkan jarak antar tombol

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button1 = tk.Button(window, text="One")  
button1.pack(side="right", padx=15)  
button2 = tk.Button(window, text="Two")  
button2.pack(side="right", padx=15)  
button3 = tk.Button(window, text="Three")  
button3.pack(side="right", padx=15)  

window.mainloop()
```

###  code snipet 4
- Isi lebar: Sebuah bilah biru di sepanjang atas

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="My App",  
                bg="#0412aa",  
                fg="white")  
label.pack(fill_"x")  

window.mainloop()
```

###  code snipet 5
- grid(): Sebuah form kecil dengan grid()

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label1 = tk.Label(window, text="full name")  
label1.grid(row=0, column=0)  
entry1 = tk,Entry(window)  
entry1.grid(row=0, column=1)  

label2 = tk.Labe;(window, text="id number")  
label2.grid(row=1, colimn=0)  
entry2 = tk.Entry(window)  
entry2.grid(row=1, column=1)  

window.mainloop()
```

## Security and Privacy

Tkinter layout tidak membutuhkan akses jaringan dan data pribadi.

## Technical Summary

Layout mengatur posisi widget di jendela. Menyembunyikan widget, tidak menghapus datanya.

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Susunan berurutan | pack() |  
| Baris dan kolom | grid() |  
| Sisi demi sisi | side="" |
| Isi lebar | fill="x" |
| Wadah widget | tk.Frame() |

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Layout. (t.t.). W3Schools. Diambil 29 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_layout.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html 
