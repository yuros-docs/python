| Field | Value |
|---|---|
| date | 2026-12-27 |
| title | Python Syntax — Statements (Pernyataan) |
| group | Python |
| sorts | 4 |
| terms | programming |
| owner | Muhammad Abdul Aziz |
| description | Dokumentasi materi Python Syntax — Statements (Pernyataan), mencakup pengertian, konsep utama, atribut penting, dan contoh penerapan dalam Python. |

---

## General

Statement adalah instruksi yang dieksekusi oleh interpreter Python, baik berupa pernyataan tunggal (seperti assignment atau pemanggilan fungsi) maupun pernyataan majemuk (seperti `if`).

| Aspek | Keterangan |
|---|---|
| Bentuk | Simple statement & compound statement |
| Pemisah standar | Baris baru |
| Pemisah opsional sebaris | Titik koma (`;`, tidak disarankan untuk keterbacaan) |

## Attribute

Jenis dan aturan pernyataan

1. **Single statement:** satu instruksi yang ditulis dalam satu baris.
2. **Multiple statements:** beberapa instruksi yang ditulis pada baris berbeda dan dijalankan secara berurutan.
3. **Urutan eksekusi:** Python menjalankan pernyataan dari atas ke bawah, kecuali terdapat kondisi, perulangan, atau pemanggilan fungsi yang mengubah alur.
4. **Titik koma:** dapat digunakan untuk memisahkan beberapa pernyataan dalam satu baris, tetapi tidak disarankan karena mengurangi keterbacaan.
5. **Kesalahan penulisan:** dua pernyataan tidak dapat ditempel begitu saja dalam satu baris tanpa pemisah yang benar.

## Example

Berikut lima potongan kode untuk memperlihatkan penerapan konsep **Python Syntax — Statements (Pernyataan)**.

### Contoh 1 — Satu pernyataan

```python
print("Python menyenangkan!")
```

**Penjelasan:** Program hanya memiliki satu statement, yaitu perintah untuk menampilkan teks.

**Output:**
```text
Python menyenangkan!
```

### Contoh 2 — Beberapa pernyataan

```python
print("Selamat pagi")
print("Saya belajar Python")
print("Semoga berhasil")
```

**Penjelasan:** Program terdiri dari tiga statement. Python menjalankannya sesuai urutan penulisan, dari baris pertama sampai ketiga.

**Output:**
```text
Selamat pagi
Saya belajar Python
Semoga berhasil
```

### Contoh 3 — Pernyataan penugasan dan output

```python
nama = "Aziz"
umur = 20
print(nama)
print(umur)
```

**Penjelasan:** Baris pertama dan kedua merupakan statement penugasan nilai ke variabel. Dua baris berikutnya menampilkan nilai tersebut.

**Output:**
```text
Aziz
20
```

### Contoh 4 — Beberapa statement dalam satu baris dengan titik koma

```python
x = 5; y = 3; print(x + y)
```

**Penjelasan:** Titik koma dapat memisahkan beberapa statement pada satu baris. Walaupun diperbolehkan, cara ini sebaiknya tidak terlalu sering digunakan karena kode lebih sulit dibaca.

**Output:**
```text
8
```

### Contoh 5 — Pernyataan kondisi yang berisi beberapa instruksi

```python
nilai = 88

if nilai >= 75:
    print("Selamat, kamu lulus!")
    print("Pertahankan prestasimu.")
else:
    print("Kamu perlu belajar lagi.")
```

**Penjelasan:** Program memeriksa nilai. Jika nilai minimal 75, dua statement di dalam blok `if` dijalankan. Jika tidak, statement pada blok `else` dijalankan.

**Output:**
```text
Selamat, kamu lulus!
Pertahankan prestasimu.
```

## Security and Privacy

Statement atau pernyataan adalah instruksi yang dijalankan oleh Python. Sebuah program tersusun dari satu atau lebih statement, misalnya assignment, pemanggilan fungsi, dan pernyataan kondisi.

## Technical Summary

Statement dapat ditulis dalam satu baris atau beberapa baris. Umumnya satu statement ditulis per baris. Beberapa statement dapat dipisahkan dengan titik koma, tetapi penulisan terpisah per baris lebih mudah dibaca. Statement majemuk seperti `if` memiliki header yang diakhiri titik dua dan diikuti blok berindentasi.

## Specifications

- Bahasa: Python 3
- Bentuk: simple statement dan compound statement.
- Pemisah umum: baris baru.
- Pemisah opsional dalam satu baris: titik koma `;`.
- Blok statement: ditandai dengan indentasi.

## Compatibility

| Lingkungan / Teknologi | Status Kompatibilitas | Catatan |
|---|---|---|
| Interpreter Python 3 (Windows, macOS, Linux) | Didukung | Menjalankan statement standar secara konsisten |
| Editor & IDE | Didukung | Indentasi dan struktur blok harus terjaga |
| Fitur sintaks spesifik | Bergantung versi | Sesuaikan dengan versi Python yang dipakai |

## Reference

W3Schools. (n.d.). *Python syntax — statements*. https://www.w3schools.com/python/python_statements.asp  
W3Schools. (n.d.). *Python tutorial*. https://www.w3schools.com/python/default.asp