# PIP

PIP adalah pengelola *package* Python. *Package* berisi kumpulan module yang siap dipasang. Python 3.4 ke atas umumnya sudah menyertakan PIP.

Perintah di bawah diketik di **terminal / command prompt**, bukan di dalam kode Python.

| Keperluan | Perintah |
|---|---|
| Cek versi | `pip --version` |
| Pasang package | `pip install camelcase` |
| Hapus package | `pip uninstall camelcase` |
| Lihat yang terpasang | `pip list` |

Saat menghapus, PIP minta konfirmasi. Ketik `y` untuk lanjut.

Daftar package bisa dicari di https://pypi.org

## Memakai package
```text
import camelcase

c = camelcase.CamelCase()
print(c.hump("halo dunia"))  # Halo Dunia
```

Kalau PIP belum ada, lihat panduan di https://pip.pypa.io
