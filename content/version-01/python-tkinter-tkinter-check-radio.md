---
date: 2026-12-29 00:54:00 +0700
title: tkinter check and radio
group: python
sorts: 75
terms: programming
owner: Nadiya Noviana Lestari
description: Menerima masukan pilihan dari pengguna
---

## General

1. Tombol Centang  
Tombol centang adalah kotak centang yang dapat diaktifkan dan dinonaktifkan oleh pengguna. Untuk mengetahui apakah kotak tersebut dicentang, hubungkan ke variabel Tkinter.
2. Baca Kotak Centang  
Gunakan get() untuk membaca nilai variabel.
3. Radiobutton  
Tombol radio memungkinkan pengguna memilih salah satu dari beberapa opsi. Ketika salah satu dipilih, yang lain dimatikan.
- Semua tombol radio berbagi satu variabel yaitu size. Setiap tombol memiliki value tombol sendiri , dan variabel mendapatkan nilai dari tombol yang dipilih.
- tk.StringVar(value="Medium") memegang sebuah string, dan dimulai sebagai "Medium", sehingga tombol itu dipilih dari awal.
- For loop membuat satu tombol radio untuk setiap nama dalam daftar. anchor="w" Menyelaraskan tombol-tombol di sisi kiri (W adalah singkatan dari barat).
4. Baca opsi yang dipilih  
Gunakan get() untuk mengetahui opsi mana yang dipilih. 

## Attribute
Contoh code dalam materi tkinter check and radio di W3Schools

1. Tombol centang: Buat kotak centang

```python  
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

agree = tk.BooleanVar()  

check = tk.Checkbutton(window,  
                       text="I agree",  
                       variable=agree)  
check.pack()    

window.mainloop()  
```

- tk.BooleanVar() membuat variabel Tkinter yang berlaku untuk True False
- variable=agree menghubungkannya ke kotak centang, begitu juga saat kotak dicentang, dan saat tidak. agree True False

2. Baca kotak centang: Terima kasih kepada pengguna yang setuju

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

agree = tk.BooleanVar()  

def show():  
  if agree.get():  
    label.config(text="Thank you!")  
  else:  
    label.config(text="Please agree")  

check = tk.Checkbutton(window,  
                       text="I agree",  
                       variable=agree)  
check.pack()  

button = tk.Button(window, text="Show",  
                   command=show)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop() 
```

3. Radiobutton: Pilih ukuran

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

size = tk.StringVar(value="Medium")  

for name in ["Small", "Medium", "Large"]:  
  rb = tk.Radiobutton(window, text=name,  
                      variable=size,  
                      value=name)  
  rb.pack(anchor="w", padx=20)  

window.mainloop()  
```

4. Baca opsi yang dipilih: Tampilkan ukuran yang dipilih

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

size = tk.StringVar(value="Medium")  

def show():  
  label.config(text=size.get())  

for name in ["Small", "Medium", "Large"]:  
  rb = tk.Radiobutton(window, text=name,  
                      variable=size,  
                      value=name)  
  rb.pack(anchor="w", padx=20)  

button = tk.Button(window, text="Show",  
                   command=show)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
```

## Example


###  code snipet 1
- Baca kotak centang: Selesai kepada pengguna yang telah selesai

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

agree = tk.BooleanVar()  

def show():  
  if agree.get():  
    label.config(text="Finish")  
  else:  
    label.config(text="Please finished")  

check = tk.Checkbutton(window,  
                       text="I have finished",  
                       variable=agree)  
check.pack()  

button = tk.Button(window, text="Show",  
                   command=show)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 2 
- Baca kotak centang: Terima kasih kepada pengguna yang tidak setuju

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

agree = tk.BooleanVar()  

def show():  
  if agree.get():  
    label.config(text="Thank you!")  
  else:  
    label.config(text="Please agree")  

check = tk.Checkbutton(window,  
                       text="I not agree",  
                       variable=agree)  
check.pack()  

button = tk.Button(window, text="Show",  
                   command=show)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 3 
- Radiobutton: Pilih ukuran

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

size = tk.StringVar(value="Large")  

for name in ["Small", "Medium", "Large"]:  
  rb = tk.Radiobutton(window, text=name,  
                      variable=size,  
                      value=name)  
  rb.pack(anchor="w", padx=20)  

window.mainloop()  
```

###  code snipet 4
- Radiobutton: Pilih ukuran

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

size = tk.StringVar(velue="Small")  

for name in ["Small", "Medium", "Large"]:  
  rb = tk.Radiobutton(window, text=name,  
                      variable=size,  
                      value=name)  
  rb.pack(anchor="w", padx=20)  

window.mainloop()  
```

###  code snipet 5
- Baca opsi yang dipilih: Tampilkan ukuran yang dipilih

```python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

size = tk.StringVar(value="Large")  

def show():  
  label.config(text=size.get())  

for name in ["Small", "Medium", "Large"]:  
  rb = tk.Radiobutton(window, text=name,  
                      variable=size,  
                      value=name)  
  rb.pack(anchor="w", padx=20)  

button = tk.Button(window, text="Show",  
                   command=show)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
```

## Security and Privacy

check and radio tidak membutuhkan akses jaringan. Nilai pilihan diproses di memori aplikasi saat jendela aktif, hindari mencatat atau menyimpan pilihan yang pribadi jika tidak diperlukan.

## Technical Summary

Setelah mainloop() berjalan, tkinter memantau variabel kontrol. Saat pengguna mencentang atau memilih opsi, nilai variable diperbarui dan bisa dibaca dengan get() atau diproses lewat command.

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Kotak centang | Checkbutton |  
| Tombol radio | Radiobutton |  
| Variabel Boolean | BooleanVar() |
| Variabel string | StringVar(value="..") |
| Baca nilai | Variable.get() | 

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Checkbutton and Radiobutton. (t.t.). W3Schools. Diambil 29 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_checkbutton.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html
