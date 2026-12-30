---
date: 2026-12-30T18:28:00+07:00
title: "Matplotlib Subplot"
group: "matplotlib"
sorts: 454
terms: "programing"
owner: your name
description: "How to draw several plots in one Matplotlib figure and give them titles"
---

## General

A figure can hold several plots arranged in a grid. `plt.subplot()` selects one cell of that grid, and the plotting commands that follow draw into it.

## Attribute

`plt.subplot(nrows, ncols, index)`

| Argument | Purpose |
|---|---|
| `nrows` | Number of rows in the grid |
| `ncols` | Number of columns in the grid |
| `index` | Position of the plot, starting at 1 and counting left to right, then top to bottom |

| Function | Purpose |
|---|---|
| `plt.title()` | Title of the current plot |
| `plt.suptitle()` | Title of the whole figure |
| `plt.tight_layout()` | Adjusts spacing to reduce overlap |

## Example

Each snippet runs on its own.

###  Code snippet 1: side by side

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.show()
```

###  Code snippet 2: stacked

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(2, 1, 1)
plt.plot(x, y1)

plt.subplot(2, 1, 2)
plt.plot(x, y2)
plt.show()
```

###  Code snippet 3: six plots

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

for i in range(1, 7):
    plt.subplot(2, 3, i)
    plt.plot(x, y1 if i % 2 else y2)
plt.show()
```

###  Code snippet 4: title for each plot

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)
plt.title("SALES")

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.title("INCOME")
plt.show()
```

###  Code snippet 5: figure title

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([10, 20, 30, 40])

plt.subplot(1, 2, 1)
plt.plot(x, y1)
plt.title("SALES")

plt.subplot(1, 2, 2)
plt.plot(x, y2)
plt.title("INCOME")

plt.suptitle("MY SHOP")
plt.tight_layout()
plt.show()
```

## Security and Privacy

- A multi-plot figure can combine datasets that reveal more together than separately. Review the whole figure before sharing it.
- Remove or anonymize confidential values, such as sales and income, when the audience is not authorized to see them.

## Technical Summary

- `plt.subplot()` returns an `Axes` object for the selected cell.
- `plt.subplot(121)` is shorthand for `plt.subplot(1, 2, 1)` and works when each number is below 10.
- To create the whole grid at once, use `fig, axes = plt.subplots(nrows, ncols)`.
- `sharex` and `sharey` let plots use the same axis scale.

## Specifications

| Item | Detail |
|---|---|
| Language | Python 3.11 or later (for Matplotlib 3.11) |
| Library | Matplotlib 3.11 |
| Main module | `matplotlib.pyplot` |
| Index numbering | Starts at 1 |

## Compatibility

| Technology | Compatibility | Note |
|---|---|---|
| NumPy | Yes | Arrays can be plotted directly |
| pandas | Yes | Pass an `Axes` object with `df.plot(ax=ax)` |
| Jupyter Notebook | Yes | The figure appears inside the notebook |
| PNG, PDF, SVG | Yes | All plots in the figure are saved together |

## Reference

- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.subplot*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.subplot.html
- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.suptitle*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.suptitle.html
- W3Schools. (n.d.). *Matplotlib subplot*. Retrieved December 30, 2026, from https://www.w3schools.com/python/matplotlib_subplot.asp
