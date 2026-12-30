---
date: 2026-12-26T07:00:00+07:00
title: "python user input"
group: "python"
sorts: 136
terms: "programing"
owner: fauzan fajri
description: "this is documentation from the w3schools website about user input in the python programming language"
---

## General

Python memungkinkan program menerima masukan langsung dari pengguna menggunakan fungsi `input()`.

Contoh berikut meminta pengguna memasukkan nama, lalu mencetaknya ke layar:
```python
print("Enter your name:")
name = input()
print(f"Hello {name}")
```
Saat bertemu fungsi `input()`, Python akan menghentikan eksekusi sementara dan baru melanjutkan kembali setelah pengguna memberikan masukan.

### Menggunakan Prompt
Pada contoh di atas, pengguna mengetikkan nama di baris baru. Fungsi `input()` memiliki parameter `prompt` untuk menampilkan pesan tepat di depan tempat pengguna mengetik pada baris yang sama.
```python
name = input("Enter your name:")
print(f"Hello {name}")
```

### Banyak Input
Kita dapat menambahkan fungsi `input()` sebanyak yang diperlukan. Python akan berhenti sejenak di setiap baris `input()` untuk menunggu masukan dari pengguna.
```python
name = input("Enter your name:")
print(f"Hello {name}")
fav1 = input("What is your favorite animal:")
fav2 = input("What is your favorite color:")
fav3 = input("What is your favorite number:")
print(f"Do you want a {fav2} {fav1} with {fav3} legs?")
```

### Input Angka
Semua masukan dari pengguna selalu diperlakukan sebagai string oleh Python, meskipun yang dimasukkan berupa angka. Untuk mengolahnya sebagai angka, nilainya perlu diubah terlebih dahulu memakai fungsi seperti `float()`.
```python
x = input("Enter a number:")

#find the square root of the number:
y = math.sqrt(float(x))

print(f"The square root of {x} is {y}")
```
Tambahkan `import math` di bagian atas kode agar fungsi `math.sqrt()` dapat berjalan tanpa error.

### Validasi Input
Memvalidasi masukan dari pengguna merupakan kebiasaan yang baik. Pada contoh akar kuadrat di atas, program akan error jika pengguna mengetikkan selain angka.

Untuk mencegah error tersebut, masukan dapat diuji terlebih dahulu memakai `try` dan `except` di dalam perulangan `while` agar pengguna bisa mencoba lagi jika masukannya salah.
```python
y = True
while y == True:
  x = input("Enter a number:")
  try:
    x = float(x);
    y = False
  except:
    print("Wrong input, please try again.")

print("Thank you!")
```

## Attribute
| Komponen | Keterangan |
| :--- | :--- |
| `input()` | Fungsi bawaan untuk menerima masukan dari pengguna dalam bentuk string. |
| Parameter `prompt` | Pesan teks yang ditampilkan tepat di depan tempat pengguna mengetik masukan. |
| `float()` | Fungsi untuk mengubah masukan string menjadi angka desimal agar dapat dihitung. |
| `math.sqrt()` | Fungsi dari modul `math` untuk menghitung akar kuadrat dari suatu angka. |
| `while` | Perulangan yang terus berjalan selama syaratnya bernilai `True`. |
| `try` / `except` | Blok penanganan error untuk mencegah program berhenti saat masukan pengguna tidak sesuai. |


## Example

### code snipet 1
```python
tahun_lahir = int(input("Masukkan tahun lahir: "))
umur = 2026 - tahun_lahir
print(f"Umur Anda sekitar {umur} tahun.")
```
Hasil jika pengguna memasukkan `2004`: Umur Anda sekitar 22 tahun.
Fungsi `int()` mengubah masukan teks menjadi bilangan bulat agar dapat dipakai untuk pengurangan.


### code snipet 2
```python
panjang = float(input("Masukkan panjang: "))
lebar = float(input("Masukkan lebar: "))
luas = panjang * lebar
print(f"Luas persegi panjang adalah {luas}")
```
Hasil jika pengguna memasukkan `5.5` dan `4`: Luas persegi panjang adalah 22.0
Fungsi `float()` memungkinkan pengguna memasukkan angka bulat maupun desimal untuk perhitungan.


### code snipet 3
```python
kota = input("Masukkan nama kota: ").strip().title()
print(f"Kota pilihan Anda: {kota}")
```
Hasil jika pengguna memasukkan `  jakarta selatan  `: Kota pilihan Anda: Jakarta Selatan
Metode `strip()` menghapus spasi berlebih di awal dan akhir teks, lalu `title()` mengubah huruf depan tiap kata menjadi kapital.

### code snipet 4
```python
nama = ""
while nama == "":
  nama = input("Masukkan nama Anda: ").strip()
  if nama == "":
    print("Nama tidak boleh kosong.")
print(f"Selamat datang, {nama}!")
```
Hasil jika pengguna menekan Enter lalu memasukkan `Rani`:
```text
Masukkan nama Anda: 
Nama tidak boleh kosong.
Masukkan nama Anda: Rani
Selamat datang, Rani!
```
Perulangan `while` terus meminta masukan selama pengguna belum mengetikkan nama.


### code snipet 5
```python
while True:
  try:
    usia = int(input("Masukkan usia: "))
    break
  except ValueError:
    print("Harap masukkan angka bulat.")
print(f"Usia Anda tercatat: {usia} tahun.")
```
Hasil jika pengguna memasukkan `dua puluh` lalu `21`:
```text
Masukkan usia: dua puluh
Harap masukkan angka bulat.
Masukkan usia: 21
Usia Anda tercatat: 21 tahun.
```
Blok `except ValueError` menangani kesalahan ketika masukan bukan angka bulat, lalu `break` menghentikan perulangan setelah masukan benar.


## Security and Privacy
Data yang diketik melalui `input()` langsung terlihat di layar, sehingga tidak cocok digunakan untuk informasi sensitif seperti kata sandi atau PIN; gunakan modul `getpass` agar masukan tersembunyi. Selain itu, masukan dari pengguna tidak boleh langsung dimasukkan ke dalam perintah basis data, perintah sistem, atau fungsi `eval()` tanpa validasi dan pengamanan terlebih dahulu untuk mencegah penyalahgunaan.

## Technical Summary
program ini berjalan optimal
## Spesifications
none
## Compability
| Teknologi / Versi | Dukungan `input()` | Dukungan `f-string` | Keterangan |
| :--- | :---: | :---: | :--- |
| Python 3.6 ke atas | Ya | Ya | Fungsi `input()` selalu mengembalikan string dan seluruh contoh kode berjalan tanpa error. |
| Python 3.0 – 3.5 | Ya | Tidak | Fungsi `input()` mengembalikan string, tetapi `f-string` akan menghasilkan *SyntaxError* sehingga perlu diubah ke `.format()`. |
| Python 2 (tidak lagi didukung resmi) | Terbatas | Tidak | Fungsi `input()` mengevaluasi masukan sebagai kode Python; gunakan `raw_input()` untuk string dan `.format()` sebagai pengganti `f-string`. |
| Sistem Operasi (Windows, macOS, Linux) | Ya | Ya | Bergantung pada versi interpreter Python yang terpasang dan terminal yang mendukung masukan interaktif. |
| Framework & Library Python (Django, Flask, Pandas, NumPy) | Ya | Ya | Fitur bawaan Python, tetapi umumnya dipakai pada skrip terminal karena aplikasi web menerima input melalui *HTTP request*. |

## Reference

W3Schools. (n.d.). *Python user input*. https://www.w3schools.com/python/python_user_input.asp
