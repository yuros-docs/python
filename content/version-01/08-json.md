# JSON

JSON adalah format teks untuk menyimpan dan bertukar data. Python punya module bawaan `json`.

## JSON ke Python: json.loads()
```python
import json
teks = '{"nama": "Budi", "umur": 30}'
data = json.loads(teks)  # hasilnya dictionary
print(data["umur"])      # 30
```

## Python ke JSON: json.dumps()
```python
import json
data = {"nama": "Budi", "menikah": False, "anak": None}
print(json.dumps(data))  # {"nama": "Budi", "menikah": false, "anak": null}
```

## Perubahan tipe data
| Python | JSON |
|---|---|
| dict | object |
| list, tuple | array |
| str | string |
| int, float | number |
| True / False | true / false |
| None | null |

## Merapikan hasil
- `indent` : memberi jarak menjorok supaya enak dibaca.
- `separators` : mengganti tanda pemisah.
- `sort_keys` : mengurutkan key sesuai abjad.

```python
import json
data = {"nama": "Budi", "kota": "Bogor"}
print(json.dumps(data, indent=4, separators=(". ", " = "), sort_keys=True))
```
