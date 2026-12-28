# RegEx (Regular Expression)

RegEx adalah pola untuk mencari atau mencocokkan teks. Module-nya bernama `re`.

## Empat fungsi utama
```python
import re
teks = "Hujan turun di Bogor"

print(re.findall("u", teks))       # semua yang cocok, dalam list
print(re.search(r"\s", teks))      # kecocokan pertama (Match object) atau None
print(re.split(r"\s", teks))       # potong teks di tiap spasi
print(re.sub(r"\s", "-", teks))    # ganti spasi dengan "-"
print(re.split(r"\s", teks, maxsplit=1))  # potong sekali saja
print(re.sub(r"\s", "-", teks, count=2))  # ganti dua kali saja
```

## Metacharacter (karakter khusus)
| Simbol | Arti | Contoh |
|---|---|---|
| `[]` | Salah satu dari kumpulan | `[a-m]` |
| `\` | Urutan khusus / meloloskan karakter | `\d` |
| `.` | Karakter apa saja kecuali baris baru | `h..lo` |
| `^` | Diawali dengan | `^Halo` |
| `$` | Diakhiri dengan | `dunia$` |
| `*` | 0 kali atau lebih | `he.*o` |
| `+` | 1 kali atau lebih | `he.+o` |
| `?` | 0 atau 1 kali | `he.?o` |
| `{}` | Tepat sekian kali | `he.{2}o` |
| `\|` | Atau | `kopi\|teh` |
| `()` | Mengelompokkan | `(ab)+` |

## Flags (pengaturan tambahan)
| Flag | Singkatan | Fungsi |
|---|---|---|
| `re.ASCII` | `re.A` | Hanya cocokkan karakter ASCII |
| `re.DEBUG` | - | Tampilkan info debug |
| `re.DOTALL` | `re.S` | `.` ikut mencocokkan baris baru |
| `re.IGNORECASE` | `re.I` | Huruf besar/kecil dianggap sama |
| `re.MULTILINE` | `re.M` | `^` dan `$` berlaku per baris |
| `re.NOFLAG` | - | Tanpa flag |
| `re.UNICODE` | `re.U` | Cocokkan Unicode (sudah bawaan) |
| `re.VERBOSE` | `re.X` | Pola boleh diberi spasi dan komentar |

## Urutan khusus
| Kode | Cocok dengan |
|---|---|
| `\A` | Awal teks |
| `\b` | Batas awal/akhir kata |
| `\B` | Bukan di batas kata |
| `\d` / `\D` | Angka / bukan angka |
| `\s` / `\S` | Spasi / bukan spasi |
| `\w` / `\W` | Huruf, angka, `_` / selain itu |
| `\Z` | Akhir teks |

## Set
| Pola | Arti |
|---|---|
| `[arn]` | a, r, atau n |
| `[a-n]` | huruf kecil a sampai n |
| `[^arn]` | selain a, r, n |
| `[0123]` | 0, 1, 2, atau 3 |
| `[0-9]` | satu angka |
| `[0-5][0-9]` | 00 sampai 59 |
| `[a-zA-Z]` | huruf apa saja |
| `[+]` | tanda + biasa (di dalam set tidak khusus) |

## Match object
```python
import re
m = re.search(r"\bB\w+", "Hujan turun di Bogor")
print(m.span())   # (15, 20) -> posisi awal dan akhir
print(m.string)   # teks asli
print(m.group())  # Bogor
```
Kalau tidak ada yang cocok, hasilnya `None`, jadi cek dulu sebelum pakai `.group()`.
