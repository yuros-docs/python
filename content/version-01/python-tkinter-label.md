---
date: 2026-12-28T15:27:00+07:00
title: tkinter label
group: phyton
sorts: 70
terms: programming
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
Contoh code dalam materi tkinter label di W3Schools 

1. Tampilan teks dengan label: Menampilkan beberapa teks

```python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Hello!")  
label.pack()  

window.mainloop() 
```

2. Font: Menampilkan teks dengan ukuran font besar

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Hello!",
                font=("Arial", 24))  
label.pack()  

window.mainloop()  
```

3. Warna: Teks putih pada latar belakang hijau

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Hello!",
                fg="white",
                bg="#04AA6D")  
label.pack()  

window.mainloop()  
```

4. Padding: Menambahkan ruangan di sekitar teks

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

labell = tk.Label(window, text="Hello!",
                bg="yellow",
                padx=20, pady=10)  
label.pack()  

window.mainloop()  
```

5. Lebih dari satu tabel: Menampilkan dua label

```python  
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

label1 = tk.Lanel(window, text="First")  
label1.pack()  

label2 = tk.Label(window, text="Second")  
label2.pack()  

window.mainloop()  
```

## Example

###  code snipet 1
- Tampilan teks dengan label: Menampilkan beberapa teks

```python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Passward Berhasil")  
label.pack()  

window.mainloop()  
```

###  code snipet 2
- Font: Menampilkan teks dengan ukuran font kecil

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Password Berhasil",
                font=("Arial", 5))  
label.pack()  

window.mainloop()  
```

###  code snipet 3
- Warna: Teks hitam pada latar belakang biru

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

label = tk.Label(window, text="Password Berhasil",
                fg="black",
                bg="#041aaa")  
label.pack()  

window.mainloop()  
```

###  code snipet 4
- Padding: Menambahkan ruangan di sekitar teks

```python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

labell = tk.Label(window, text="Password Berhasil",
                bg="yellow",
                padx=30, pady=20)  
label.pack()  

window.mainloop()  
```

###  code snipet 5
- Lebih dari satu tabel: Menampilkan tiga label

```python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

label1 = tk.Lanel(window, text="First")  
label1.pack()  

label2 = tk.Label(window, text="Second")  
label2.pack()  

label3 = tk.Label(window, text="third")  
label3.pack()  

window.mainloop()  
```

## Security and Privacy

Label ini akan menampilkan teks yang dapat dilihat siapa saja, sehingga hindari menampilkan kata sandi ataupun data pribadi.  

## Technical Summary

Label adalah bagian dari kelas widget pada modul tkinter. Label dibuat di dalam jendela induk, diatur oleh opsi, lalu ditempatkan dengan pack(). 

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Membuat label | tk.Label() |  
| Menempatkan label di jendela | pack() |  
| Menentukan warna teks | fg |
| Menentukan warna latar belakang | bg |
| Menambah ruang | padx dan pady |

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Label. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_label.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html  
