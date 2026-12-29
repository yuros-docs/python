## title : Python Tkinter ##
Groups: Tkinter - Canvas
Sorts : 439
Terms : Programming
Owner : Abdul malikul mulki
Description : Menggambar bentuk geometris, garis, teks, dan objek grafis 2D menggunakan Canvas di Tkinter.

# General
Widget Canvas menyediakan bidang gambar 2D untuk membuat garis, persegi panjang, oval, poligon, maupun animasi sederhana berbasis koordinat piksel.

# Attributes
Kelas utama: tk.Canvas
Metode gambar: create_line(), create_rectangle(), create_oval(), create_text()
Manipulasi objek: coords(), move(), itemconfig(), delete()

# Example
import tkinter as tk
root = tk.Tk()
canvas = tk.Canvas(root, width=300, height=200, bg="white")
canvas.create_line(20, 20, 280, 180, fill="blue", width=3)
canvas.pack()
root.mainloop()

**Example 4.1**
import tkinter as tk
root = tk.Tk()
canvas = tk.Canvas(root, width=300, height=200, bg="white")
canvas.create_rectangle(50, 40, 220, 140, fill="lightblue", outline="navy")
canvas.pack()
root.mainloop()

**Example 4.2**
import tkinter as tk
root = tk.Tk()
canvas = tk.Canvas(root, width=250, height=200, bg="white")
canvas.create_oval(60, 40, 190, 170, fill="salmon")
canvas.pack()
root.mainloop()

**Example 4.3**
import tkinter as tk
root = tk.Tk()
canvas = tk.Canvas(root, width=300, height=150, bg="white")
canvas.create_text(150, 75, text="Canvas Tkinter", font=("Arial", 16, "bold"))
canvas.pack()
root.mainloop()

**Example 4.4**
import tkinter as tk
root = tk.Tk()
canvas = tk.Canvas(root, width=300, height=150, bg="white")
kotak = canvas.create_rectangle(10, 50, 60, 100, fill="green")
canvas.pack()
tk.Button(root, text="Geser", command=lambda: canvas.move(kotak, 20, 0)).pack()
root.mainloop()

# Security and Privacy
Tidak ada transmisi jaringan; jika memuat gambar ke canvas, pastikan path file berasal dari direktori yang aman.

# Technical Summary
Menyimpan display list item grafis 2D dengan ID/tag untuk pembaruan koordinat dan event binding.

# Specifications
Mendukung sistem koordinat (x1, y1, x2, y2) serta ekspor PostScript (postscript()).

# Compatibility
Kompatibel dengan Python 3.x, tkinter, dan Pillow (untuk gambar non-GIF/PGM).

# Reference
https://www.w3schools.com/python/default.asp