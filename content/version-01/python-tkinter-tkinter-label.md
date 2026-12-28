---
date: 2026-12-28 15:27:00 +0700
title: tkinter label
group: phyton
sorts: 2
terms: programing
owner: Nadiya Noviana Lestari
description: Menampilkan teks di jendela
---

## General

1. Tampilan Teks Dengan Label  
Sebuah label akan menampilkan teks di jendela. 
- tk.Label() untuk membuat label. Argumen pertama, window, menjadi tempat label tersebut. text untuk teks yang akan ditampilkan. 
- pack() untuk menempatkan label di jendela, di atas dan di tengah. Tanpa pack(), label akan dibuat tapi tidak akan bisa dilihat. 
- Pada bab selanjutnya akan lebih banyak belajar cara menempatkan widget di bab Layout Tkinter.
2. Font  
Gunakan font untuk memilih font dan ukuran. Font akan ditulis sebagai tuple dengan nama font dan ukurannya.
3. Warna  
gunakan fg untuk menentukan warna teks, dan bg untuk menentukan warna latar belakang. fg ini adalah singkatan dari foreground. Untuk nama  warna bisa menggunakan seperti "red" dan "yellow", atau warna hex seperti "#04AA6D".
4. Padding  
GUnakan padx dan pady untuk menambahkan ruangan di sekitar teks, pada dalam label. padx digunakan untuk menambahkan ruang di bagian kiri dan kanan, sedangkan pady untuk menambahkan ruang di atas dan bawah.
5. Label Dari Satu Tabel  
Setiap pack() dapat menempatkan widget di bawah yang sebelumnya. Saat membuat lebih dari satu label, berikan masing-masing nama variabel yang berbeda, seperti label1 dan label2.

## Attribute
Contoh code dalam materi turtle shapes di W3Schools 

1. Tampilan teks dengan label: Menampilkan beberapa teks

import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Hello!")  
label.pack()  

window.mainloop() 

2. Font: Menampilkan teks dengan ukuran font besar

import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Hello!",
                font=("Arial", 24))  
label.pack()  

window.mainloop()

## Example

Conain of example of code

###  code snipet 1

###  code snipet 2

###  code snipet 3

###  code snipet 4

###  code snipet 5

## Security and Privacy

Contain of information about security and privacy

## Technical Summary
Contain of information about tecnical things


## Spesifications

Contain of information about technology spesification

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer pythom.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |   

## Reference

list of reference for documentation compilation, Use APA Style of citation
- ref 1
- ref 2
