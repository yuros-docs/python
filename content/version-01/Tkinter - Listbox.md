## title : Python Tkinter ##
Groups: Tkinter - Listbox
Sorts : 437
Terms : Programming
Owner : Abdul malikul mulki
Description : Membuat daftar pilihan teks interaktif menggunakan widget Listbox pada Tkinter.

# General
Widget Listbox menampilkan kumpulan item teks yang dapat dipilih satu atau beberapa sekaligus oleh pengguna, serta dapat ditambah atau dihapus secara dinamis.

# Attributes
Kelas utama: tk.Listbox
Mode seleksi: tk.SINGLE, tk.BROWSE, tk.MULTIPLE, tk.EXTENDED
Metode umum: insert(), delete(), curselection(), get()

# Example
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root)
for item in ["Python", "C", "PHP", "SQL"]:
    listbox.insert(tk.END, item)
listbox.pack(padx=10, pady=10)
root.mainloop()

**Example 2.1**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root, selectmode=tk.MULTIPLE)
listbox.insert(1, "Apel")
listbox.insert(2, "Jeruk")
listbox.insert(3, "Mangga")
listbox.pack()
root.mainloop()

**Example 2.2**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root)
items = ["Senin", "Selasa", "Rabu"]
for i, item in enumerate(items):
    listbox.insert(i, item)
listbox.pack()
def tampilkan():
    idx = listbox.curselection()
    if idx:
        print("Dipilih:", listbox.get(idx[0]))
tk.Button(root, text="Cek", command=tampilkan).pack()
root.mainloop()

**Example 2.3**
import tkinter as tk
root = tk.Tk()
listbox = tk.Listbox(root)
listbox.insert(tk.END, "Item A", "Item B", "Item C")
listbox.pack()
tk.Button(root, text="Hapus Terpilih", command=lambda: listbox.delete(tk.ACTIVE)).pack()
root.mainloop()

**Example 2.4**
import tkinter as tk
root = tk.Tk()
frame = tk.Frame(root)
frame.pack()
scrollbar = tk.Scrollbar(frame)
scrollbar.pack(side=tk.RIGHT, fill=tk.Y)
listbox = tk.Listbox(frame, yscrollcommand=scrollbar.set, height=5)
for i in range(20):
listbox.insert(tk.END, f"Baris {i + 1}")
listbox.pack(side=tk.LEFT)
scrollbar.config(command=listbox.yview)
root.mainloop()

# Security and Privacy
Validasi sumber item sebelum ditampilkan agar teks dari input eksternal tidak disalahgunakan untuk penipuan antarmuka.

# Technical Summary
Mengelola daftar string berbasis indeks dengan dukungan event seleksi dan integrasi Scrollbar.

# Specifications
Mendukung konfigurasi height, width, selectmode, dan binding event <<ListboxSelect>>.

# Compatibility
Kompatibel dengan Python 3.x, tkinter.Scrollbar, dan tkinter.ttk.

# Reference
https://www.w3schools.com/python/default.asp