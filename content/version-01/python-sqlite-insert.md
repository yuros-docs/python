| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python SQLite - Insert |
| Group | Python |
| Sorts | 3 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python SQLite - Insert from W3Schools website page. |

## General
Pernyataan INSERT INTO digunakan untuk menambahkan baris atau data baru ke dalam tabel database SQLite.

Nilai yang dimasukkan harus mengikuti urutan kolom dalam tabel. Setelah menambahkan, memperbarui, atau menghapus data, gunakan con.commit() untuk menyimpan perubahan. 

Data dapat dimasukkan satu per satu, beberapa baris sekaligus, atau melalui variabel Python.

## Attribute
- INSERT INTO: Pernyataan SQL untuk menambahkan data baru ke dalam tabel.
- VALUES: Menentukan nilai yang akan dimasukkan ke dalam kolom tabel.
- con.commit(): Menyimpan perubahan yang dilakukan pada database.
- Multiple Rows: Memasukkan beberapa baris data menggunakan satu pernyataan INSERT INTO.
- Variables: Menggunakan variabel Python sebagai sumber nilai yang akan dimasukkan.
- Placeholders (?): Tanda tanya yang digunakan untuk memisahkan nilai dari pernyataan SQL.
- executemany(): Menjalankan pernyataan SQL untuk setiap tuple dalam sebuah daftar.
- Column Names: Nama kolom yang ditentukan ketika hanya kolom tertentu yang akan diisi.
- lastrowid: Properti cursor untuk mendapatkan ID dari baris terakhir yang dimasukkan.

## Example

###  code snipet 1 - Memasukkan Satu Baris
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

cur.execute("""
  INSERT INTO players
  VALUES ('Andi', 120)
""")

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
[('Andi', 120)]
```
**Penjelasan:** Perintah INSERT INTO menambahkan satu baris data ke tabel players. Perintah con.commit() menyimpan perubahan tersebut.

###  code snipet 2 - Memasukkan Beberapa Baris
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
**Penjelasan:** Beberapa baris dapat dimasukkan menggunakan satu pernyataan INSERT INTO. Setiap kumpulan nilai dipisahkan dengan tanda koma.

###  code snipet 3 - Memasukkan Nilai dari variabel
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

name = "Citra"
score = 95

cur.execute(
  "INSERT INTO players VALUES (?, ?)",
  (name, score)
)

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
[('Citra', 95)] 
```
**Penjelasan:** Nilai berasal dari variabel Python. Tanda ? digunakan sebagai placeholder, sedangkan nilai variabel diberikan melalui tuple (name, score).

###  code snipet 4 - Memasukkan data menggunakan executemany()
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players
  (name TEXT, score INTEGER)
""")

players = [
  ("Andi", 120),
  ("Budi", 95),
  ("Citra", 150)
]

cur.executemany(
  "INSERT INTO players VALUES (?, ?)",
  players
)

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
[('Andi', 120), ('Budi', 95), ('Citra', 150)]
```
**Penjelasan:** Metode executemany() digunakan untuk memasukkan data dari daftar tuple. Pernyataan SQL dijalankan untuk setiap tuple dalam daftar tersebut.

###  code snipet 5 - Memasukkan Data dan Mendapatkan ID
```
import sqlite3

con = sqlite3.connect(":memory:")
cur = con.cursor()

cur.execute("""
  CREATE TABLE players (
    id INTEGER PRIMARY KEY,
    name TEXT,
    score INTEGER
  )
""")

sql = """
  INSERT INTO players (name, score)
  VALUES (?, ?)
"""

cur.execute(sql, ("Andi", 120))
print(cur.lastrowid)

cur.execute(sql, ("Budi", 95))
print(cur.lastrowid)

con.commit()

cur.execute("SELECT * FROM players")
print(cur.fetchall())
```
**Output:**
```
1
2
[(1, 'Andi', 120), (2, 'Budi', 95)]
```
**Penjelasan:** 

## Security and Privacy

Halaman W3Schools membahas keamanan ketika memasukkan nilai dari variabel ke dalam SQL. 

- Gunakan placeholders ? untuk memasukkan nilai dari variabel.
- Hindari memasukkan nilai langsung ke dalam teks SQL menggunakan f-string.
- Memasukkan nilai secara langsung dapat menyebabkan kesalahan ketika nilai mengandung tanda kutip dan membuka risiko SQL injection.
- Penggunaan placeholders memisahkan nilai dari pernyataan SQL sehingga membantu mencegah SQL injection.

## Technical Summary
- INSERT INTO digunakan untuk menambahkan data ke tabel.
- VALUES menentukan nilai yang akan dimasukkan.
- con.commit() menyimpan perubahan pada database.
- Beberapa baris dapat dimasukkan sekaligus dengan memisahkan kumpulan nilai menggunakan koma.
- Placeholders ? digunakan bersama tuple untuk memasukkan nilai dari variabel.
- executemany() digunakan untuk memasukkan data dari daftar tuple.
- Nama kolom dapat ditentukan secara khusus ketika tabel memiliki kolom id.
- cur.lastrowid memberikan ID dari baris terakhir yang dimasukkan.

## Spesifications

- Menggunakan pernyataan SQL INSERT INTO.
- Mendukung pemasukan satu maupun beberapa baris data.
- Mendukung nilai dari variabel Python.
- Menggunakan placeholders ? untuk parameter.
- Mendukung metode executemany().
- Memerlukan con.commit() untuk menyimpan perubahan.

## Compability

Materi ini menggunakan modul sqlite3 bawaan Python. Contoh kode menggunakan koneksi database, cursor, pernyataan SQL, tuple, list, dan metode executemany().

## Reference

- W3Schools - Python SQLite Insert
  https://www.w3schools.com/python/python_sqlite_insert.asp

- Python sqlite3 Module Reference
  https://docs.python.org/3/library/sqlite3.html