---
date: 2026-12-28 00:19:00 +0700
title: tkinter events
group: python
sorts: 74
terms: programming
owner: Nadiya Noviana Lestari
description: Merespons tombol keyboard dan mouse
---

## General

1. Apa Itu Events?  
Event merupakan sesuatu yang dilakukan pengguna yaitu menekan tombol atau mengklik mouse. dalam bab ini, kita akan belajar dimana fungsi akan berjalan saat tombol diklik.
Dengan command bind(), Bisa menjalankan fungsi untuk banyak event lainnya.  
2. Tekan Enter  
bind() digunakan untuk menghubungkan sebuah event ke sebuah fungsi. <Return> adalah event untuk tombol Enter.
Fungsi ini menerima sebuah argumen, dengan informasi tentang event, seperti tombol mana yang ditekan. Fungsi ini harus punya argumen ini, meskipun tidak menggunakannya.
bind() dipanggil pada field teks, jadi menekan Enter cuma berfungsi saat field teks aktif (pengguna sudah mengklik di dalamnya).
3. Kunci Lainnya   
"<Key>" adalah event untuk tombol apa saja. event.keysym memberitahu tombol mana yang ditekan. 
4. Klik Mouse  
"<Button-1>" adalah event untuk klik dengan tombol kiri mouse, dan  event.x serta event.y memberi tahu di mana klik terjadi, dalam piksel. 

- Catatan: Di Tkinter, x dan y dihitung dari pojok kiri atas, dan y bertambah ke bawah. Ini berbeda dengan turtle, di mana (0, 0) ada di tengah dan y bertambah ke atas.

## Attribute  
Contoh code dalam materi tkinter events di W3Schools

1. Tekan enter: Sapa saat pengguna menekan Enter

```python   
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet(event):  
  name = entry.get()  
  label.config(text="Hello, " + name)  

entry = tk.Entry(window)  
entry.pack()  
entry.bind("<Return>", greet)  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
``` 

2. Kunci lainnya: Tampilkan tombol mana yang ditekan

```python   
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def show_key(event):  
  label.config(text=event.keysym)  

window.bind("<Key>", show_key)  

label = tk.Label(window,  
                 text="Press a key",  
                 font=("Arial", 24))  
label.pack()  

window.mainloop()  
```  

- Kali ini, bind() dipanggil pada window, sehingga berfungsi tidak peduli bagian mana dari jendela yang aktif.

 3. Klik mouse: Tampilkan di mana pengguna mengklik

```python  
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def clicked(event):  
  pos = f"x={event.x}, y={event.y}"  
  label.config(text=pos)  

window.bind("<Button-1>", clicked)  

label = tk.Label(window,  
                 text="Click anywhere")  
label.pack()  

window.mainloop()  
```

## Example


###  code snipet 1
- Tekan enter: Sapa saat pengguna menekan Enter

```python  
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet(event):  
  name = entry.get()  
  label.config(text="Selamat datang, " + name)  

entry = tk.Entry(window)  
entry.pack()  
entry.bind("<Return>", greet)  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
```

###  code snipet 2
- Kunci lainnya: Tampilkan tombol mana yang ditekan

```python 
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def show_key(event):  
  label.config(text=event.keysym)  

window.bind("<Key>", show_key)  

label = tk.Label(window,  
                 text="Press this for next",  
                 font=("Arial", 24))  
label.pack()  

window.mainloop()  
```  

###  code snipet 3 
- Klik mouse: Tampilkan di mana pengguna mengklik

```python  
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def clicked(event):  
  pos = f"x={event.x}, y={event.y}"  
  label.config(text=pos)  

window.bind("<Button-1>", clicked)  

label = tk.Label(window,  
                 text="Click this button")  
label.pack()  

window.mainloop()    
```  

###  code snipet 4
- Tekan enter: tunjukan status saat pengguna menekan Enter

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet(event):  
  name = entry.get()  
  label.config(text="VIP members, " + name)  

entry = tk.Entry(window)  
entry.pack()  
entry.bind("<Return>", greet)  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
``` 

###  code snipet 5
- Tekan enter: konfirmasi nama saat pengguna menekan Enter

```python 
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet(event):  
  name = entry.get()  
  label.config(text="Name account, " + name)  

entry = tk.Entry(window)  
entry.pack()  
entry.bind("<Return>", greet)  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
```  

## Security and Privacy

Events tidak membutuhkan akses jaringan. Program hanya menerima tombol saat jendela aktif. hindari mencatat atau menyimpan tombol yang ditekan pengguna jika tidak diperlukan. 

## Technical Summary

Setelah mainloop() berjalan, tkinter menunggu events. Saat event yang dipasang dengan bind() terjadi, fungsinya akan dipanggil dengan objek event.

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Menghubungkan event | bind() |  
| Tekan Enter | bind() "<Return>" |  
| Kunci | "<Key>" |
| Nama kunci | event.keysym | 
| Posisi mouse | event.x, event.y |

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Events. (t.t.). W3Schools. Diambil 29 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_events.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html  
