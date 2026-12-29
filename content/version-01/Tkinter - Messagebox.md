## title : Python Tkinter ##
Groups: Tkinter - Messagebox
Sorts : 436
Terms : Programming
Owner : Abdul malikul mulki
Description : Menampilkan kotak dialog informasi, peringatan, dan konfirmasi menggunakan modul messagebox di Tkinter.

# General
Modul tkinter.messagebox menyediakan dialog standar sistem operasi untuk menampilkan pesan singkat kepada pengguna, seperti informasi, peringatan, error, atau pertanyaan ya/tidak.

# Attributes
Fungsi utama: showinfo(), showwarning(), showerror(), askyesno(), askokcancel()
Parameter umum: title, message, parent
Input: string judul dan isi pesan

# Example
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
root.withdraw()
messagebox.showinfo("Info", "Proses selesai dijalankan.")
root.destroy()

**Example 1.1**
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
root.withdraw()
messagebox.showwarning("Peringatan", "Kapasitas penyimpanan hampir penuh.")
root.destroy()

**Example 1.2**
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
root.withdraw()
messagebox.showerror("Error", "Gagal membaca berkas konfigurasi.")
root.destroy()

**Example 1.2**
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
root.withdraw()
messagebox.showerror("Error", "Gagal membaca berkas konfigurasi.")
root.destroy()

**Eample 1.3**
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
root.withdraw()
jawab = messagebox.askyesno("Konfirmasi", "Apakah Anda ingin keluar?")
print("Jawaban:", jawab)
root.destroy()

**Eamplw 1.4**
import tkinter as tk
from tkinter import messagebox
root = tk.Tk()
tk.Button(root, text="Simpan", command=lambda: messagebox.showinfo("Tersimpan", "Data berhasil disimpan.")).pack(padx=20, pady=20)
root.mainloop()

 # Security and Privacy
Hindari menampilkan token, kredensial, atau data pribadi sensitif di dalam teks dialog karena mudah terlihat di layar atau tangkapan layar.

# Technical Summary
Memanggil dialog modal bawaan GUI toolkit yang memblokir interaksi jendela induk sampai pengguna menutup kotak pesan.

# Specifications
Bagian dari pustaka standar Python (tkinter), mendukung return boolean atau string sesuai jenis dialog.

# Compatibility
Kompatibel dengan Python 3.x, Tk/Tcl runtime, dan aplikasi desktop Tkinter.

# Reference
https://www.w3schools.com/python/default.asp