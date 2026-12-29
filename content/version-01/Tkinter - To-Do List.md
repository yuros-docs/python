## title : Python Tkinter ##
Groups: Tkinter - To-Do List
Sorts : 444
Terms : Programming
Owner : Abdul malikul mulki
Description : Membangun aplikasi daftar tugas (To-Do List) sederhana menggunakan Tkinter.

# General
Aplikasi To-Do List menggabungkan Entry, tombol aksi, dan Listbox untuk menambah, menandai, serta menghapus tugas harian secara interaktif.

# Attributes
Komponen utama: Entry, Button, Listbox
Operasi CRUD lokal: tambah tugas, hapus tugas terpilih, bersihkan daftar
Penyimpanan opsional: JSON atau teks lokal

# Example
import tkinter as tk
root = tk.Tk()
root.title("To-Do List")
entry = tk.Entry(root, width=30)
entry.pack(pady=5)
listbox = tk.Listbox(root, width=30)
listbox.pack(pady=5)
def tambah():
teks = entry.get().strip()
if teks:
listbox.insert(tk.END, teks)
entry.delete(0, tk.END)
tk.Button(root, text="Tambah", command=tambah).pack()
root.mainloop()

**Example 9.1**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root, width=30)
listbox.insert(tk.END, "Baca modul", "Latihan Python")
listbox.pack()
tk.Button(root, text="Hapus", command=lambda: listbox.delete(tk.ACTIVE)).pack()
root.mainloop()

**Example 9.2**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root, width=30)
listbox.insert(tk.END, "Tugas 1", "Tugas 2")
listbox.pack()
def tandai_selesai():
idx = listbox.curselection()
if idx:
item = listbox.get(idx[0])
if not item.startswith("[DONE] "):
listbox.delete(idx[0])
listbox.insert(idx[0], f"[DONE] {item}")
tk.Button(root, text="Selesai", command=tandai_selesai).pack()
root.mainloop()

**Example 9.3**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root, width=30)
listbox.insert(tk.END, "A", "B")
listbox.pack()
tk.Button(root, text="Hapus Semua", command=lambda: listbox.delete(0, tk.END)).pack()
root.mainloop()

**Example 9.4**
import tkinter as tk
root = tk.Tk()
entry = tk.Entry(root, width=30)
entry.pack()
listbox = tk.Listbox(root, width=30)
listbox.pack()
def tambah_event(event=None):
teks = entry.get().strip()
if teks:
listbox.insert(tk.END, teks)
entry.delete(0, tk.END)
entry.bind("<Return>", tambah_event)
root.mainloop()

# Security and Privacy
Jika daftar tugas disimpan ke file JSON/TXT lokal, hindari mencatat informasi pribadi sensitif atau kata sandi.

# Technical Summary
Menghubungkan input teks ke struktur daftar visual dengan validasi string kosong dan event keyboard.

# Specifications
Mendukung operasi tambah, hapus, tandai selesai, dan integrasi penyimpanan lokal.

# Compatibility
Kompatibel dengan Python 3.x, tkinter, dan modul json.

# Reference
https://www.w3schools.com/python/default.asp