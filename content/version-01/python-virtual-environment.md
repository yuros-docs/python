---
date: 2026-12-26T08:30:00+07:00
title: "python virtualenv"
group: "python"
sorts: 137
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about virtual environment in the python programming language"
---

## General

Virtual environment di Python adalah lingkungan terisolasi di komputer tempat Anda dapat menjalankan dan menguji proyek Python. Fitur ini memungkinkan pengelolaan dependensi khusus untuk tiap proyek tanpa mengganggu proyek lain maupun instalasi Python utama di sistem.

Setiap virtual environment dapat dianggap sebagai wadah terpisah untuk masing-masing proyek Python:
- Memiliki interpreter Python sendiri
- Memiliki kumpulan paket terpasang sendiri
- Terisolasi dari virtual environment lainnya
- Dapat memiliki versi berbeda dari paket yang sama

Penggunaan virtual environment penting karena:
- Mencegah bentrok versi paket antar proyek
- Membuat proyek lebih portabel dan mudah dijalankan ulang
- Menjaga instalasi Python utama sistem tetap bersih
- Memungkinkan pengujian dengan versi Python yang berbeda

### Membuat Virtual Environment
Python menyediakan modul bawaan `venv` untuk membuat virtual environment. Buka command prompt, arahkan ke folder proyek, lalu jalankan perintah berikut untuk membuat virtual environment bernama `myfirstproject`:
```bash
C:\Users\Your Name> python -m venv myfirstproject
```
Di macOS dan Linux, gunakan `python3 -m venv myfirstproject`.

Perintah tersebut akan membuat folder `myfirstproject` beserta subfolder dan berkas di dalamnya:
```text
myfirstproject
  Include
  Lib
  Scripts
  .gitignore
  pyvenv.cfg
```

### Mengaktifkan Virtual Environment
Untuk menggunakan virtual environment, aktifkan terlebih dahulu dengan perintah berikut:
```bash
C:\Users\Your Name> myfirstproject\Scripts\activate
```
Di macOS dan Linux, perintah aktivasinya adalah `source myfirstproject/bin/activate`.

Setelah aktif, tampilan prompt terminal akan berubah sebagai penanda bahwa Anda sedang berada di dalam lingkungan tersebut:
```bash
(myfirstproject) C:\Users\Your Name>
```

### Memasang Paket
Setelah virtual environment aktif, paket dapat dipasang di dalamnya menggunakan `pip`. Sebagai contoh, kita akan memasang paket `cowsay`:
```bash
(myfirstproject) C:\Users\Your Name> pip install cowsay
```
Hasilnya, paket `cowsay` hanya terpasang di dalam virtual environment tersebut:
```text
Collecting cowsay
  Downloading cowsay-6.1-py3-none-any.whl.metadata (5.6 kB)
Downloading cowsay-6.1-py3-none-any.whl (25 kB)
Installing collected packages: cowsay
Successfully installed cowsay-6.1

[notice] A new release of pip is available: 25.0.1 -> 25.1.1
[notice] To update, run: python.exe -m pip install --upgrade pip
```

### Menggunakan Paket
Sekarang modul `cowsay` dapat dipakai untuk menampilkan gambar sapi berbicara. Buat berkas bernama `test.py` di lokasi yang sama dengan folder `myfirstproject`, bukan di dalam foldernya, lalu isi dengan kode berikut:
```python
import cowsay

cowsay.cow("Good Mooooorning!")
```
Jalankan berkas tersebut selagi virtual environment masih aktif:
```bash
(myfirstproject) C:\Users\Your Name> python test.py
```
Hasilnya akan menampilkan gambar sapi di terminal:
```text
  _________________
| Good Mooooorning! |
  =================
                 \
                  \
                    ^__^
                    (oo)\_______
                    (__)\       )\/\
                        ||----w |
                        ||     ||
```

### Menonaktifkan Virtual Environment
Gunakan perintah `deactivate` untuk keluar dari virtual environment:
```bash
(myfirstproject) C:\Users\Your Name> deactivate
```
Prompt terminal akan kembali ke tampilan normal:
```bash
C:\Users\Your Name>
```
Jika `test.py` dijalankan di luar virtual environment, akan muncul error karena modul `cowsay` hanya terpasang di dalam virtual environment tersebut:
```bash
C:\Users\Your Name> python test.py
```
```text
Traceback (most recent call last):
  File "C:\Users\Your Name\test.py", line 1, in <module>
    import cowsay
ModuleNotFoundError: No module named 'cowsay'
```
Virtual environment `myfirstproject` tetap ada dan tidak terhapus, hanya saja sedang tidak aktif. Jika diaktifkan kembali, `test.py` dapat dijalankan tanpa error.

