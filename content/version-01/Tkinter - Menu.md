## title : Python Tkinter ##
Groups: Tkinter - Menu
Sorts : 441
Terms : Programming
Owner : Abdul malikul mulki
Description : Membangun menu bar, submenu, dan menu konteks (popup) pada aplikasi Tkinter.

# General
Widget Menu digunakan untuk membuat bilah menu di bagian atas jendela (menu bar), submenu bertingkat, serta menu klik kanan pada aplikasi desktop.

# Attributes
Kelas utama: tk.Menu
Metode umum: add_command(), add_cascade(), add_separator(), post()
Pemasangan: root.config(menu=menubar)

# Example
import tkinter as tk
root = tk.Tk()
menubar = tk.Menu(root)
file_menu = tk.Menu(menubar, tearoff=0)
file_menu.add_command(label="Baru", command=lambda: print("File baru"))
file_menu.add_separator()
file_menu.add_command(label="Keluar", command=root.quit)
menubar.add_cascade(label="File", menu=file_menu)
root.config(menu=menubar)
root.mainloop()


**Example 6.1**
import tkinter as tk
root = tk.Tk()
menubar = tk.Menu(root)
edit_menu = tk.Menu(menubar, tearoff=0)
edit_menu.add_command(label="Salin", command=lambda: print("Salin"))
edit_menu.add_command(label="Tempel", command=lambda: print("Tempel"))
menubar.add_cascade(label="Edit", menu=edit_menu)
root.config(menu=menubar)
root.mainloop()

**Example 6.2**
import tkinter as tk
root = tk.Tk()
menubar = tk.Menu(root)
file_menu = tk.Menu(menubar, tearoff=0)
sub_menu = tk.Menu(file_menu, tearoff=0)
sub_menu.add_command(label="CSV", command=lambda: print("Ekspor CSV"))
sub_menu.add_command(label="PDF", command=lambda: print("Ekspor PDF"))
file_menu.add_cascade(label="Ekspor", menu=sub_menu)
menubar.add_cascade(label="File", menu=file_menu)
root.config(menu=menubar)
root.mainloop()

**Example 6.3**
import tkinter as tk
root = tk.Tk()
var_status = tk.BooleanVar(value=True)
menubar = tk.Menu(root)
view_menu = tk.Menu(menubar, tearoff=0)
view_menu.add_checkbutton(label="Tampilkan Panel", variable=var_status)
menubar.add_cascade(label="Tampilan", menu=view_menu)
root.config(menu=menubar)
root.mainloop()

**Example 6.4**
import tkinter as tk
root = tk.Tk()
popup = tk.Menu(root, tearoff=0)
popup.add_command(label="Aksi 1", command=lambda: print("Aksi 1"))
root.bind("<Button-3>", lambda e: popup.tk_popup(e.x_root, e.y_root))
root.mainloop()

# Security and Privacy
Hindari menghubungkan aksi menu ke perintah shell tak tervalidasi atau eksekusi kode dinamis dari input luar.

# Technical Summary
Menyusun hierarki node menu yang terhubung ke event loop Tk untuk memicu callback.

# Specifications
Mendukung tearoff=0/1, separator, checkbutton, radiobutton, dan accelerator shortcut.

# Compatibility
Kompatibel dengan Python 3.x dan tkinter di Windows, macOS, serta Linux.

# Reference
https://www.w3schools.com/python/default.asp
