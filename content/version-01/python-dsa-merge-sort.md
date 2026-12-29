| | |
|---|---|
| Date | 2026-12-28 |
| Title | Python DSA - Merge Sort |
| Group | Python |
| Sorts | 20 |
| Terms | Documentating |
| Owner | Muhammad Fathir Fauzan |
| Description | Documentation about Python DSA - Merge Sort on W3Schools website page. |

## General
Merge Sort adalah algoritma pengurutan yang menggunakan metode divide and conquer. Algoritma ini membagi daftar menjadi bagian-bagian yang lebih kecil, kemudian menggabungkannya kembali dalam urutan yang benar. 

Proses pembagian dilakukan sampai setiap bagian hanya memiliki satu elemen. Setelah itu, bagian-bagian tersebut digabungkan dengan menempatkan nilai terkecil terlebih dahulu. 

**Cara kerja:** 
1. Bagi daftar menjadi dua bagian.
2. Terus bagi setiap bagian sampai hanya tersisa satu elemen.
3. Bandingkan nilai dari dua bagian yang akan digabungkan.
4. Masukkan nilai terkecil terlebih dahulu ke daftar hasil.
5. Lanjutkan sampai seluruh bagian tergabung menjadi satu daftar terurut.

## Attribute
- Divide: Membagi daftar menjadi dua bagian yang lebih kecil.
- Conquer: Mengurutkan bagian-bagian kecil secara rekursif.
- Merge: Menggabungkan dua bagian yang sudah terurut.
- Recursion: Fungsi memanggil dirinya sendiri untuk membagi daftar.
- Sub-arrays: Bagian-bagian kecil dari daftar utama yang diproses sebelum digabungkan kembali.
- 
## Example

###  code snipet 1 - mengurutkan angka
```
def mergeSort(arr):
  if len(arr) <= 1:
    return arr 

  mid = len(arr) // 2
  lefthalf = arr[:mid]
  righthalf = arr[mid:]

  sortedLeft = mergeSort(lefthalf)
  sortedRight = mergeSort(righthalf)

  return merge(sortedLeft, sortedRight))
  
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1 
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [64, 34, 25, 5, 22, 11, 90, 12] 
mysortedlist = mergeSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[5, 11, 12, 22, 25, 34, 64, 90]
```
**Penjelasan:** Daftar dibagi menjadi beberapa bagian kecil, kemudian setiap bagian digabungkan kembali dengan menempatkan nilai terkecil terlebih dahulu.

###  code snipet 2 - Mengurutkan Nilai Siswa
```
def mergeSort(arr):
  if len(arr) <= 1:
    return arr 

  mid = len(arr) // 2
  lefthalf = arr[:mid]
  righthalf = arr[mid:]

  sortedLeft = mergeSort(lefthalf)
  sortedRight = mergeSort(righthalf)

  return merge(sortedLeft, sortedRight))
  
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1 
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [85, 70, 95, 60, 80, 75] 
mysortedlist = mergeSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[60, 70, 75, 80, 85, 95]
```
**Penjelasan:** Program mengurutkan nilai siswa dari yang terendah hingga tertinggi melalui proses pembagian dan penggabungan daftar.

###  code snipet 3 - Mengurutkan Harga Barang
```
def mergeSort(arr):
  if len(arr) <= 1:
    return arr 

  mid = len(arr) // 2
  lefthalf = arr[:mid]
  righthalf = arr[mid:]

  sortedLeft = mergeSort(lefthalf)
  sortedRight = mergeSort(righthalf)

  return merge(sortedLeft, sortedRight))
  
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1 
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [25000, 10000, 50000, 15000, 30000] 
mysortedlist = mergeSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[10000, 15000, 25000, 30000, 50000]
```
**Penjelasan:** Harga barang diurutkan dari yang paling murah hingga paling mahal menggunakan proses penggabungan dua bagian yang sudah terurut.

###  code snipet 4 - Mengurutkan Nomor Peserta
```
def mergeSort(arr):
  if len(arr) <= 1:
    return arr 

  mid = len(arr) // 2
  lefthalf = arr[:mid]
  righthalf = arr[mid:]

  sortedLeft = mergeSort(lefthalf)
  sortedRight = mergeSort(righthalf)

  return merge(sortedLeft, sortedRight))
  
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1 
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [108, 103, 105, 101, 104, 102] 
mysortedlist = mergeSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[101, 102, 103, 104, 105, 108]
```
**Penjelasan:** Nomor peserta dibagi menjadi beberapa bagian, kemudian digabungkan kembalj berdasarkan urutan nomor terkecil hingga terbesar.

###  code snipet 5 - Mengurutkan Jumlah Stok
```
def mergeSort(arr):
  if len(arr) <= 1:
    return arr 

  mid = len(arr) // 2
  lefthalf = arr[:mid]
  righthalf = arr[mid:]

  sortedLeft = mergeSort(lefthalf)
  sortedRight = mergeSort(righthalf)

  return merge(sortedLeft, sortedRight))
  
def merge(left, right):
  result = []
  i = j = 0

  while i < len(left) and j < len(right):
    if left[i] < right[j]:
      result.append(left[i])
      i += 1 
    else:
      result.append(right[j])
      j += 1

  result.extend(left[i:])
  result.extend(right[j:])

  return result

mylist = [45, 20, 60, 10, 35, 15] 
mysortedlist = mergeSort(mylist)
print(mysortedlist) 
```
**Output:**
```
[10, 15, 20, 35, 45, 60]
```
**Penjelasan:** Program mengurutkan jumlak stok barang dari yang paling sedikit hingga paling banyak dengan menggabungkan bagian-bagian daftar secara terurut.

## Security and Privacy

Tidak ada.

## Technical Summary
Merge Sort menggunakan dua fungsi utama, yaitu mergeSort() dan merge(). 

- mergeSort(arr) membagi daftar menjadi dua bagian menggunakan indeks mid.
- arr[:mid] mengambil bagian kiri daftar.
- arr[mid:] mengambil bagian kanan daftar.
- Fungsi mergeSort() memanggil dirinya sendiri untuk mengurutkan kedua bagian.
- merge(left, right) menggabungkan dua bagian dengan membandingkan nilai masing-masing.
- result.extend() menambahkan elemen yang masih tersisa dari kedua bagian.
-
- Proses rekursif berhenti ketika panjang daftar tidak lebih dari satu elemen.

- **Time Complexity:** O(n log n).

- Kompleksitas waktunya relatif sama untuk daftar yang sudah terurut maupun yang belum terurut.


## Spesifications

- Menggunakan list Python sebagai tempat penyimpanan data.
- Menggunakan metode divide and conquer.
- Membagi daftar menjadi dua bagian.
- Menggunakan rekursi untuk mengurutkan bagian-bagian kecil.
- Menggunakan fungsi merge() untuk menggabungkan daftar.
- Menghasilkan daftar dalam urutan menaik (ascending).

## Compability

Dapat digunakan pada Python yang mendukung fungsi, list, perulangan while, kondisi if, pemotongan list (slicing), dan pemanggilan fungsi secara rekursif.

## Reference

1. W3Schools - Merge Sort with Python
   https://www.w3schools.com/python/python_dsa_mergesort.asp
   