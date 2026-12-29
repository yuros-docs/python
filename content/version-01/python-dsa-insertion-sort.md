| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python DSA - Insertion Sort |
| Group | Python |
| Sorts | 16 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python DSA - Insertion Sort on W3Schools website. |

## General
Insertion Sort adalah algoritma pengurutan yang membagi daftar menjadi dua bagian, yaitu bagian yang sudah terurut dan bagian yang belum terurut. 

Algoritma ini mengambil satu nilai dari bagian yang belum terurut, kemudian memasukkannya ke posisi yang tepat pada bagian yang sudah terurut. Proses tersebut diulang sampai seluruh daftar terurut.

**Cara kerja:** 
1. Anggap nilai pertama sebagai bagian awal yang sudah terurut.
2. Ambil nilai berikutnya dari bagian yang belum terurut.
3. Bandingkan nilai tersebut dengan nilai pada bagian yang sudah terurut.
4. Geser nilai yang lebih besar untuk menyediakan tempat.
5. Masukkan nilai ke posisi yang tepat dan ulangi prosesnya.

## Attribute
- **Sorted Part:** Bagian daftar yang sudah berada dalam urutan yang benar.
- **Unsorted Part:** Bagian daftar yang nilainya belum diurutkan.
- **Current Value:** Nilai yang sedang diproses untuk dimasukkan ke posisi yang tepat.
- **Insertion Process:** Memindahkan nilai ke posisi yang sesuai dengan menggeser nilai lain.
- **Loop:** Menggunakan perulangan luar untuk memilih nilai dan perulangan dalam untuk mencari posisi penyisipannya.
## Example

###  code snipet 1 - mengurutkan angka
```
mylist = [64, 34, 25, 12, 22, 11, 90, 5]

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      mylist[j+1] = mylist[j]
      insert_index = j 
    else:
      break
  mylist[insert_index] = current_value

print(mylist)
```
**Output:**
```
[5, 11, 12, 22, 25, 34, 64, 90]
```
**Penjelasan:** Seriap nilai dimasukkan ke posisi yanh tepat dengan menggeser nilai yang lebih besar ke kanan.

###  code snipet 2 - Mengurutkan Nilai Siswa
```
mylist = [85, 70, 95, 60, 80] 

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      mylist[j+1] = mylist[j]
      insert_index = j 
    else:
      break
  mylist[insert_index] = current_value

print(mylist)
```
**Output:**
```
[60, 70, 80, 85, 95] 
```
**Penjelasan:** Nilai siswa diurutkan dari yanh terendah hingga tertinggi dengan menyisipkan setiap nilai ke posisi yang sesuai.

###  code snipet 3 - Mengurutkan Harga Barang
```
mylist = [25000, 10000, 50000, 15000, 30000] 

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      mylist[j+1] = mylist[j]
      insert_index = j 
    else:
      break
  mylist[insert_index] = current_value

print(mylist) 
```
**Output:**
```
[10000, 15000, 25000, 30000, 50000] 
```
**Penjelasan:** Program mengurutkan harga barang dari yang paling murah hingga paling mahal.

###  code snipet 4 - Mengurutkan Nomor Peserta
```
mylist = [108, 103, 105, 101, 104, 102] 

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      mylist[j+1] = mylist[j]
      insert_index = j 
    else:
      break
  mylist[insert_index] = current_value

print(mylist)
```
**Output:**
```
[101, 102, 103, 104, 105, 108] 
```
**Penjelasan:** Nomor peserta disusun dari nomor terkecil hingga terbesar menggunakan proses penyisipan.

###  code snipet 5 - Mengurutkan Jumlah Stok
```
mylist = [45, 20, 60, 10, 35, 15] 

n = len(mylist)
for i in range(1,n):
  insert_index = i
  current_value = mylist[i]
  for j in range(i-1, -1, -1):
    if mylist[j] > current_value:
      mylist[j+1] = mylist[j]
      insert_index = j 
    else:
      break
  mylist[insert_index] = current_value

print(mylist)
```
**Output:**
```
[10, 15, 20, 35, 45, 60] 
```
**Penjelasan:** Program mengurutkan jumlah stok barang dari yang paling sedikit hingga paling banyak.

## Security and Privacy

Tidak ada.

## Technical Summary
Insertion Sort menggunakan dua perulangan. Perulangan luar memilih nilai yang akan diproses, sedangkan perulangan dalam membandingkan nilai tersebut dengan bagian daftar yang sudah terurut. 

Pada versi yang ditingkatkan, nilai yang lebih besar digeser ke kanan untuk menyediakan posisi bagi nilai yang sedang diproses. Perulangan dalam juga dihentikan ketika posisi yang tepat sudah ditemukan. 

Time Complexity: O(n²) untuk kasus rata-rata dan terburuk. Performa dapat berbeda pada kondisi terbaik, rata-rata, dan terburuk.

## Spesifications

- Menggunakan list Python untuk menyimpan data.
- Bagian pertama daftar dianggap sudah terurut.
- Memproses nilai berikutnya satu per satu.
- Menggunakan perbandingan dan pergeseran elemen.
- Menempatkan nilai pada posisi yang tepat.

## Compability

Dapat digunakan pada Python yang mendukung list, perulangan for, fungsi range(), serta pengaksesan elemen list menggunakan indeks.

## Reference

1. W3Schools - Insertion Sort with Python
   https://www.w3schools.com/python/python_dsa_insertionsort.asp
   