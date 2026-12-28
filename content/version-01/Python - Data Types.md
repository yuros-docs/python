---
date: 2026-12-24T09:00:00+07:00
title: "Data Types Python"
group: ""
sorts: 1
terms: "programing"
owner: Rafiq Febrian
description: "Berisikan tentang Jenis Jenis Data Types"
---

## General
`Data Types sangat penting untuk diingat agar kita mengenali data itu jenisnya apa dan bagaimana, data types terbagi menjadi 8 bagian, yaitu Text Types, Numeric, Sequence, Mapping, Set Types, Boolean Types, Binary types, dan NoneType, semuanya itu penting untuk diingat, agar lebih mudah mengerti kode program.`

## Attribute
`Berisikan tentang jenis data dan contoh kodenya`

## Example

###  code snipet 1
    
    # Text types : Agar bisa menampilkan huruf, type datanya itu string
    # Contoh Kode : 
    x = "Hello World"
    x = 'Hello World!'
    x = "Juna"
    x = "Algoritma"
    x = "Python"

###  code snipet 2
    # Numeric Types : agar bisa menampilkan angka, type datanya itu ada Integer, Float, dan Complex
    # Contoh kode:
        Int : #Angka real
        x = 10
        x = 20
        x = 30
        x = 40
        x = 50

        float : #Desimal
        x = 20.4
        x = 20.5
        x = 20.6
        x = 20.7
        x = 20.8

        Complex : # Gabungan antara angka real dan imajinari
        x = 1j
        x = 2j
        x = 3j
        x = 4j
        x = 5j

###  code snipet 3
    # Sequence types : berisikan urutan
    # Contoh kode: 
        List: # Menggunakan []
        x = ["apple", "banana", "cherry"]
        x = ["apple", "grapes", "cherry"]
        x = ["apple", "mango", "cherry"]
        x = ["apple", "kiwi", "cherry"]
        x = ["apple", "strawberry", "cherry"]

        Tuple: # Menggunakan ()
        x = ("apple", "banana", "cherry")
        x = ("apple", "grapes", "cherry")
        x = ("apple", "mango", "cherry")
        x = ("apple", "kiwi", "cherry")
        x = ("apple", "strawberry", "cherry")

        Range: 
        x = range(0,5)
        x = range(0,6)
        x = range(0,7)
        x = range(0,8)
        x = range(0,9)
        x = range(0,10)


###  code snipet 4
    # Mapping types: Mencari data melalui pasangan
    # Contoh Kode: 
    x = {"name" : "John", "age" : 36}
    print (x) # Akan memanggil semua yang ada di data x
    
    x = {"name": kira}
    print(x)

    x = {"age" : 36}
    print(x)

    x = {"name"}
    print(x)



###  code snipet 5
    # Set Types: Mencari data lalu membuang duplikat
    # Contoh Kode: 
    Set: # Menggunakan Kurawal
    x = {"apple", "banana", "cherry"}
    print(x)
    x = {"apple", "Mango", "cherry"}
    print(x)
    x = {"apple","cherry"}
    print(x)
    x = {"apple", "banana"}
    print(x)
    x = {"banana", "cherry"}
    print(x)

    Frozenset: # Menggunakan kurawal dan tanda kurung
    x = frozenset({"apple", "banana", "Kiwi"})
    print(x)
    x = frozenset({"apple", "banana", "Strawberry"})
    print(x)
    x = frozenset({"apple", "banana", "Mango"})
    print(x)
    x = frozenset({"apple","cherry"})
    print(x)
    x = frozenset({"apple", "banana"})
    print(x)


### code snipet 6
    # Boolean type : Berisikan hanya tentang true atau false
    # Contoh Kode:

    # Bool: 
x: True
print(x)
print(type(x)) 

x = False
print(x)
print(type(x)) 

x = False
print(x)
print(type(x)) 

x = True
print(x)
print(type(x)) 

x = False
print(x)
print(type(x)) 

### code snipet 7
    # Binary Types : Berisikan bytes, bytearray, memoryview
    # Contoh Kode:
    # Bytes: 
    data_bytes = b"Halo Python"
print(data_bytes)        # Output: b'Halo Python'
print(type(data_bytes))  # Output: <class 'bytes'>

teks_asli = data_bytes.decode("utf-8")
print(teks_asli)  

bagian1 = b"Belajar "
bagian2 = b"Python"
gabungan = bagian1 + bagian2
print(gabungan)          # Output: b'Belajar Python'

bagian1 = b"Belajar "
bagian2 = b"Python"
potongan = gabungan[0:7]
print(potongan)          # Output: b'Belajar'

nama = "Budi Santoso"

    # Mengubah Sring menjadi Bytes
nama_bytes = nama.encode("utf-8")
print(nama_bytes)        # Output: b'Budi Santoso'
print(type(nama_bytes))  # Output: class bytes


    #ByteArray

    # Membuat bytearray kosong dengan kapasitas 4 byte
data_kosong = bytearray(4)
print(data_kosong)  # Output: bytearray(b'\x00\x00\x00\x00')

    # Mengisi elemen pertama dan terakhir
data_kosong[0] = 65  # Huruf 'A'
data_kosong[3] = 90  # Huruf 'Z'
print(data_kosong)  # Output: bytearray(b'A\x00\x00Z')

    # Memory View

x = memoryview(bytes(5))
print(x) # Outputnya <memory at 0x00D58FA0>
print(type(x)) # Outputnya <class 'memoryview'> 

x = memoryview(bytes(6))
print(x) # Output <memory at 0x7819993347c0>
print(type(x)) # Output <class 'memoryview'>

x = memoryview(bytes(7))
print(x) # Output <memory at 0x730ccd07c7c0>
print(type(x)) # Output <class 'memoryview'>

x = memoryview(bytes(8)) 
print(x) # Output <memory at 0x747554e887c0>
print(type(x)) # Output <class 'memoryview'>

x = memoryview(bytes(9))
print(x) # Output <memory at 0x765f86d347c0>
print(type(x)) # Output <class 'memoryview'>


### Code snipet 8
    # None Types : Di Python, NoneType adalah tipe data dari objek None yang dipakai untuk menandakan "tidak ada nilai" atau "belum diisi" (mirip null di bahasa lain).

    # Menyiapkan variabel kosong
hasil_ujian = None

print(hasil_ujian)        # Output: None
print(type(hasil_ujian))  # Output: <class 'NoneType'>

data_user = None

if data_user is None:
    print("Data belum diisi!")  # Output: Data belum diisi!

def sapa(nama):
    print(f"Halo, {nama}!")

    # Memanggil fungsi dan menyimpan hasilnya
output = sapa("Andi")     # Output: Halo, Andi!
print(output)             # Output: None

def buat_profil(nama, hobi=None):
    print(f"Nama: {nama}")
    if hobi is not None:
        print(f"Hobi: {hobi}")

buat_profil("Siti")               # Hanya mencetak Nama
buat_profil("Budi", "tidur")    # Mencetak Nama dan Hobi

    # Variabel awalnya berisi teks
status = "Sedang login"
print(status)  # Output: Sedang login

    # Mengosongkan kembali isi variabel
status = None
print(status)  # Output: None




## Security and Privacy

Tidak mengandung informasi keamanan dan privasi

## Technical Summary
Optimal

## Spesifications

Python

## Compability

Tidak ada

## Reference

`W3Schools. (n.d.). Python data types. W3Schools. https://www.w3schools.com/python/python_datatypes.asp`



