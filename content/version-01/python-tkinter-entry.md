---
date: 2026-12-28T11:14:00+07:00
title: tkinter entry
group: python
sorts: 4
terms: programing
owner: Nadiya Noviana Lestari
description: menerima masukan teks
---

## General

1. Kolom Teks  
Entry merupakan kolom teks tempat dimana pengguna dapat mengetik satu baris teks.
2. Dapatkan Teks  
Dapat menggunakan get() untuk membaca apa yang telah diketik oleh pengguna. 
3. Dapatkan Angka  
get() selalu mengembalikan string, bahkan jika pengguna mengetik angka. Kemusian gunakan int() untuk mengubahnya menjadi sebuah angka.
Jika pengguna mengetik sesuatu tidak dengan angka bulat, int() akan memberikan error. Untuk cara mengatasinya akan dijelaskan di bab proyek tkinter.
4. Bersihkan Kolom Teks  
Gunakan delete() untuk menghapus teks dari kolom teks.

## Attribute
Contoh code dalam materi tkinter entry di W3Schools  

1. Kolom teks: Membuat kolom teks

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

entry = tk.Entry(window)  
entry.pack()  

window.mainloop() 
```

2. Dapatkan teks: Menyapa pengguna

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def greet():  
    name = entry.get()  
    label.config(text="Hello, " + name)  

entry = tk.Entry(window)  
entry.pack()  

button = tk.Button(window, text="Greet",
                    command=greet)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

- entry.get() digunakan untuk mengembalikan teks du bidang teks, sebagai string.

3. Dapatkan angka: Menggandakan sebuah angka

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def double():  
    number = int(entry.get())  
    label.config(text=number * 2)  

entry = tk.Entry(window)  
entry.pack()  

button = tk.Button(window, text="Double",
                    command=double)  
button.pack()

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

4. Bersihkan kolom teks: Bersihkan kolom teks setelah salam

``` python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet():  
    name = entry.get()  
    label.config(text="Hello, " + name)  
    entry.delete(0, tk.END)  

entry = tk.Entry(window)  
entry.pack()

button = tk.Button(window, text="Greet",
                    command=greet)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop() 
```

- delete(o, tk.END) untuk menghapus semuanya, dari karakter pertama (0) hingga akhir (tk.END).  

## Example

###  code snipet 1
- Kolom teks: Membuat kolom teks

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("250*150")  

entry = tk.Entry(window)  
entry.pack()  

window.mainloop() 
```

###  code snipet 2
- Dapatkan teks: Menyapa pengguna

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def greet():  
    name = entry.get()  
    label.config(text="Selamat datang, " + name)  

entry = tk.Entry(window)  
entry.pack()  

button = tk.Button(window, text="Greet",
                    command=greet)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 3
- Dapatkan teks: Keterangan pengguna

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def greet():  
    name = entry.get()  
    label.config(text="VIP web, " + name)  

entry = tk.Entry(window)  
entry.pack()  

button = tk.Button(window, text="Greet",
                    command=greet)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 4
- Dapatkan angka: Menggandakan 3 sebuah angka 

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def double():  
    number = int(entry.get())  
    label.config(text=number * 3)  

entry = tk.Entry(window)  
entry.pack()  

button = tk.Button(window, text="Thripel",
                    command=thripel)  
button.pack()

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 5 
- Bersihkan kolom teks: Bersihkan kolom teks setelah salam

``` python
import tkinter as tk  

window = tk.Tk()  
window.geometry("300x200")  

def greet():  
    name = entry.get()  
    label.config(text="Selamat datang, " + name)  
    entry.delete(0, tk.END)  

entry = tk.Entry(window)  
entry.pack()

button = tk.Button(window, text="Greet",
                    command=greet)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()  
```

## Security and Privacy

Entry hanya menerima teks dati baris dan tidak membutuhkan akses jaringan. Hasil get() selalu berupa string.
Periksa isinya sebelum diubah dengan int(), karena masukan selain angka bulat akan menimbulkan error. 
Jangan gunakan eval() untuk memproses masukan pengguna. Jangan menyimpan atau menampilkan data pribadi yang tidak diperlukan. 
Gunakan show="*" untuk menyamarkan kata sandi, tetapi ingat bahwa opsi ini tidak mengenkripsi data.

## Technical Summary

Entry merupakan bagian kelas widget pada modul tkinter untuk teks satu baris. Isinya dibaca dengan get(), diubah dengan insert() juga delete().

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Kolom teks | tk.Entry(window) |  
| Menmapilkan | entry.pack() |  
| Dapatkan teks | entry.get() |
| Dapatkan angka | int(entry.get()) |
| Bersihkan teks | entry.delete(0, tk.END) |
## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Entry. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_entry.asp  
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html  
