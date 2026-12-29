## title : Python Tkinter ##
Groups: Tkinter - Text
Sorts : 438
Terms : Programming
Owner : Abdul malikul mulki
Description : Mengelola teks multi-baris, pemformatan, dan manipulasi isi menggunakan widget Text di Tkinter.
General
Widget Text digunakan untuk penyuntingan teks panjang atau multi-baris, berbeda dengan Entry yang hanya satu baris. Mendukung indeks baris-kolom, tag gaya, dan pengambilan konten.

# Attributes
Kelas utama: tk.Text
Metode umum: insert(), get(), delete(), tag_add(), tag_configure()
Format indeks: "1.0" (baris 1, kolom 0) hingga tk.END

# Example
import tkinter as tk
root = tk.Tk()
text = tk.Text(root, height=8, width=40)
text.insert("1.0", "Halo Tkinter!\nBaris kedua.")
text.pack(padx=10, pady=10)
root.mainloop()

**Example 3.1**
import tkinter as tk
root = tk.Tk()
text = tk.Text(root, height=6, width=35)
text.pack()
def ambil_teks():
print(text.get("1.0", tk.END))
tk.Button(root, text="Ambil Isi", command=ambil_teks).pack()
root.mainloop()

**Example 3.2**
import tkinter as tk
root = tk.Tk()
text = tk.Text(root, height=5, width=35)
text.insert("1.0", "Catatan penting di sini.")
text.tag_add("highlight", "1.0", "1.7")
text.tag_configure("highlight", background="yellow", foreground="black")
text.pack()
root.mainloop()

**Example 3.3**
import tkinter as tk
root = tk.Tk()
text = tk.Text(root, height=5, width=35)
text.insert("1.0", "Teks awal")
text.pack()
tk.Button(root, text="Bersihkan", command=lambda: text.delete("1.0", tk.END)).pack()
root.mainloop()

**Example 3.4**
import tkinter as tk
root = tk.Tk()
text = tk.Text(root, height=5, width=35, wrap=tk.WORD)
text.insert("1.0", "Ini adalah contoh paragraf panjang dengan word wrap aktif.")
text.pack()
root.mainloop()

# Security and Privacy
Batasi akses baca/tulis berkas saat menyimpan atau memuat isi widget Text agar tidak menimpa file sistem.

# Technical Summary
Menyimpan dokumen teks berstruktur baris.kolom dengan dukungan tag visual dan undo stack opsional.

# Specifications
Mendukung wrap (tk.NONE, tk.CHAR, tk.WORD), state (normal, disabled), dan undo=True.

# Compatibility
Kompatibel dengan Python 3.x, tkinter.filedialog, dan tkinter.scrolledtext.

# Reference
https://www.w3schools.com/python/default.asp