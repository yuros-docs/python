| Field | Value |
|---|---|
| date | 2026-12-27 14:14:00 +0700 |
| title | Python Get Started (Memulai Python) |
| group | Python |
| sorts | 2 |
| terms | programming |
| owner | Muhammad Abdul Aziz |
| description | Dokumentasi materi Python Get Started (Memulai Python), mencakup pengertian, konsep utama, atribut penting, dan contoh penerapan dalam Python. |

---

## General

Tahap awal memulai Python mencakup menyiapkan interpreter Python 3, memilih editor, menyimpan berkas `.py`, dan menjalankan skrip melalui terminal atau editor.

| Aspek | Keterangan |
|---|---|
| Runtime | Python 3 |
| Ekstensi berkas | `.py` |
| Perintah verifikasi | `python --version` / `python3 --version` |

## Attribute

Persiapan menggunakan Python

1. **Menggunakan editor online:** W3Schools menyediakan editor yang dapat digunakan langsung melalui browser.
2. **Memasang Python:** unduh installer dari situs resmi Python di https://www.python.org/.
3. **Memeriksa instalasi:** buka Command Prompt atau Terminal, lalu ketik `python --version`. Pada beberapa sistem, perintahnya dapat berupa `python3 --version`.
4. **Membuat file:** tulis kode di editor dan simpan dengan ekstensi `.py`, misalnya `hello.py`.
5. **Menjalankan program:** buka terminal pada folder tempat file disimpan, lalu jalankan `python hello.py` atau `python3 hello.py`.

## Example

Berikut lima potongan kode untuk memperlihatkan penerapan konsep **Python Get Started (Memulai Python)**.

### Contoh 1 — Program pertama

```python
print("Hello, World!")
```

**Penjelasan:** Ini merupakan program awal yang menampilkan tulisan Hello, World! Kode dapat dicoba di editor online atau disimpan dalam file Python.

**Output:**
```text
Hello, World!
```

### Contoh 2 — Menyimpan program dalam file

```python
print("Halo, nama saya Aziz.")
print("Saya sedang belajar bahasa Python.")
```

**Penjelasan:** Kode disimpan dengan nama `perkenalan.py`. File dijalankan melalui terminal menggunakan perintah `python perkenalan.py`.

**Output:**
```text
Halo, nama saya Aziz.
Saya sedang belajar bahasa Python.
```

### Contoh 3 — Menjalankan perhitungan sederhana

```python
angka1 = 15
angka2 = 5

hasil = angka1 + angka2
print("Hasil penjumlahan:", hasil)
```

**Penjelasan:** Program membuat dua variabel angka, menjumlahkannya, lalu menampilkan hasilnya.

**Output:**
```text
Hasil penjumlahan: 20
```

### Contoh 4 — Menerima masukan pengguna

```python
nama = input("Masukkan nama: ")
print("Selamat datang,", nama)
```

**Penjelasan:** `input()` digunakan untuk menerima data yang diketik pengguna. Jika pengguna memasukkan Aziz, program menampilkan sapaan untuk Aziz.

**Output:**
```text
Masukkan nama: Aziz
Selamat datang, Aziz
```

### Contoh 5 — Mengubah input menjadi angka

```python
umur = int(input("Masukkan umur: "))
tahun_depan = umur + 1

print("Umur tahun depan:", tahun_depan)
```

**Penjelasan:** `input()` secara default menghasilkan teks. Fungsi `int()` mengubah masukan menjadi bilangan bulat agar dapat dihitung. Jika pengguna memasukkan 20, hasilnya 21.

**Output:**
```text
Masukkan umur: 20
Umur tahun depan: 21
```

## Security and Privacy

Memulai Python mencakup proses menyiapkan interpreter, memilih editor, menulis kode, menyimpan file, dan menjalankan program. Python dapat dicoba melalui editor daring atau dipasang pada komputer.

## Technical Summary

Untuk menjalankan Python secara lokal, pengguna perlu memasang Python 3 dan menggunakan editor atau terminal. File Python umumnya disimpan dengan ekstensi `.py`. Perintah `print()` dapat digunakan untuk menampilkan hasil program.

## Specifications

- Bahasa: Python 3
- Perangkat lunak: interpreter Python
- Editor: IDLE, Visual Studio Code, atau editor teks lainnya.
- Ekstensi file: `.py`
- Cara menjalankan: melalui terminal atau fitur run pada editor.

## Compatibility

| Lingkungan / Teknologi | Status Kompatibilitas | Catatan |
|---|---|---|
| Windows, macOS, Linux | Didukung | Tersedia interpreter Python 3 |
| IDLE, VS Code & editor teks | Didukung | Memerlukan konfigurasi interpreter yang sesuai |
| Editor daring (browser) | Didukung | Cocok untuk uji coba awal tanpa instalasi lokal |

## Reference

W3Schools. (n.d.). *Python get started*. https://www.w3schools.com/python/python_getstarted.asp  
W3Schools. (n.d.). *Python tutorial*. https://www.w3schools.com/python/default.asp