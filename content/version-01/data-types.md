---
date: 2026-12-24T09:00:00+07:00
title: "python-data-types"
group: "python"
sorts: 18
terms: "programing"
owner: Rafiq Febrian
description: "Documentation about data types in the python language"
---

## General
`Data Types sangat penting untuk diingat agar kita mengenali data itu jenisnya apa dan bagaimana, data types terbagi menjadi 8 bagian, yaitu Text Types, Numeric, Sequence, Mapping, Set Types, Boolean Types, Binary types, dan NoneType, semuanya itu penting untuk diingat, agar lebih mudah mengerti kode program.`

## Attribute
`Berisikan tentang jenis data dan contoh kodenya`

## Example

###  code snipet 1
```python
    # Text types : Agar bisa menampilkan huruf, type datanya itu string
    # Contoh Kode Text Types : 
    x = "Hello World" # Kode 1
    print(x)  
     # Jika (x) di print akan tertampil type  data string yaitu Hello World,

    x = 'Hello World!'  # Kode 2
    print(x)

    x = "Juna" # Kode 3
    print(x)

    x = "Algoritma" # Kode 4
    print(x)

    x = "Python" # Kode 5
    print(x)
```
###  code snipet 2
```python 
    # Numeric Types : agar bisa menampilkan angka, type datanya itu ada Integer, Float, dan Complex
    # Contoh kode:
        Int : #Angka real
        x = 10
        print(x) 

        x = 20
        print(x)

        x = 30
        print(x)

        x = 40
        print(x)

        x = 50
        print(x)
    
        # Jika kode diatas (x) nya di print, akan muncul angka realnya (integer), contohnya 10

        float : #Desimal
        x = 20.4
        print(X)
        
        x = 20.5
        print(x)
        
        x = 20.6
        print(x)
        
        x = 20.7
        print(x)
        
        x = 20.8
        print(x)

        # Jika fungsi print dijalankan, akan menampilkan bilangan float/desimal

        Complex : # Gabungan antara angka real dan imajinari
        x = 1j
        print(x)
        
        x = 2j
        print(x)
        
        x = 3j
        print(x)
        
        x = 4j
        print(x)
        
        x = 5j
        print(x)

        # Jika fungsi print dijalankan, akan menampilkan bilangan kompleks
```

###  code snipet 3
```python
    # Sequence types : berisikan urutan
    # Contoh kode: 
        List: # Menggunakan []
        x = ["apple", "banana", "cherry"]
        x = ["apple", "grapes", "cherry"]
        x = ["apple", "mango", "cherry"]
        x = ["apple", "kiwi", "cherry"]
        x = ["apple", "strawberry", "cherry"]
        # Jika masing masing variabel x ditambah fungsi print dibawahnya, maka akan menampilkan data sequence (Berurutan) dari kiri ke kanan

        Tuple: # Menggunakan ()
        x = ("apple", "banana", "cherry")
        x = ("apple", "grapes", "cherry")
        x = ("apple", "mango", "cherry")
        x = ("apple", "kiwi", "cherry")
        x = ("apple", "strawberry", "cherry")
        # Sama saja dengan Type List, tetapi berbeda karena tuple menggunakan (), sedangkan list menggunakan []

        Range: 
        x = range(0,5)
        x = range(0,6)
        x = range(0,7)
        x = range(0,8)
        x = range(0,9)
        x = range(0,10)
        # Jika di bawah masing masing variabel ditambah dengan fungsi print, maka akan menampilkan data berurutan dari yang kita minta, misal 0,5, yang berarti akan muncul data dari 0 sampai 5
```

###  code snipet 4
```python
    # Mapping types: Mencari data melalui pasangan
    # Contoh Kode: 
    x = {"name" : "John", "age" : 36}
    print (x) # Akan memanggil semua yang ada di data x
    
    x = {"name" :"kira"}
    print(x)

    x = {"age" : 36}
    print(x)

    x = {"name" : "Rasya" }
    print(x)

    x("name" : "rapik", "Umur" : 20)
    print(x)
    # Mapping types ini alurnya seperti kata kunci dan valuenya, misal variabel x yang paling atas, name itu berdiri sebagai kata kunci dan john itu sebagai valuenya, seterusnya age itu kata kunci dan valuenya itu 36, mapping types akan memanggil berurutan dari kata kunci dan valuenya, jika ditambah fungsi print
```

