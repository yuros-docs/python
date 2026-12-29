| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python DSA - Radix Sort |
| Group | Python |
| Sorts | 19 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python DSA - Radix Sort on W3Schools website page. |

## General
Radix Sort adalah algoritma pengurutan yang mengurutkan data berdasarkan digit demi digit, dimulai dari digit paling kanan atau least significant digit. 

Dalam sistem desimal, Radix Sort menggunakan 10 kelompok (buckets) yang mewakili angka 0 sampai 9. Setiap nilai ditempatkan ke kelompok sesuai digit yang sedang diproses, kemudian dikembalikan ke daftar sebelum berpindah ke digit berikutnya. 

**Cara kerja:** 
1. Mulai dari digit paling kanan.
2. Tempatkan setiap nilai ke kelompok yang sesuai dengan digit yang sedang diproses.
3. Kembalikan nilai dari kelompok ke daftar dengan urutan yang tetap stabil.
4. Pindah ke digit berikutnya.
5. Ulangi sampai seluruh digit dari nilai terbesar selesai diproses.

## Attribute
- Radix: Basis bilangan yang digunakan dalam pengelompokan. Sistem desimal menggunakan radix 10.
- Least Significant Digit: Digit paling kanan yang diproses pertama kali.
- Buckets: Sepuluh kelompok untuk menampung nilai berdasarkan digit yang sedang diproses.
- Stable Sorting: Mempertahankan urutan relatif nilai yang memiliki digit sama pada proses pengelompokan.
- Non-negative Integers: Implementasi ini hanya bekerja dengan bilangan bulat non-negatif.

## Example

###  code snipet 1 - Mengurutkan angka
```
mylist = [170, 45, 75, 90, 802, 24, 2, 66] 

radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1 

while maxVal // exp > 0:
  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10 
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
    val = bucket.pop()
    mylist.append(val) 
  exp *= 10

print(mylist)
```
**Output:**
```
[2, 24, 45, 66, 75, 90, 170, 802] 
```
**Penjelasan:** Program mengurutkan angka berdasarkan digit satuan, puluhan, dan ratusan sampak seluruh digit selesai diproses.
    
###  code snipet 2 - Mengurutkan Nomor Peserta
```
mylist = [108, 103, 105, 101, 104, 102]  

radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1 

while maxVal // exp > 0:
  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10 
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
    val = bucket.pop()
    mylist.append(val) 
  exp *= 10

print(mylist)
```
**Output:**
```
[101, 102, 103, 104, 105, 108]  
```
**Penjelasan:** Nomor peserta diurutkan berdasarkan digit satuan, puluhan dan ratusan menggunakan kelompok radix. 

###  code snipet 3 - Mengurutkan Nilai Siswa
```
mylist = [85, 70, 95, 60, 80, 75, 90] 

radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1 

while maxVal // exp > 0:
  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10 
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
    val = bucket.pop()
    mylist.append(val) 
  exp *= 10

print(mylist)
```
**Output:**
```
[60, 70, 75, 80, 85, 90, 95]
```
**Penjelasan:** Program mengurutkan nilak siswa dari yang terkecil hingga terbesar dengan memproses digit setiap nilai. 

###  code snipet 4 - Mengurutkan Harga Barang
```
mylist = [250, 100, 500, 150, 300, 200] 

radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1 

while maxVal // exp > 0:
  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10 
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
    val = bucket.pop()
    mylist.append(val) 
  exp *= 10

print(mylist)
```
**Output:**
```
[100, 150, 200, 250, 300, 500] 
```
**Penjelasan:** Angka pada contoh mewakili harga barang dalam satuan ratusan. Program mengurutkannya dari nilai terkecil hingga terbesar.

###  code snipet 5 - Mengurutkan Jumlah Stok
```
mylist = [450, 200, 600, 100, 350, 150] 

radixArray = [[], [], [], [], [], [], [], [], [], []]
maxVal = max(mylist)
exp = 1 

while maxVal // exp > 0:
  while len(mylist) > 0:
    val = mylist.pop()
    radixIndex = (val // exp) % 10 
    radixArray[radixIndex].append(val)

  for bucket in radixArray:
    while len(bucket) > 0:
    val = bucket.pop()
    mylist.append(val) 
  exp *= 10

print(mylist)
```
**Output:**
```
[100, 150, 200, 350, 450, 600] 
```
**Penjelasan:** Program mengurutkan jumlah stok barang berdasarkan digitnya sampai seluruh angka tersusun dari terkecil hingga terbesar.

## Security and Privacy

Tidak ada.

## Technical Summary
Radix Sort menggunakan daftar dua dimensi bernama radixArray untuk menampung nilai berdasarkan digit yang sedang diproses. 

- maxVal = max(mylist) mencari nilai terbesar dalam daftar.
- exp = 1 menentukan posisi digit yang sedang diproses.
- val // exp digunakan untuk mengambil bagian angka sesuai posisi digit.
- (val // exp) % 10 menentukan kelompok berdasarkan digit tersebut.
- pop() mengambil nilai dari daftar atau kelompok.
- append() memasukkan nilai ke kelompok atau mengembalikannya ke daftar.
- exp *= 10 memindahkan proses ke digit berikutnya.

Radix Sort harus mempertahankan kestabilan pengurutan agar hasil dari digit sebelumnya tidak rusak ketika memproses digit berikutnya. 

**Time Complexity:** O(n × k), dengan: 
- n = jumlah nilai yang diurutkan.
- k = jumlah digit pada nilai terbesar.


## Spesifications

- Menggunakan list Python sebagai tempat penyimpanan data.
- Menggunakan 10 kelompok untuk digit 0 sampai 9.
- Memulai pengurutan dari digit paling kanan.
- Memproses setiap digit secara berurutan.
- Membutuhkan pengurutan yang stabil.
- Hanya mendukung bilangan bulat non-negatif pada implementasi ini.

## Compability

Dapat digunakan pada Python yang mendukung list, perulangan while dan for, fungsi max(), serta metode list pop() dan append().

## Reference

1. W3Schools - Radix Sort with Python
   https://www.w3schools.com/python/python_dsa_radixsort.asp
   