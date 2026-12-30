---
date: 2026-12-30T18:04:00+07:00
title: "Matplotlib Line"
group: "matplotlib"
sorts: 450
terms: "programing"
owner: Ahmad Faqih
description: "How to change line style, color, and width, and draw multiple lines with Matplotlib"
---

## General

Matplotlib is a Python plotting library. `plt.plot()` connects data points with a line, and keyword arguments control how that line looks. This document covers line style, color, width, and drawing several lines in one chart.

If you pass only y values, Matplotlib uses their positions (0, 1, 2, ...) as x values.

## Attribute

| Attribute | Short form | Value | Default |
|---|---|---|---|
| `linestyle` | `ls` | Style name or symbol (see below) | `'solid'` |
| `color` | `c` | Color name, short code, or hex code | Next color in the color cycle |
| `linewidth` | `lw` | Number, in points | `1.5` |

Line styles:

| Name | Symbol |
|---|---|
| `'solid'` | `'-'` |
| `'dotted'` | `':'` |
| `'dashed'` | `'--'` |
| `'dashdot'` | `'-.'` |
| `'none'` | `''` or `' '` |

## Example

Each snippet runs on its own.

###  Code snippet 1: line style

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, linestyle='dotted')
plt.show()
```

###  Code snippet 2: short syntax

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, ls='--')
plt.show()
```

###  Code snippet 3: line color

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, color='r')            # short code
plt.plot(ypoints + 1, c='#4CAF50')      # hex code
plt.plot(ypoints + 2, c='hotpink')      # color name
plt.show()
```

###  Code snippet 4: line width

```python
import matplotlib.pyplot as plt
import numpy as np

ypoints = np.array([3, 8, 1, 10])

plt.plot(ypoints, linewidth=20.5)
plt.show()
```

###  Code snippet 5: multiple lines

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([0, 1, 2, 3])
y1 = np.array([3, 8, 1, 10])
y2 = np.array([6, 2, 7, 11])

plt.plot(x, y1, label='Series 1')
plt.plot(x, y2, label='Series 2')
plt.legend()
plt.show()

# Same two lines in a single call (without labels):
# plt.plot(x, y1, x, y2)
```

## Security and Privacy

- Charts can expose personal or confidential data. Remove or aggregate it before sharing an image.
- Do not unpickle saved figure objects from untrusted sources, because Python's `pickle` can execute arbitrary code.
- Install packages from trusted sources such as PyPI, and keep them updated.

## Technical Summary

- Each call to `plt.plot()` adds one or more `Line2D` objects to the current axes.
- When one call draws several lines, its keyword arguments apply to all of them.
- `plt.show()` displays the figure. Use `plt.savefig('chart.png')` before it to save the chart to a file.
- Pass `linewidth` as a number (`20.5`), not as text (`'20.5'`).

## Specifications

| Item | Detail |
|---|---|
| Language | Python 3.11 or later (for Matplotlib 3.11) |
| Library | Matplotlib 3.11 |
| Main module | `matplotlib.pyplot` |
| Data support | Python lists and NumPy arrays |
| Output formats | Includes PNG, PDF, and SVG |

## Compatibility

| Technology | Compatibility | Note |
|---|---|---|
| NumPy | Yes | Arrays can be plotted directly |
| pandas | Yes | `Series` and `DataFrame` columns can be plotted |
| Jupyter Notebook | Yes | Charts appear inside the notebook |
| Windows, macOS, Linux | Yes | Interactive windows need a GUI backend |
| Server without a display | Yes | Use the `Agg` backend and save to a file |

## Reference

- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.plot*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.plot.html
- W3Schools. (n.d.). *Matplotlib line*. Retrieved December 30, 2026, from https://www.w3schools.com/python/matplotlib_line.asp