###  code snipet 5
```python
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

    # Set type itu tidak akan memilih menurut urutan dan tidak memiliki indeks, tetapi set types itu tidak akan memanggil elemen yang ada 2, misalnya dalam 1 variabel x itu ada apple yang muncul 2 kali, nah saat kode tersebut dijalankan, apple hanya akan muncul 1 kali, dikarenakan set types tidak memanggil yang terduplikat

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

    # Frozenset itu seperti Frozen, atau beku yang berarti elemen di dalam frozenset itu tidak bisa diubah ubah seperti add elemen dan remove, dan frozenset juga bisa membuat elemen berjalan tanpa ada perubahan
```

### code snipet 6
```python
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

        # Maksud dari kode diatas itu akan print type data bool yang hanya berisi true atau false, dan print(type(x)) itu akan menampilkan kelas dari kode tersebut yaitu booelan 
```


# code snipet 7
  ```python  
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
        print(gabungan)          
        # Output: b'Belajar Python'
        
       
        bagian1 = b"Belajar "
        bagian2 = b"Python"
        potongan = gabungan[0:7]
        print(potongan)          # Output: b'Belajar'


        nama = "Budi Santoso"
         # Mengubah Sring menjadi Bytes
        nama_bytes = nama.encode("utf-8")
        print(nama_bytes)        # Output: b'Budi Santoso'
        print(type(nama_bytes))  # Output: class bytes

       
        data = bytes ([1,2,3])
        print(list(data)) # Ini akan mengeprint semua data yang ada di data = bytes
        print(data[0]) # Ini akan menampilkan data yang berada di paling kiri yaitu 1
        print(len(data)) # Ini akan menampilkan jumlah datanya, yaitu ada 3 angka 

            
            
            
    #ByteArray:
        # Membuat bytearray kosong dengan kapasitas 4 byte
        data_kosong = bytearray(4)
        print(data_kosong)  
        # Output: bytearray(b'\x00\x00\x00\x00')
        # Bedanya bytearray dengan memoryview adalah, data byte array itu bisa diubah, tidak seperti memoryview yang tidak bisa diubah/tetap

        # Mengisi elemen pertama dan terakhir
        data_kosong[0] = 65  # Huruf 'A'
        data_kosong[3] = 90  # Huruf 'Z'
        print(data_kosong) 
         # Output: bytearray(b'A\x00\x00Z')

        data = bytearray ([1,2,3])
        data [0] = 99 # Data ke 1 akan menjadi nomor 99
        print(list(data)) # Akan menampilkan 99, 2, 3

        data = bytearray([10,20])
        data.append(30) # Untuk menambahkan 30 ke posisi paling terakhir
        print(list(data)) # akan menampilkan list data 10-30

        data = bytearray ([10,20,30])
        data.pop()      # untuk menghapus data terakhir
        print(list(data)) # akan menghapus angka paling belakang yaitu 30

        


        
    

        
     # Memory View:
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
        
    # Maksud dari kode itu adalah kita membuat contoh variabel x paling atas, objek 5 bytes/ bytes(5) dan bytes itu bersifat immutable, atau tidak bisa diubah
```
### Code snipet 8
```python
    # None Types : Di Python, NoneType adalah tipe data dari objek None yang dipakai untuk menandakan "tidak ada nilai" atau "belum diisi" (mirip null di bahasa lain).

    # Menyiapkan variabel kosong
    hasil_ujian = None
    print(hasil_ujian)        # Output: None
    print(type(hasil_ujian))  # Output: <class 'NoneType'>
    # Ini percobaan untuk pembuatan kode none dan menjabar kelasnya yaitu none


    data_user = None
    if data_user is None:
    print(data_user)  
    # Output: None #Outputnya none dikarenakan belum diisi/none
   
    
    
    def buat_profil(nama, hobi=None): # Jika hobinya none, maka akan menampilkan text kosong/none
    print(f"Nama: {nama}")
    if hobi is not None:
    print(f"Hobi: {hobi}")
    buat_profil("Siti")             # Hanya mencetak Nama
    buat_profil("Budi", "tidur")    # Mencetak Nama dan Hobi

       
       
     # Variabel awalnya berisi teks sedang login
    status = "Sedang login"
    print(status)  # Output: Sedang login

    # Tetapi saat statusnya diubah menjadi none, outputnya menjadi tidak ada/none
    status = None
    print(status)  # Output: None
```



## Security and Privacy

None

## Technical Summary
Optimal

## Spesifications

None

## Compability
| Komponen | Status Kompatibilitas | Catatan |
|---|---|---|
|Python| Kompitabel| None |

## Reference

`W3Schools. (n.d.). Python data types. W3Schools. https://www.w3schools.com/python/python_datatypes.asp`



