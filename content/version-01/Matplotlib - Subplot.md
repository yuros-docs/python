---
date: 2026-12-30T18:31:00+07:00
title: "Matplotlib Scatter"
group: "matplotlib"
sorts: 455
terms: "programing"
owner: Ahmad Faqih
description: "How to draw scatter plots and set marker color, colormap, size, and transparency"
---

## General

A scatter plot draws one marker for each observation, which helps show the relationship between two variables. In `matplotlib.pyplot`, use `scatter()` with x and y arrays of the same length.

The examples use the age (x) and speed (y) of passing cars. In this small sample, newer cars tend to be faster. This is a pattern in the data, not proof that age causes the difference.

## Attribute

| Parameter | Purpose | Value |
|---|---|---|
| `x`, `y` | Point positions | Arrays of the same length |
| `color` | Marker color | A color, such as `'hotpink'` or `'#88c999'` |
| `c` | Color per point | A color, a list of colors, or a list of numbers |
| `cmap` | Maps numbers in `c` to colors | Colormap name, such as `'viridis'` |
| `s` | Marker size in points squared | A number or one value per point |
| `alpha` | Transparency | `0` (invisible) to `1` (opaque) |

A colormap is scaled to the smallest and largest values in `c` by default. The values do not have to run from 0 to 100; use `vmin` and `vmax` to fix the range.

Common colormaps (add `_r` to reverse one):

| Type | Examples |
|---|---|
| Sequential | `viridis`, `plasma`, `inferno`, `magma`, `cividis`, `Blues` |
| Diverging | `coolwarm`, `RdBu`, `Spectral`, `seismic` |
| Qualitative | `tab10`, `tab20`, `Set1`, `Paired` |
| Cyclic | `twilight`, `hsv` |

## Example

Each snippet runs on its own.

###  Code snippet 1: basic scatter plot

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
y = np.array([99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86])

plt.scatter(x, y)
plt.show()
```

###  Code snippet 2: compare two datasets

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
y = np.array([99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86])

x2 = np.array([2, 2, 8, 1, 15, 8, 12, 9, 7, 3, 11, 4, 7, 14, 12])
y2 = np.array([100, 105, 84, 105, 90, 99, 90, 95, 94, 100, 79, 112, 91, 80, 85])

plt.scatter(x, y, color='hotpink', label='Day 1')
plt.scatter(x2, y2, color='#88c999', label='Day 2')
plt.legend()
plt.show()
```

###  Code snippet 3: color for each point

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
y = np.array([99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86])
colors = ["red", "green", "blue", "yellow", "pink", "black", "orange",
          "purple", "beige", "brown", "gray", "cyan", "magenta"]

plt.scatter(x, y, c=colors)
plt.show()
```

###  Code snippet 4: colormap with color bar

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
y = np.array([99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86])
values = np.array([0, 10, 20, 30, 40, 45, 50, 55, 60, 70, 80, 90, 100])

plt.scatter(x, y, c=values, cmap='viridis')
plt.colorbar()
plt.show()
```

###  Code snippet 5: size and transparency

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([5, 7, 8, 7, 2, 17, 2, 9, 4, 11, 12, 9, 6])
y = np.array([99, 86, 87, 88, 111, 86, 103, 87, 94, 78, 77, 85, 86])
sizes = np.array([20, 50, 100, 200, 500, 1000, 60, 90, 10, 300, 600, 800, 75])

plt.scatter(x, y, s=sizes, alpha=0.5)
plt.show()
```

###  Code snippet 6: color, size, and transparency combined

```python
import matplotlib.pyplot as plt
import numpy as np

rng = np.random.default_rng(42)
x = rng.integers(0, 100, 100)
y = rng.integers(0, 100, 100)
colors = rng.integers(0, 100, 100)
sizes = 10 * rng.integers(1, 100, 100)

plt.scatter(x, y, c=colors, s=sizes, alpha=0.5, cmap='nipy_spectral')
plt.colorbar()
plt.show()
```

## Security and Privacy

- Each marker can represent one person or record. Outliers may be identifiable even without names.
- Anonymize or aggregate sensitive data before sharing a scatter plot.
- Saved vector files (SVG, PDF) store point positions, so original values can be estimated closely.

## Technical Summary

- `plt.scatter()` returns a `PathCollection` object.
- Each separate `scatter()` call takes the next color in the color cycle unless a color is set.
- For many points with one size and color, `plt.plot(x, y, 'o')` is usually faster.
- Use a fixed random seed to make random examples repeatable.

## Specifications

| Item | Detail |
|---|---|
| Language | Python 3.11 or later (for Matplotlib 3.11) |
| Library | Matplotlib 3.11 |
| Main module | `matplotlib.pyplot` |
| Size unit | Points squared |

## Compatibility

| Technology | Compatibility | Note |
|---|---|---|
| NumPy | Yes | Arrays can be plotted directly |
| pandas | Yes | `DataFrame` columns can be passed as x and y |
| Jupyter Notebook | Yes | Charts appear inside the notebook |
| PNG, PDF, SVG | Yes | Charts can be saved with `savefig()` |

## Reference

- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.scatter*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.scatter.html
- Matplotlib Development Team. (n.d.). *Choosing colormaps in Matplotlib*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/users/explain/colors/colormaps.html
- W3Schools. (n.d.). *Matplotlib scatter*. Retrieved December 30, 2026, from https://www.w3schools.com/python/matplotlib_scatter.asp
