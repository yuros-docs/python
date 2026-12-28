# Modules

*Module* itu file `.py` berisi kode (fungsi, variabel, class) yang bisa dipakai di file lain. Anggap saja kotak perkakas.

## Bikin module
Simpan sebagai `salam.py`:

```text
def sapa(nama):
    print("Halo, " + nama)

orang = {"nama": "Budi", "umur": 20}
```

## Memakai module
```text
import salam

salam.sapa("Arenda")        # nama_module.nama_fungsi
print(salam.orang["umur"])  # variabel juga bisa diambil
```

## Nama panggilan (alias)
```text
import salam as s
s.sapa("Sinta")
```

## Ambil sebagian saja
```text
from salam import orang
print(orang["nama"])  # tidak perlu tulis "salam."
```

## Module bawaan
Python sudah punya banyak module siap pakai.

```python
import platform
print(platform.system())  # contoh: Windows atau Linux
```

## Melihat isi module
`dir()` menampilkan daftar nama yang ada di dalam module.

```python
import platform
print(dir(platform))
```
