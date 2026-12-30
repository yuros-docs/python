---
date: 2026-12-27T14:00:00+07:00
title: "Machine Learning – K-nearest neighbors"
group: "Python - Machine Learning"
sorts: 3
terms: "programing"
owner: Nada Rajwa Insania
description: "Klasifikasi dan regresi berdasarkan tetangga terdekat"
---

## General
KNN cara kerjanya sederhana: cari k data latih yang paling dekat dengan data baru, lalu ikuti mayoritasnya. Untuk regresi, nilainya dirata-rata. Model ini praktis tidak belajar apa-apa di awal, kerja beratnya justru saat prediksi.

## Attribute
| Atribut | Keterangan |
|---|---|
| n_neighbors | Jumlah tetangga (k), default 5 |
| weights | uniform atau distance |
| metric | Ukuran jarak, default minkowski |
| algorithm | auto, ball_tree, kd_tree, atau brute |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Klasifikasi dasar

```python
from sklearn.datasets import load_iris
X, y = load_iris(return_X_y=True)
from sklearn.model_selection import train_test_split
from sklearn.neighbors import KNeighborsClassifier
Xtr, Xte, ytr, yte = train_test_split(X, y, stratify=y, random_state=42)
knn = KNeighborsClassifier(n_neighbors=5).fit(Xtr, ytr)
print(knn.score(Xte, yte))
```

### code snipet 2: Dengan penskalaan fitur

```python
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
pipe = make_pipeline(StandardScaler(), KNeighborsClassifier()).fit(Xtr, ytr)
print(pipe.score(Xte, yte))
```

### code snipet 3: Mencari k terbaik

```python
from sklearn.model_selection import GridSearchCV
grid = GridSearchCV(pipe, {"kneighborsclassifier__n_neighbors": range(1, 16)}, cv=5)
grid.fit(Xtr, ytr)
print(grid.best_params_)
```

### code snipet 4: Regresi

```python
from sklearn.neighbors import KNeighborsRegressor
reg = KNeighborsRegressor(n_neighbors=2).fit([[1], [2], [3], [4]], [10, 20, 30, 40])
print(reg.predict([[2.4]]))
```

### code snipet 5: Melihat tetangga

```python
dist, idx = knn.kneighbors(Xte[:1])
print(dist, idx)
```

## Security and Privacy
File model KNN berisi data latih itu sendiri, jadi perlakukan seperti data asli. Jangan memuat file pickle/joblib yang asalnya tidak jelas.

## Technical Summary
Jangan lupa scaling, karena fitur berangka besar akan mendominasi jarak. Dengan brute force, satu prediksi butuh sekitar O(n·d).

## Spesifications
Python 3, scikit-learn. Contoh diuji dengan scikit-learn 1.9.1. Contoh diuji dengan Python 3.12.3.

## Compability
| Teknologi | Kompatibel | Catatan |
|---|---|---|
| Python 3 | Ya | Bahasa yang digunakan |
| NumPy | Ya | Input berupa array |
| pandas | Ya | DataFrame numerik dapat menjadi input |
| Jupyter Notebook | Ya | Cocok untuk eksperimen |

## Reference
- W3Schools. (n.d.). *Python machine learning: K-nearest neighbors (KNN)*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_ml_knn.asp
