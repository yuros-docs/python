---
date: 2026-12-28T10:50:00+07:00
title: tkinter button
group: python
sorts: 3
terms: programing
owner: Nadiya Noviana Lestari
description: Membuat tombol yang dapat diklik
---

## General

1. Buat Tombol  
Tombol adalah sesuatu yang dapat diklik oleh pengguna.
2. Lakukan Sesuatu Saat Diklik  
Gunakan command untuk memilih fungsi yang akan dijalankan saat tombol diklik.
Kemudian ada config() digunakan untuk mengubah opsi dari sebuah wiget setelah dibuat. Di sini, fungsinya mengubah teks dari label.
Fungsi ini menggunakan label, yang dibuat lebih jauh di kode. Berhasil dibuat, karena fungsinya tidak dijalankan sampai tombol diklik, dan saat itu label sudah ada.
3. Hitung Klik Tombol  
Bagian ini akan menambahkan 1 ke angka setiap kali diklik. Kemudian ada count yang merupakan variabel di luar fungsi. Untuk mengubahnya di dalam fungsi, harus menyebutkan global count terlebih dahulu di fungsi.
4. Tutup Jendela  
Untuk membuat tombol yang menutup aplikasi, bisa menggunakan window.destroy untuk perintahnya.

## Attribute
Contoh code dalam materi tkinter button di W3Schools 

1. Buat tombol: Membuat tombol

``` python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

button = tk.Button(window, text="Click me")  
button.pack()  

window.mainloop()  
```

2. Lakukan sesuatu saat diklik: Menampilkan pesan saat tombol diklik

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def say_hello():
    label.config(text="Hello!")  

button = tk.Button(window, text="Click me",
                command=say_hello)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

- Tulis command=say_hello, tanpa menggunakan tanda kurung. Kalau menggunakan tanda kurung, fungsinya akan dijalankan sekali saat tombol dibuat, bukan saat diklik.

3. Hitungan klik tombol: Hitung klik

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

count = 0  

def add_one():  
    global count
    count += 1  
    label.config(text=count)  

label = tk.Label(window, text=0, 
                font=("Arial", 24))  
label.pack()  

button = tk.Button(window, text="Add 1",
                command=add_one)  
button.pack()  

window.mainloop() 
```

4. Tutup Jendela: Tutup jendela dengan sebuah tombol

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button = tk.Button(window, text="Quit",
                command=window.destroy)  
button.pack()  

window.mainloop()
```

## Example

###  code snipet 1
- Buat tombol: Membuat tombol kapital

``` python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

button = tk.Button(window, text="caps lock")  
button.pack()  

window.mainloop() 
```

###  code snipet 2
- Buat tombol: Membuat tombol Gambar

``` python
import tkinter as tk

window = tk.TK()  
window.geometry("300x200")  

button = tk.Button(window, text="insert")  
button.pack()  

window.mainloop() 
```

###  code snipet 3
- Lakukan sesuatu saat diklik: Menampilkan pesan saat tombol diklik

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

def say_hello():
    label.config(text="lock")  

button = tk.Button(window, text="caps lock",
                command=say_hello)  
button.pack()  

label = tk.Label(window)  
label.pack()  

window.mainloop()
```

###  code snipet 4
- Hitungan klik tombol: Hitung klik

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

count = 0  

def add_one():  
    global count
    count += 1  
    label.config(text=count)  

label = tk.Label(window, text=0, 
                font=("Arial", 24))  
label.pack()  

button = tk.Button(window, text="Add i",
                command=add_i)  
button.pack()  

window.mainloop()
``` 

###  code snipet 5
- Tutup Jendela: Tutup jendela dengan sebuah tombol

``` python
import tkinter as tk  

window = tk.TK()  
window.geometry("300x200")  

button = tk.Button(window, text="shut down",
                command=window.destroy)  
button.pack()  

window.mainloop()
```

## Security and Privacy

Button tidak membutuhkan akses jaringan. Untuk tindakan penting seperti menghapus data, tambahkan konfirmasi terlebih dahulu.

## Technical Summary

Button merupakan bagian dari kelas widget pada modul tkinter. Saat tombol diklik, tkinter menjalankan fungsi yang diberikan pada opsi command di dalam mainloop().  

## Spesifications

| **Nama Item** | **Keterangan** |
|---|---|   
| Memilih fungsi | command |  
| Mengubah opsi widget | config() | 

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer python.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter Button. (t.t.). Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_tkinter_button.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html 
