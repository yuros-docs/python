| Field | Value |
|---|---|
| date | 2026-12-27 |
| title | Python Syntax (Sintaks Python) |
| group | Python  |
| sorts | 3 |
| terms | programming |
| owner | Muhammad Abdul Aziz |
| description | Dokumentasi materi Python Syntax (Sintaks Python), mencakup pengertian, konsep utama, atribut penting, dan contoh penerapan dalam Python. |

---

## General

Sintaks Python mengatur struktur penulisan kode agar dapat dikenali interpreter, dengan indentasi sebagai penanda blok, titik dua (`:`) pada header blok, serta pembedaan huruf besar-kecil (*case-sensitive*).

| Aspek | Keterangan |
|---|---|
| Blok kode | Indentasi (umumnya 4 spasi) |
| Penanda header blok | Titik dua (`:`) |
| Kapitalisasi identifier | *Case-sensitive* |

## Attribute

Aturan penting sintaks Python

1. **Perintah dan baris kode:** umumnya satu pernyataan ditulis dalam satu baris. Baris baru menandai akhir pernyataan.
2. **Indentasi:** spasi di awal baris digunakan untuk menandai blok kode. Indentasi sangat penting dalam Python, bukan sekadar untuk merapikan tulisan.
3. **Jumlah spasi:** empat spasi lazim digunakan untuk satu tingkat indentasi. Jumlah spasi dalam satu blok harus konsisten.
4. **Huruf besar dan kecil:** Python membedakan huruf besar dan kecil. `nama` dan `Nama` dianggap sebagai nama yang berbeda.
5. **Tanda titik dua:** pernyataan seperti `if`, `for`, `while`, dan definisi fungsi diikuti tanda titik dua (`:`) sebelum blok kode.
6. **Tanda kutip:** teks atau string ditulis menggunakan tanda kutip tunggal atau ganda.

## Example

Berikut lima potongan kode untuk memperlihatkan penerapan konsep **Python Syntax (Sintaks Python)**.

### Contoh 1 — Menjalankan perintah print

```python
print("Belajar sintaks Python")
```

**Penjelasan:** `print()` merupakan perintah untuk menampilkan informasi. Teks harus ditulis di dalam tanda kutip.

**Output:**
```text
Belajar sintaks Python
```

### Contoh 2 — Menggunakan indentasi pada if

```python
nilai = 90

if nilai > 75:
    print("Nilai memenuhi syarat")
```

**Penjelasan:** Baris `print()` diberi indentasi karena termasuk ke dalam blok `if`. Jika indentasi dihilangkan, Python akan menghasilkan kesalahan.

**Output:**
```text
Nilai memenuhi syarat
```

### Contoh 3 — Menggunakan indentasi yang konsisten

```python
angka = 8

if angka > 0:
    print("Angka positif")
    print("Angka lebih besar dari nol")
```

**Penjelasan:** Kedua perintah `print()` memiliki tingkat indentasi yang sama. Keduanya menjadi bagian dari blok `if`.

**Output:**
```text
Angka positif
Angka lebih besar dari nol
```

### Contoh 4 — Python membedakan huruf besar dan kecil

```python
nama = "Aziz"
Nama = "Budi"

print(nama)
print(Nama)
```

**Penjelasan:** `nama` dan `Nama` merupakan dua variabel berbeda karena huruf awalnya berbeda kapitalisasi.

**Output:**
```text
Aziz
Budi
```

### Contoh 5 — Menggunakan sintaks kondisi dan blok kode

```python
umur = 19

if umur >= 17:
    print("Sudah memenuhi batas usia")
else:
    print("Belum memenuhi batas usia")
```

**Penjelasan:** Tanda titik dua digunakan setelah `if` dan `else`. Isi masing-masing blok ditulis dengan indentasi.

**Output:**
```text
Sudah memenuhi batas usia
```

## Security and Privacy

Sintaks Python adalah aturan penulisan kode agar dapat dibaca dan dijalankan oleh interpreter. Python menggunakan indentasi untuk menandai blok kode dan membedakan huruf besar serta huruf kecil pada nama identifier.

## Technical Summary

Penulisan Python memperhatikan indentasi, titik dua `:` setelah pernyataan pembuka blok seperti `if`, `for`, dan `while`, serta penggunaan tanda kurung pada pemanggilan fungsi. Komentar satu baris diawali tanda `#`.

## Specifications

- Bahasa: Python 3
- Indentasi: digunakan untuk membentuk blok kode; umumnya empat spasi.
- Komentar: diawali `#`.
- Case-sensitive: huruf besar dan kecil dibedakan.
- Ekstensi file: `.py`.

## Compatibility

| Lingkungan / Teknologi | Status Kompatibilitas | Catatan |
|---|---|---|
| Python 3 (Windows, macOS, Linux) | Didukung | Sintaks dasar konsisten antar-OS |
| Editor & IDE | Didukung | Harus menjaga konsistensi indentasi |
| Fitur lintas versi | Bergantung versi | Sesuaikan dengan dukungan versi Python |

## Reference

W3Schools. (n.d.). *Python syntax*. https://www.w3schools.com/python/python_syntax.asp  
W3Schools. (n.d.). *Python tutorial*. https://www.w3schools.com/python/default.asp