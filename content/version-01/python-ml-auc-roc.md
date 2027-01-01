---
date: 2026-12-27T14:00:00+07:00
title: "Machine Learning – AUC - ROC Curve"
group: "Python - Machine Learning"
sorts: 2
terms: "programing"
owner: Nada Rajwa Insania
description: "Evaluasi klasifikasi dengan kurva ROC dan nilai AUC"
---

## General
Kurva ROC menunjukkan tarik-ulur antara True Positive Rate dan False Positive Rate saat ambang keputusan digeser. Luas di bawahnya disebut AUC. Nilai 0,5 artinya model sama saja dengan menebak, sedangkan 1,0 artinya kedua kelas terpisah sempurna. Yang dimasukkan harus skor atau probabilitas, bukan label hasil prediksi.

## Attribute
| Atribut | Keterangan |
|---|---|
| y_true | Label sebenarnya |
| y_score | Skor atau probabilitas kelas positif |
| thresholds | Ambang keputusan yang diuji |
| multi_class | Strategi ovr atau ovo untuk multikelas |

## Example
Jalankan contoh dari atas ke bawah, karena ada yang memakai variabel dari contoh sebelumnya.

### code snipet 1: Menghitung AUC

```python
from sklearn.metrics import roc_auc_score
y_true = [0, 0, 1, 1]
y_score = [0.1, 0.4, 0.35, 0.8]
print(roc_auc_score(y_true, y_score))
```

### code snipet 2: Titik kurva ROC

```python
from sklearn.metrics import roc_curve
fpr, tpr, thresholds = roc_curve(y_true, y_score)
print(fpr, tpr, thresholds)
```

### code snipet 3: AUC dari model

```python
from sklearn.datasets import load_breast_cancer
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import make_pipeline
from sklearn.linear_model import LogisticRegression
X, y = load_breast_cancer(return_X_y=True)
Xtr, Xte, ytr, yte = train_test_split(X, y, stratify=y, random_state=42)
model = make_pipeline(StandardScaler(), LogisticRegression()).fit(Xtr, ytr)
prob = model.predict_proba(Xte)[:, 1]
print(roc_auc_score(yte, prob))
```

### code snipet 4: Memilih ambang (Youden J)

```python
fpr, tpr, th = roc_curve(yte, prob)
print(th[(tpr - fpr).argmax()])  # pilih di data validasi pada proyek nyata
```

### code snipet 5: AUC multikelas

```python
from sklearn.datasets import load_iris
X, y = load_iris(return_X_y=True)
clf = LogisticRegression(max_iter=1000).fit(X, y)
print(roc_auc_score(y, clf.predict_proba(X), multi_class="ovr"))  # data latih, hanya ilustrasi
```

## Security and Privacy
Probabilitas mentah sebaiknya tidak dibuka ke sembarang orang, karena bisa dipakai menebak data siapa yang ikut dilatih. Cek juga hasil per kelompok untuk melihat ada bias atau tidak.

## Technical Summary
Kalau kelasnya sangat timpang, lihat juga kurva Precision-Recall.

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
- W3Schools. (n.d.). *Python machine learning: AUC - ROC curve*. Retrieved December 27, 2026, from https://www.w3schools.com/python/python_ml_auc_roc.asp
