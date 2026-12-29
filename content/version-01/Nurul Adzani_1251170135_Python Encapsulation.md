---
date: 2026-12-27T14:00:00+07:00
title: "Python Encapsulation"
group: "Python"
sorts: 155
terms: "Programing"
owner: Nurul Adzani
description: "Encapsulation adalah melindungi data di dalam class dengan properti private, getter, dan setter."
---

## General

**Encapsulation** adalah tentang melindungi data di dalam class. Data (properti) dan method disimpan bersama dalam satu class, sementara akses dari luar class dikontrol. Ini mencegah perubahan data yang tidak disengaja dan menyembunyikan detail cara kerja class.

- **Private property:** diawali dua underscore (`__`), tidak bisa diakses langsung dari luar class.
- **Getter** untuk mengambil nilai private, **setter** untuk mengubahnya (bisa disertai validasi).
- **Protected property:** diawali satu underscore (`_`). Ini hanya konvensi, Python tidak melarang aksesnya.
- **Private method:** method dengan awalan `__` hanya bisa dipanggil dari dalam class.
- **Name mangling:** cara Python menerapkan private. `__age` diubah otomatis menjadi `_NamaClass__age`.

## Attribute

| Atribut | Keterangan |
|---|---|
| Sumber materi | W3Schools |
| Bahasa pemrograman | Python 3 |
| Prasyarat | class, objek, `__init__`, method |
| Jenis | Materi konsep OOP |
| Keyword/sintaks | `__nama` (private), `_nama` (protected), getter, setter |
| Manfaat | proteksi data, validasi, fleksibilitas, kontrol akses |

## Example

### code snipet 1

**Private property**

```python
class Akun:
  def __init__(self, pemilik, saldo):
    self.pemilik = pemilik
    self.__saldo = saldo

a1 = Akun("Budi", 100000)
print(a1.pemilik)
print(a1.__saldo)
```

Output:

```
Budi
AttributeError: 'Akun' object has no attribute '__saldo'
```

`__saldo` private, jadi tidak bisa diakses langsung dari luar class. Pesan error dapat sedikit berbeda tergantung versi Python.

### code snipet 2

**Getter**

```python
class Akun:
  def __init__(self, pemilik, saldo):
    self.pemilik = pemilik
    self.__saldo = saldo

  def get_saldo(self):
    return self.__saldo

a1 = Akun("Budi", 100000)
print(a1.get_saldo())
```

Output:

```
100000
```

Data private diambil lewat method getter.

### code snipet 3

**Setter dengan validasi**

```python
class Akun:
  def __init__(self, pemilik, saldo):
    self.pemilik = pemilik
    self.__saldo = saldo

  def get_saldo(self):
    return self.__saldo

  def set_saldo(self, saldo):
    if saldo >= 0:
      self.__saldo = saldo
    else:
      print("Saldo tidak boleh negatif")

a1 = Akun("Budi", 100000)
a1.set_saldo(150000)
print(a1.get_saldo())
a1.set_saldo(-5000)
print(a1.get_saldo())
```

Output:

```
150000
Saldo tidak boleh negatif
150000
```

Setter menolak nilai negatif, jadi saldo tetap 150000.

### code snipet 4

**Protected property**

```python
class Siswa:
  def __init__(self, nama, nis):
    self.nama = nama
    self._nis = nis

s1 = Siswa("Sinta", "12345")
print(s1.nama)
print(s1._nis)
```

Output:

```
Sinta
12345
```

`_nis` masih bisa diakses. Satu underscore hanya konvensi, bukan larangan.

### code snipet 5

**Private method**

```python
class Kalkulator:
  def __init__(self):
    self.hasil = 0

  def __cek(self, angka):
    return angka >= 0

  def tambah(self, angka):
    if self.__cek(angka):
      self.hasil += angka
    else:
      print("Angka tidak valid")

k = Kalkulator()
k.tambah(10)
k.tambah(-3)
k.tambah(5)
print(k.hasil)
```

Output:

```
Angka tidak valid
15
```

`__cek` hanya dipakai di dalam class. Jika dipanggil dari luar (`k.__cek(5)`), akan error.

## Security and Privacy

- Atribut private di Python **bukan mekanisme keamanan yang sebenarnya**. Karena name mangling, `__saldo` masih bisa diakses lewat nama `_Akun__saldo`. Dokumentasi resmi Python menyebut name mangling bertujuan menghindari bentrok nama dengan subclass, bukan menyembunyikan data secara mutlak.
- Jangan mengandalkan atribut private untuk menyimpan data rahasia (password, kunci). Gunakan mekanisme keamanan yang sebenarnya, seperti enkripsi dan hak akses.
- Encapsulation membantu **privasi data** dalam arti mencegah perubahan tidak sengaja dan memaksa data lewat validasi (setter).
- Contoh pada dokumen ini memakai data fiktif.

## Technical Summary

- `self.__nama` ditulis ulang oleh Python menjadi `_NamaClass__nama` (name mangling), sehingga `obj.__nama` dari luar class gagal dengan `AttributeError`.
- Getter dan setter adalah method biasa. Setter dapat memvalidasi nilai sebelum disimpan.
- Satu underscore (`_nama`) tidak mengubah nama atribut, hanya menandai pemakaian internal.
- Method private (`__nama()`) mengikuti aturan name mangling yang sama.

## Spesifications

- Bahasa: Python 3.
- Contoh 1 sengaja berakhir dengan `AttributeError` untuk menunjukkan atribut private tidak bisa diakses langsung.
- Contoh 3 menunjukkan validasi: nilai negatif ditolak dan nilai lama dipertahankan.

## Compability

| Komponen | Dukungan | Keterangan |
|---|---|---|
| Python 3 | Didukung | Sintaks class standar, jalan di semua versi Python 3 |
| Windows, Linux, macOS | Didukung | Tidak bergantung pada sistem operasi |
| Editor (VS Code, IDLE, editor online W3Schools) | Didukung | Hanya butuh interpreter Python |
| Bahasa OOP lain (Java, C++) | Konsep serupa | Konsepnya sama, sintaksnya berbeda |

## Reference

- W3Schools. (2026). *Python encapsulation*. Diakses 27 Desember 2026, dari https://www.w3schools.com/python/python_encapsulation.asp
- Python Software Foundation. (2001). *9. Classes*. Python 3 documentation. Diakses 27 Desember 2026, dari https://docs.python.org/3/tutorial/classes.html
