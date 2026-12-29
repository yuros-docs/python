| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python SQLite - Insert |
| Group | Python |
| Sorts | 4 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python SQLite - Select from W3Schools website page. |

## General
Pernyataan SELECT digunakan untuk membaca data dari sebuah tabel database SQLite. 

Gunakan SELECT * untuk mengambil seluruh kolom dalam tabel. Jika hanya membutuhkan kolom tertentu, tuliskan nama kolom yang ingin diambil. 

Hasil dari pernyataan SELECT dapat dibaca menggunakan metode fetchall() atau fetchone(). 

- fetchall() mengembalikan seluruh baris hasil sebagai sebuah list.
- Setiap baris merupakan tuple yang berisi nilai sesuai urutan kolom.
- fetchone() mengambil satu baris pertama dari hasil pencarian.
- Jika tidak ada baris yang tersedia, fetchone() mengembalikan None.

## Attribute
- SELECT: Pernyataan SQL untuk mengambil data dari tabel.
- SELECT* : Mengambil seluruh kolom dari tabel.
- Column Names: Nama kolom yang ditentukan untuk mengambil data tertentu.
- fetchall(): Mengambil seluruh baris hasil query dalam bentuk list berisi tuple.
- fetchone(): Mengambil satu baris berikutnya dari hasil query.
- for Loop: Digunakan untuk membaca dan menampilkan hasil query satu baris demi satu baris.
- Tuple Unpacking: Memisahkan nilai dalam sebuah baris ke beberapa variabel.
- COUNT(*): Fungsi SQL untuk menghitung jumlah baris dalam tabel.
  
## Example

###  code snipet 1 - Mengambil seluruh baris
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players VALUES
  ('Andi', 120),
  ('Budi', 95),
  ('Citra', 150)
""")

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
[('Andi', 120), ('Budi', 95), ('Citra', 150)]
```
**Penjelasan:** Perintah SELECT * mengambil seluruh kolom dan baris dari tabel players. Metode fetchall() mengembalikan semua hasil dalam bentuk list berisi tuple.

###  code snipet 2 - Menampilkan baris dengan perulangan
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players VALUES
  ('Andi', 120),
  ('Budi', 95),
  ('Citra', 150)
""")

con.commit()

cur.execute("SELECT * FROM players")

for row in cur.fetchall():
  print(row)
```
**Output:**
```
('Andi', 120)
('Budi', 95)
('Citra', 150)
```
**Penjelasan:** Perulangan for digunakan untuk menampilkan setiap baris hasil query secara terpisah.

###  code snipet 3 - Menggunakan nilai dalam baris
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players VALUES
  ('Andi', 120),
  ('Budi', 95),
  ('Citra', 150)
""")

con.commit()

cur.execute("SELECT * FROM players")

for name, score in cur.fetchall():
  print(name, "has", score, "points")
```
**Output:**
```
Andi has 120 points
Budi has 95 points
Citra has 150 points
```
**Penjelasan:** Setiap baris memiliki dua nilai, yaitu nama dan skor. Keduanya dapat dipisahkan ke dalam variabel name dan score menggunakan tuple unpacking.

###  code snipet 4 - Mengambil kolom tertentu
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players VALUES
  ('Andi', 120),
  ('Budi', 95),
  ('Citra', 150)
""")

con.commit()

cur.execute("SELECT name FROM players")

for row in cur.fetchall():
  print(row[0])
```
**Output:**
```
Andi
Budi
Citra
```
**Penjelasan:** Perintah SELECT name hanya mengambil kolom name. Setiap hasil tetap berbentuk tuple, sehingga row[0] digunakan untuk mengambil nilai nama.

###  code snipet 5 - Mengambil satu baris dan menghitung jumlah baris
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players VALUES
  ('Andi', 120),
  ('Budi', 95),
  ('Citra', 150)
""")

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchone())

cur.execute("SELECT COUNT(*) FROM players")
count = cur.fetchone()[0]
print(count)
```
**Output:**
```
('Andi', 120)
3
```
**Penjelasan:** fetchone() mengambil satu baris pertama dari hasil query. Kemudian, COUNT(*) menghitung jumlah baris dalam tabel. Nilai hasil perhitungan diambil menggunakan fetchone()[0].

## Security and Privacy

Tidak ada.

## Technical Summary
- SELECT * FROM players mengambil seluruh kolom dan baris dari tabel.
- fetchall() mengambil seluruh hasil query dalam bentuk list.
- fetchone() mengambil satu baris hasil query.
- Perulangan for dapat digunakan untuk membaca setiap baris.
- Tuple unpacking memisahkan nilai baris ke dalam beberapa variabel.
- SELECT name FROM players mengambil kolom tertentu.
- row[0] mengambil nilai pertama dari sebuah tuple.
- COUNT(*) menghitung jumlah baris.
- fetchone()[0] mengambil nilai hasil perhitungan jumlah baris.


## Spesifications

- Menggunakan pernyataan SQL SELECT.
- Mendukung pengambilan seluruh kolom maupun kolom tertentu.
- Mendukung pembacaan hasil menggunakan fetchall() dan fetchone().
- Hasil query dapat diproses menggunakan perulangan.
- Mendukung penghitungan baris menggunakan COUNT(*).

## Compability

Materi ini menggunakan modul sqlite3 bawaan Python. Contoh kode memanfaatkan cursor, pernyataan SQL, list, tuple, perulangan for, dan metode pengambilan hasil query.

## Reference

- W3Schools - SQLite Select
  https://www.w3schools.com/python/python_sqlite_select.asp
  
- Python sqlite3 Module Reference
  https://www.w3schools.com/python/python_sqlite_select.asp