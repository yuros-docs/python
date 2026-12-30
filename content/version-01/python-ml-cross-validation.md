---
date: 2026-12-27T14:00:00+07:00
title: "Machine Learning – Cross Validation"
group: "Python - Machine Learning"
sorts: 1
terms: "programing"
owner: Nada Rajwa Insania
description: "Evaluasi model dengan membagi data menjadi beberapa fold"
---

## General
Cross validation dipakai untuk mengecek apakah model memang bagus, bukan cuma kebetulan cocok dengan satu pembagian data. Data dipotong jadi beberapa bagian (fold), lalu tiap bagian bergantian jadi data uji. Skor akhirnya diambil dari rata-rata.

## Attribute
| Atribut | Keterangan |
|---|---|
| cv | Jumlah fold atau objek splitter |
| scoring | Metrik evaluasi, misalnya accuracy |
| shuffle | Mengacak data sebelum dibagi |
| random_state | Membuat hasil dapat diulang |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: K-Fold

```python
from sklearn.datasets import load_iris
X, y = load_iris(return_X_y=True)
from sklearn.model_selection import KFold, cross_val_score
from sklearn.tree import DecisionTreeClassifier
model = DecisionTreeClassifier(random_state=42)
kf = KFold(n_splits=5, shuffle=True, random_state=42)
print(cross_val_score(model, X, y, cv=kf).mean())
```

### code snipet 2: Stratified K-Fold

```python
from sklearn.model_selection import StratifiedKFold
skf = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)
print(cross_val_score(model, X, y, cv=skf).mean())
```

### code snipet 3: Leave-One-Out

```python
from sklearn.model_selection import LeaveOneOut
print(cross_val_score(model, X, y, cv=LeaveOneOut()).mean())
```

### code snipet 4: Beberapa metrik

```python
from sklearn.model_selection import cross_validate
res = cross_validate(model, X, y, cv=5, scoring=["accuracy", "f1_macro"])
print(res["test_accuracy"].mean(), res["test_f1_macro"].mean())
```

### code snipet 5: Pipeline tanpa data leakage

```python
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.linear_model import LogisticRegression
pipe = make_pipeline(StandardScaler(), LogisticRegression(max_iter=1000))
print(cross_val_score(pipe, X, y, cv=5).mean())
```

## Security and Privacy
Hati-hati dengan data leakage. Scaling atau preprocessing lain sebaiknya dimasukkan ke Pipeline. Kalau satu orang punya banyak baris data, pakai GroupKFold supaya datanya tidak muncul di latih dan uji sekaligus.

## Technical Summary
Makin banyak fold, makin lama prosesnya. Leave-One-Out terasa sekali beratnya di data besar. Untuk data deret waktu pakai TimeSeriesSplit.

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
- W3Schools. (n.d.). *Python machine learning: Cross validation*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_ml_cross_validation.asp
- scikit-learn developers. (n.d.). *Model selection and evaluation*. scikit-learn. Retrieved December 27, 2026, from https://scikit-learn.org/stable/model_selection.html
