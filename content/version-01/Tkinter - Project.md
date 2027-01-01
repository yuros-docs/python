## title : Python Tkinter ##
Groups: Tkinter - Project
Sorts : 443
Terms : Programming
Owner : Abdul malikul mulki
Description : Menyusun struktur proyek aplikasi desktop Tkinter yang rapi dan modular.

# General
Proyek Tkinter yang lebih besar sebaiknya memisahkan inisialisasi jendela, komponen UI, dan logika aplikasi (misalnya menggunakan kelas atau fungsi terpisah) agar mudah dirawat.

# Attributes
Pola umum: kelas turunan tk.Tk atau ttk.Frame, pemisahan state & view
Layout manager: pack(), grid(), place()
Entry point: if __name__ == "__main__":

# Example
import tkinter as tk
class App(tk.Tk):
def __init__(self):
super().__init__()
self.title("Mini Project Tkinter")
self.geometry("300x150")
tk.Label(self, text="Selamat datang").pack(pady=30)
if __name__ == "__main__":
    App().mainloop()

**Example 8.1**
import tkinter as tk
from tkinter import ttk
class FormApp(tk.Tk):
def __init__(self):
super().__init__()
self.title("Form Data")
ttk.Label(self, text="Nama:").grid(row=0, column=0, padx=8, pady=8)
self.entry = ttk.Entry(self)
self.entry.grid(row=0, column=1, padx=8, pady=8)
ttk.Button(self, text="Kirim", command=self.kirim).grid(row=1, column=0, columnspan=2, pady=8)
def kirim(self):
print("Input:", self.entry.get())
if __name__ == "__main__":
FormApp().mainloop()

**Example 8.2**
import tkinter as tk
class Halaman(tk.Frame):
def __init__(self, parent, judul):
super().__init__(parent)
tk.Label(self, text=judul, font=("Arial", 14)).pack(pady=20)
root = tk.Tk()
h1 = Halaman(root, "Beranda")
h1.pack(fill="both", expand=True)
root.mainloop()

**Example 8.3**
import tkinter as tk
def buat_footer(parent):
return tk.Label(parent, text="Status: Siap", bd=1, relief=tk.SUNKEN, anchor="w")
root = tk.Tk()
buat_footer(root).pack(side=tk.BOTTOM, fill=tk.X)
root.mainloop()

**Example 8.4**
import tkinter as tk
class CounterApp(tk.Tk):
def __init__(self):
super().__init__()
self.nilai = 0
self.label = tk.Label(self, text="0")
self.label.pack(pady=10)
tk.Button(self, text="+1", command=self.tambah).pack(pady=5)
def tambah(self):
self.nilai += 1
self.label.config(text=str(self.nilai))
if __name__ == "__main__":
CounterApp().mainloop()

# Security and Privacy
Pisahkan konfigurasi rahasia dari kode sumber dan hindari menyimpan kredensial plaintext di file proyek.

# Technical Summary
Menggunakan OOP (tk.Tk / ttk.Frame) untuk mengapsulasi widget, state, dan handler event.

# Specifications
Mendukung struktur multi-modul (main.py, ui.py, logic.py) dan pengemasan executable.

# Compatibility
Kompatibel dengan Python 3.x, tkinter, ttk, dan PyInstaller.

# Reference
https://www.w3schools.com/python/default.asp
