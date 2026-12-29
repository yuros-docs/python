| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python DSA - Quick Sort |
| Group | Python |
| Sorts | 17 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python DSA - Quick Sort on W3Schools website. |

## General
Quick Sort adalah salah satu algoritma pengurutan yang cepat. Algoritma ini memilih satu nilai sebagai pivot, kemudian mengatur nilai lainnya sehingga nilai yang lebih kecil berada di sebelah kiri pivot dan nilai yang lebih besar berada di sebelah kanannya. 

Setelah itu, proses yang sama dilakukan secara rekursif pada bagian kiri dan kanan pivot sampai seluruh daftar terurut.

**Cara Kerja:**
1. Pilih sebuah nilai sebagai pivot.
2. Atur nilai yang lebih kecil dari pivot ke sebelah kiri dan nilai yang lebih besar ke sebelah kanan.
3. Tukar posisi pivot dengan elemen pertama dari kelompok nilai yang lebih besar.
4. Ulangi proses secara rekursif pada bagian kiri dan kanan pivot.

## Attribute
- **Pivot Element:** Nilai yang dipilih sebagai patokan untuk membagi data.
- **Partition:** Proses mengatur nilai yang lebih kecil dan lebih besar dari pivot.
- **Recursion:** Proses ketika fungsi memanggil dirinya sendiri untuk mengurutkan bagian daftar.
- **Sub-arrays:** Bagian daftar di sebelah kiri dan kanan pivot yang akan diurutkan kembali.
- **Swap:** Proses menukar posisi dua elemen dalam daftar.
## Example

###  code snipet 1 - Mengurutkan Nilai Siswa
```
def partition(array, low, high):
  pivot = array[high]
  i = low - 1 
  for j in range(low, high):
    if array[j] <= pivot:
      i += 1 
      array[i], array[j] = array[j], array[i] 
  array[i+1], array[high] = array[high], array[i+1]
  return i+1 

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1 
  if low < high: 
    pivot_index = partition(array, low, high) 
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high ) 

mylist = [85, 70, 95, 60, 80]
quicksort(mylist)
print(mylist)
```
**Output:**
```
[60, 70, 80, 85, 95]
```
**Penjelasan:** Nilai siswa diurutkan dari yang terendah hingga tertinggi menggunakan pivot dan pembagian daftar secara rekursif.
      
###  code snipet 2 - Mengurutkan Angka
```
def partition(array, low, high):
  pivot = array[high]
  i = low - 1 
  for j in range(low, high):
    if array[j] <= pivot:
      i += 1 
      array[i], array[j] = array[j], array[i] 
  array[i+1], array[high] = array[high], array[i+1]
  return i+1 

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1 
  if low < high: 
    pivot_index = partition(array, low, high) 
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high ) 

mylist = [64, 34, 25, 5, 22, 11, 90, 12] 
quicksort(mylist)
print(mylist)
```
**Output:**
```
[5, 11, 12, 22, 25, 34, 64, 90] 
```
**Penjelasan:** Program memilij elemen terakhir sebagai pivot, membagi nolai berdasarkan pivot, kemudoan mengurutkan kedua bagian menggunakan rekursi.

###  code snipet 3 - Mengurutkan Harga Barang
```
def partition(array, low, high):
  pivot = array[high]
  i = low - 1 
  for j in range(low, high):
    if array[j] <= pivot:
      i += 1 
      array[i], array[j] = array[j], array[i] 
  array[i+1], array[high] = array[high], array[i+1]
  return i+1 

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1 
  if low < high: 
    pivot_index = partition(array, low, high) 
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high ) 

mylist = [25000, 10000, 50000, 15000, 30000]
quicksort(mylist)
print(mylist)
```
**Output:**
```
[10000, 15000, 25000, 30000, 50000] 
```
**Penjelasan:** Program mengurutkan harga barang dari yang paling murah hingga paling mahal.

###  code snipet 4 - Mengurutkan Nomor Peserta
```
def partition(array, low, high):
  pivot = array[high]
  i = low - 1 
  for j in range(low, high):
    if array[j] <= pivot:
      i += 1 
      array[i], array[j] = array[j], array[i] 
  array[i+1], array[high] = array[high], array[i+1]
  return i+1 

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1 
  if low < high: 
    pivot_index = partition(array, low, high) 
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high ) 

mylist = [108, 103, 105, 101, 104, 102] 
quicksort(mylist)
print(mylist)
```
**Output:**
```
[101, 102, 103, 104, 105, 108] 
```
**Penjelasan:** Nomor peserta diurutkan dari nomor terkecil hingga terbesar menggunakan proses pembagian berdasarkan pivot.

###  code snipet 5 - Mengurutkan Jumlah Stok
```
def partition(array, low, high):
  pivot = array[high]
  i = low - 1 
  for j in range(low, high):
    if array[j] <= pivot:
      i += 1 
      array[i], array[j] = array[j], array[i] 
  array[i+1], array[high] = array[high], array[i+1]
  return i+1 

def quicksort(array, low=0, high=None):
  if high is None:
    high = len(array) - 1 
  if low < high: 
    pivot_index = partition(array, low, high) 
    quicksort(array, low, pivot_index-1)
    quicksort(array, pivot_index+1, high ) 

mylist = [45, 20, 60, 10, 35, 15] 
quicksort(mylist)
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
Quick Sort menggunakan dua fungsi utama, yaitu partition() dan quicksort(). 

- partition() memilih elemen terakhir sebagai pivot, mengatur posisi elemen berdasarkan pivot, lalu mengembalikan indeks pivot.
- quicksort() memanggil dirinya sendiri untuk mengurutkan bagian kiri dan kanan pivot.
- Proses rekursif berhenti ketika bagian daftar tidak memiliki lebih dari satu elemen.

**Time Complexity:** 
- Rata-rata: O(n log n).
- Terburuk: O(n²).

Kasus terburuk dapat terjadi ketika pivot selalu menjadi nilai tertinggi atau terendah pada setiap bagian daftar.


## Spesifications

- Menggunakan list Python sebagai tempat penyimpanan data.
- Menggunakan elemen terakhir sebagai pivot.
- Menggunakan fungsi partition() untuk membagi data.
- Menggunakan rekursi untuk mengurutkan sub-array.
- Menggunakan pertukaran elemen (swap) untuk mengatur posisi data.

## Compability

Dapat digunakan pada Python yang mendukung fungsi, list, perulangan for, kondisi if, dan pemanggilan fungsi secara rekursif.

## Reference

1. W3Schools - Quick Sort with Python
   https://www.w3schools.com/python/python_dsa_quicksort.asp
   