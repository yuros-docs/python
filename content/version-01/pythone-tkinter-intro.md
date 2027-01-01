---
date: 2026-12-28T14:13:00+07:00
title: tkinter intro
group: python
sorts: 69
terms: programing
owner: Nadiya Noviana Lestari
description: pengenala tkinter
---

## General

1. Apa Itu Tkinter?  
- Tkinter adalah modul python untuk membuat aplikasi dekstop dengan Graphical User Interface (GUI).
- GUI adalah bagian dari aplikasi yang dapat dilihat dan diklik seperti jendela, tombol, kolom teks, dan kotak centang.  
- Tkinter adalah bagian dari pustaka standar Python, jadi sudah termasuk saat menginstal Python.  
- Dengan tkinter, kamu bisa membuat aplikasi seperti permainan kecil.  
- Di bab ini juga akan ada proyek tkinter pembuatan game.
2. Jendela Pertama  
hanya butuh tiga baris kode untuk membuat sebuah jendela. yaitu import tkinter as tk, window = tk.TK(), dan window.mainloop().
- import tkinter as tk mengimpor modul tkinter, dengan nama pendek tk.  
- window = tk.TK() untuk membuat jendela utama dari aplikasi, dan menyimpan dalam variabel bernama window.  
- window.mainloop() untuk menampilkan jendela, dan menjaga aplikasi tetap berjalan sampai jendela tertutup. Saat berjalan, ia menunggu pengguna melakukan sesuatu, seperti mengklik tombol. Diletakkan diakhir kode. Kode setelahnya tidak dijalankan sampai jendela tertutup.
- Catatan: Dalam kode tkinter lainnya, akan lebih sering melihat jendela utama dinamai root. Itu hanya sebuah nama variabel, dan bekerja dengan cara yang sama.
3. Judul dan Ukuran Jendela  
Gunakan title() untuk mengatur teks di bilah judul, dan geometry() untuk mengatur ukuran jendela.
Ukuran ditulis sebagai string: lebar, diikutu x dan tinggi, dalam piksel. Tanpa judul jendelanya disebut "tk", seperti pada contoh pertama.
4. Jalankan Tkinter di Komputer Kamu  
- Tkinter membuka jendela di layar komputer, dan contoh ini paling bagus dijalankan di komputer sendiri:  

    a. Simpan kodenya di sebuah file, misalnya app.py  
    b. Jalankan file tersebut dari command line: python app.py  
    c. Jendelanya akan terbuka
- Catatan: jangan menamai file kamu tkinter.py. Kalau begitu Python akan mengimpor file kamu sendiri, bukan modul tkinter, dan kodenya tidak akan bekerja.
- Editor online kami tidak bisa membuka jendela. Saat kamu klik "Run Example", kamu akan melihat kode beserta gambar hasilnya.  
- Gambar-gambar menunjukkan jendela seperti yang terlihat di Windows. Di macOS dan Linux terlihat sedikit berbeda, tapi cara kerjanya sama.  
- Linux: Di beberapa sistem Linux, tkinter tidak terpasang secara default. Di Ubuntu dan Debian, kamu bisa memasangnya dengan sudo apt install python3-tk.
5. Widget  
- Hal-hal yang ditaruh di jendela, seperti teks, tombol, dan kolom teks, disebut widget.  
- Di bab-bab berikutnya, akan belajar cara menggunakan widget yang paling umum, dan cara menempatkannya di jendela.
- Tips: Bisa menemukan daftar widget dan metode tkinter di referensi modul pyhton tkinter yang tersedia di W3Schools.
 
## Attribute
Contoh code dalam materi turtle shapes di W3Schools

1. Jendela pertama: Membuat jendela 

``` python
import tkinter as tk  

window = tk.TK()  
window.mainloop()  
```

3. Judul dan ukuran jendela: Atur judul dan ukuran jendela

``` python
import tkinter as tk  

window = tk.TK()  
window.title("My App")  
window.geometry("300x200")  

window.mainloop()  
```

## Example

###  code snipet 1
- Judul dan ukuran jendela: Atur judul dan ukuran jendela

``` python
import tkinter as tk  

window = tk.TK()  
window.title("My web")  
window.geometry("200x250")  

window.mainloop()  
```

###  code snipet 2
- Judul dan ukuran jendela: Atur judul dan ukuran jendela

``` python
import tkinter as tk  

window = tk.TK()  
window.title("Web Pintar")  
window.geometry("300x200")  

window.mainloop()  
```

###  code snipet 3
- Jendela pertama: Membuat jendela

``` python
import tkinter as root

window = root.Root()  
window.mainloop()  
```

###  code snipet 4
- Judul dan ukuran jendela: Atur judul dan ukuran jendela

``` python
import tkinter as tk  

window = tk.TK()  
window.title("The Good Web")  
window.geometry("300x250")  
```

###  code snipet 5
- Judul dan ukuran jendela: Atur judul dan ukuran jendela

``` python
import tkinter as tk  

window = tk.TK()  
window.title("Web Ahli")  
window.geometry("350x250")  
```

## Security and Privacy

Tkinter sendiri tidak membutuhkan akses jaringan. Jika aplikasi menerima data dari pengguna, validasi memasukkannya dan hindari penyimpanan data pribadi yang tidak dibutuhkan. kemudian jangan beri nama file tkinter.py.

## Technical Summary

Tkinter adalah penghubung python ke toolkit TK>Program membuat jendela utama, menambahkan widget, mengatur tata letaknya seperti menjalankan mainloop().  

## Spesifications

| **Nama Item** | **Keterangan** |  
|---|---|  
| Mengimpor modul tkinter | import tkinter as tk |  
| Membuat jendela utama | Window = tk.TK() |  
| Menampilkan jendela | window.mainloop() |  
| Mengatur teks judul | title() |
| Mengatur ukuran jendela | geometry() |

## Compability

| **Sistem Operasi** | **Dukungan** | **Catatan** | 
|---|---|---|
| Windows | Mendukung | Tkinter disertakan pada installer python.org |
| MacOS | Mendukung | Tkinter disertakan pada installer pythom.org | 
| Linux | Mendukung | Beberapa distribusi lain mengemas tkinter secara terpisah |

## Reference

1. Python Tkinter. (t.t.). W3Schools. Diambil 28 Desember 2026, dari https://www.w3schools.com/python/python_tkinter.asp
2. tkinter—Python interface to Tcl/Tk. (t.t.). Python Documentation. Diambil 28 Desember 2026, dari https://docs.python.org/3/library/tkinter.html  
