| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python SQLite - Where |
| Group | Python |
| Sorts | 5 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python SQLite - Where on W3Schools page. |

## General
Pernyataan WHERE digunakan untuk memilih baris data yang sesuai dengan kondisi tertentu. Dengan menggunakan WHERE, kita dapat mengambil data tertentu tanpa harus menampilkan seluruh isi tabel. 

Kondisi dapat menggunakan operator perbandingan seperti =, !=, >, <, >=, dan <=. 

Selain itu, WHERE juga dapat digunakan bersama AND, OR, dan LIKE untuk membuat penyaringan data yang lebih spesifik.

## Attribute
- WHERE: Klausa SQL untuk menyaring baris berdasarkan kondisi tertentu.
- Comparison Operators: Operator untuk membandingkan nilai, seperti =, !=, >, <, >=, dan <=.
- Text Values: Nilai teks dalam kondisi SQL ditulis menggunakan tanda petik tunggal.
- Placeholders (?): Tanda tanya yang digunakan untuk memasukkan nilai dari variabel Python ke dalam query.
- AND: Menggabungkan kondisi yang semuanya harus terpenuhi.
- OR: Menggabungkan kondisi yang salah satunya sudah cukup terpenuhi.
- LIKE: Operator untuk mencari teks berdasarkan pola tertentu.
- Wildcard (%): Simbol pada LIKE yang mewakili sejumlah karakter, termasuk tidak ada karakter.

## Example

###  code snipet 1 - Menyaring data berdasarkan angka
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
  ('Citra', 150),
  ('Dina', 80)
""")

con.commit()

cur.execute("""
  SELECT * FROM players
  WHERE score > 100
""")

for row in cur.fetchall():
  print(row)
```
**Output:**
```
('Andi', 120)
('Citra', 150)
```
**Penjelasan:** Kondisi score > 100 hanya mengambil pemain yang memiliki skor lebih dari 100.

###  code snipet 2 - Memyaring data berdasarkan teks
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
  ('Citra', 150),
  ('Dina', 80)
""")

con.commit()

cur.execute("""
  SELECT * FROM players
  WHERE name = 'Citra'
""")

print(cur.fetchall())
```
**Output:**
```
[('Citra', 150)]
```
**Penjelasan:** Kondisi name = 'Citra' digunakan untuk mengambil baris pemain yang memiliki nama Citra. Nilai teks ditulis menggunakan tanda petik tunggal.

###  code snipet 3 - Menggunakan nilai dari variabel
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
  ('Citra', 150),
  ('Dina', 80)
""")

con.commit()

name = "Budi"

cur.execute(
  "SELECT * FROM players WHERE name = ?",
  (name,)
)

print(cur.fetchall())
```
**Output:**
```
[('Budi', 95)]
```
**Penjelasan:** Variabel name digunakan sebagai nilai kondisi. Tanda ? berfungsi sebagai placeholder. Nilai diberikan dalam bentuk tuple (name,). Koma diperlukan karena tuple hanya memiliki satu nilai.

###  code snipet 4 - Menggunakan AND dan OR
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
  ('Citra', 150),
  ('Dina', 80),
  ('Eka', 110)
""")

con.commit()

cur.execute("""
  SELECT * FROM players
  WHERE score > 90 AND score < 130
""")

for row in cur.fetchall():
  print(row)

cur.execute("""
  SELECT * FROM players
  WHERE score < 90 OR score > 140
""")

for row in cur.fetchall():
  print(row)
```
**Output:**
```
('Andi', 120)
('Budi', 95)
('Eka', 110)
('Dina', 80)
('Citra', 150)
```
**Penjelasan:** Kondisi pertama menggunakan AND untuk mengambil skor yang lebih dari 90 sekaligus kurang dari 130. Kondisi kedua menggunakan OR untuk mengambil skor yang kurang dari 90 atau lebih dari 140.

###  code snipet 5 - Mencari teks menggunakan LIKE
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
  ('Citra', 150),
  ('Dina', 80),
  ('Lina', 110)
""")

con.commit()

cur.execute("""
  SELECT * FROM players
  WHERE name LIKE 'L%'
""")

for row in cur.fetchall():
  print(row)
```
**Output:**
```
('Lina', 110)
```
**Penjelasan:** Operator LIKE digunakan untuk mencari teks berdasarkan pola. Pola 'L%' mengambil nama yang diawali huruf L. Simbol % mewakili sejumlah karakter setelah huruf tersebut.

## Security and Privacy

Halaman W3Schools membahas penggunaan placeholders untuk memasukkan nilai dari variabel ke dalam query.

- Gunakan tanda ? sebagai placeholder ketika nilai kondisi berasal dari variabel Python.
- Berikan nilai dalam bentuk tuple.
- Jika hanya ada satu nilai, gunakan koma seperti (name,).
- Hindari memasukkan nilai variabel secara langsung ke dalam teks SQL karena dapat menimbulkan risiko SQL injection.

## Technical Summary
- WHERE digunakan untuk menyaring baris berdasarkan kondisi.
- Operator = memeriksa kesamaan nilai.
- Operator != memeriksa ketidaksamaan nilai.
- Operator >, <, >=, dan <= digunakan untuk membandingkan angka.
- Nilai teks ditulis menggunakan tanda petik tunggal.
- Placeholder ? digunakan untuk memasukkan nilai dari variabel.
- AND mengharuskan kedua kondisi terpenuhi.
- OR mengharuskan salah satu kondisi terpenuhi.
- LIKE digunakan untuk mencari teks berdasarkan pola.
- Simbol % mewakili sejumlah karakter.
- Pada SQLite, LIKE tidak membedakan huruf besar dan kecil untuk huruf bahasa Inggris.

## Spesifications

- Menggunakan klausa SQL WHERE.
- Mendukung penyaringan berdasarkan angka maupun teks.
- Mendukung operator perbandingan.
- Mendukung kombinasi kondisi menggunakan AND dan OR.
- Mendukung pencarian pola teks menggunakan LIKE.
- Mendukung nilai kondisi dari variabel Python melalui placeholders.

## Compability

Materi ini menggunakan modul sqlite3 bawaan Python dan pernyataan SQL SQLite. Contoh kode memanfaatkan cursor, execute(), fetchall(), variabel Python, serta operator kondisi SQL.

## Reference

- W3Schools - Python SQLite Where
  https://www.w3schools.com/python/python_sqlite_where.asp
- Python sqlite3 Module Reference
  https://docs.python.org/3/library/sqlite3.html