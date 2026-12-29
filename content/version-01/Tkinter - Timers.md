## title : Python Tkinter ##
Groups: Tkinter - Timers
Sorts : 442
Terms : Programming
Owner : Abdul malikul mulki
Description : Menjadwalkan tugas berulang atau tertunda pada event loop Tkinter menggunakan after().

# General
Metode after(delay_ms, callback) menjalankan fungsi setelah jeda waktu tertentu tanpa membekukan antarmuka seperti time.sleep(). Untuk tugas berulang, callback dapat memanggil after() kembali.

# Attributes
Metode utama: widget.after(ms, func, *args)
Pembatalan timer: widget.after_cancel(timer_id)
Satuan waktu: milidetik (int)

# Example
import tkinter as tk
root = tk.Tk()
label = tk.Label(root, text="Menunggu...")
label.pack(padx=20, pady=20)
root.after(2000, lambda: label.config(text="2 detik berlalu!"))
root.mainloop()

**Example 7.1**
import tkinter as tk
root = tk.Tk()
counter = 0
label = tk.Label(root, text="0")
label.pack(padx=20, pady=20)
def tick():
global counter
counter += 1
label.config(text=str(counter))
root.after(1000, tick)
root.after(1000, tick)
root.mainloop()

**Example 7.2**
import tkinter as tk
root = tk.Tk()
timer_id = root.after(5000, lambda: print("Waktu habis"))
tk.Button(root, text="Batalkan", command=lambda: root.after_cancel(timer_id)).pack(padx=20, pady=20)
root.mainloop()

**Example 7.3**
import tkinter as tk
root = tk.Tk()
def sapa(nama):
print(f"Halo, {nama}!")
root.after(500, sapa, "Abdul")
root.mainloop()

**Example 7.4**
import tkinter as tk
root = tk.Tk()
sisa = 5
label = tk.Label(root, text=str(sisa))
label.pack(padx=20, pady=20)
def hitung_mundur():
global sisa
if sisa > 0:
sisa -= 1
label.config(text=str(sisa))
root.after(1000, hitung_mundur)
root.after(1000, hitung_mundur)
root.mainloop()

# Security and Privacy
Pastikan timer berulang memiliki batas berhenti atau pembatalan agar tidak memicu kebocoran memori atau loop tak terbatas.

# Technical Summary
Mendaftarkan callback ke antrean timer internal event loop Tk dengan presisi berbasis milidetik.

# Specifications
Mendukung argumen posisi ke callback dan ID timer untuk after_cancel().

# Compatibility
Kompatibel dengan Python 3.x dan seluruh widget tkinter / ttk.

# Reference
https://www.w3schools.com/python/default.asp