### Menghapus Virtual Environment
Karena tidak ada proyek lain yang bergantung pada suatu virtual environment, folder tersebut dapat dihapus kapan saja tanpa memengaruhi proyek lainnya. Penghapusan dapat dilakukan langsung melalui file manager atau lewat terminal:
```bash
C:\Users\Your Name> rmdir /s /q myfirstproject
```
Di macOS dan Linux, gunakan `rm -rf myfirstproject`.

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `venv` | Modul bawaan Python untuk membuat virtual environment yang terisolasi. |
| `python -m venv` | Perintah untuk membuat folder virtual environment baru. |
| `Scripts\activate` | Perintah untuk mengaktifkan virtual environment pada Windows. |
| `bin/activate` | Skrip untuk mengaktifkan virtual environment pada macOS dan Linux menggunakan `source`. |
| `pyvenv.cfg` | Berkas konfigurasi utama di dalam folder virtual environment. |
| `.gitignore` | Berkas yang mencegah isi virtual environment ikut terlacak saat memakai Git. |
| `pip install` | Perintah untuk memasang paket khusus ke dalam virtual environment yang aktif. |
| `deactivate` | Perintah untuk menonaktifkan virtual environment dan kembali ke terminal utama. |
| `rmdir /s /q` | Perintah pada Windows Command Prompt untuk menghapus folder virtual environment beserta isinya. |


## Example

### code snipet 1
```bash
python3 -m venv venv_web
source venv_web/bin/activate
```
Hasil:
```text
(venv_web) user@laptop:~$
```
Perintah ini membuat dan mengaktifkan virtual environment baru pada terminal macOS atau Linux.


### code snipet 2
```bash
pip freeze > requirements.txt
pip install -r requirements.txt
```
Hasil: Daftar paket beserta versinya tersimpan ke dalam berkas `requirements.txt`, lalu dapat dipasang ulang di lingkungan lain.
Langkah ini memudahkan pemindahan proyek agar versi paket yang dipakai tetap seragam.


### code snipet 3
```python
import sys
print(sys.executable)
```
Hasil:
```text
C:\Users\Budi\venv_web\Scripts\python.exe
```
Kode ini menampilkan lokasi interpreter Python yang sedang berjalan untuk memastikan virtual environment benar-benar aktif.

### code snipet 4
```python
import sys
print(sys.prefix != sys.base_prefix)
```
Hasil: True
Nilai `True` menandakan program sedang berjalan di dalam virtual environment, sedangkan `False` berarti memakai Python utama sistem.


### code snipet 5
```bash
python3 -m venv proyek_a
python3 -m venv proyek_b
rm -rf proyek_a
```
Hasil: Folder `proyek_a` terhapus beserta isinya tanpa memengaruhi `proyek_b` maupun Python utama sistem.
Setiap virtual environment bersifat mandiri sehingga aman dihapus saat proyek sudah selesai.


## Security and Privacy
Memasang paket pihak ketiga melalui `pip` berisiko membawa kode berbahaya jika sumber atau nama paket salah ketik, sehingga pastikan nama paket sudah benar sebelum dipasang. Selain itu, hindari menyimpan kata sandi, kunci API, atau berkas kredensial di dalam folder virtual environment maupun mengunggah folder tersebut ke repositori publik.

## Technical Summary
Program ini berjalan Optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `venv` | Dukungan `pip` Otomatis | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.4 ke atas | Ya | Ya | Modul bawaan `venv` tersedia penuh dan otomatis menyertakan `pip` melalui `ensurepip` saat environment dibuat. Pada sebagian distro Linux (misalnya Debian/Ubuntu), paket sistem `python3-venv` mungkin perlu dipasang terlebih dahulu. |
| Python 3.3 | Ya | Tidak | Modul `venv` mulai diperkenalkan di Python 3.3, tetapi belum menyertakan `pip` secara otomatis sehingga perlu dipasang manual. |
| Python 3.0 – 3.2 | Tidak | Tidak | Modul `venv` belum tersedia; untuk membuat virtual environment diperlukan paket pihak ketiga `virtualenv`. |
| Python 2 (tidak lagi didukung resmi) | Tidak | Tidak | Modul `venv` tidak tersedia; gunakan paket pihak ketiga `virtualenv`, dan versi ini sudah tidak lagi didukung secara resmi. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Perintah pembuatan (`python -m venv` / `python3 -m venv`) bekerja di semua OS, tetapi aktivasi berbeda: `source venv_web/bin/activate` berlaku untuk macOS/Linux (dan Git Bash), sedangkan Windows menggunakan `venv_web\Scripts\activate` (CMD) atau `.\venv_web\Scripts\Activate.ps1` (PowerShell). |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Penggunaan `venv` sangat disarankan agar dependensi dan versi pustaka tiap proyek terisolasi dan tidak bentrok dengan instalasi Python global. |

## Reference

W3Schools. (n.d.). *Python virtualenv*. https://www.w3schools.com/python/python_virtualenv.asp
