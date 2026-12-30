---
date: 2026-12-30T18:07:00+07:00
title: "Matplotlib Labels and Title"
group: "matplotlib"
sorts: 451
terms: "programing"
owner: your name
description: "How to add axis labels and a title to a Matplotlib chart, set their fonts, and position the title"
---

## General

A title says what a chart is about, and axis labels say what each axis measures. In `matplotlib.pyplot`, use `title()`, `xlabel()`, and `ylabel()` to add them.

## Attribute

| Function | Purpose |
|---|---|
| `plt.title()` | Sets the chart title |
| `plt.xlabel()` | Sets the x-axis label |
| `plt.ylabel()` | Sets the y-axis label |

| Parameter | Applies to | Value |
|---|---|---|
| `fontdict` | All three functions | Dictionary of text properties: `family`, `color`, `size` |
| `loc` | `title()` | `'left'`, `'center'` (default), `'right'` |
| `loc` | `xlabel()` | `'left'`, `'center'` (default), `'right'` |
| `loc` | `ylabel()` | `'bottom'`, `'center'` (default), `'top'` |

## Example

Each snippet runs on its own.

###  Code snippet 1: axis labels

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.show()
```

###  Code snippet 2: title and labels

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.show()
```

###  Code snippet 3: font properties

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
title_font = {'family': 'serif', 'color': 'blue', 'size': 20}
label_font = {'family': 'serif', 'color': 'darkred', 'size': 15}

plt.title("Sports Watch Data", fontdict=title_font)
plt.xlabel("Average Pulse", fontdict=label_font)
plt.ylabel("Calorie Burnage", fontdict=label_font)
plt.show()
```

###  Code snippet 4: title position

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Sports Watch Data", loc='left')
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.show()
```

###  Code snippet 5: label position

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.plot(x, y)
plt.title("Sports Watch Data")
plt.xlabel("Average Pulse", loc='right')
plt.ylabel("Calorie Burnage", loc='top')
plt.show()
```

## Security and Privacy

- Titles and labels can reveal names, project codes, or other internal details. Check them before sharing a chart.
- Anonymize personal data, such as health readings, before publishing.

## Technical Summary

- `title()`, `xlabel()`, and `ylabel()` act on the current axes and return a `Text` object.
- Text properties can also be passed directly, for example `plt.title("Data", color='blue', size=20)`.
- With the object-oriented interface, use `ax.set_title()`, `ax.set_xlabel()`, and `ax.set_ylabel()`.
- If a requested font family is not available, Matplotlib falls back to a default font.

## Specifications

| Item | Detail |
|---|---|
| Language | Python 3.11 or later (for Matplotlib 3.11) |
| Library | Matplotlib 3.11 |
| Main module | `matplotlib.pyplot` |
| Font size unit | Points |

## Compatibility

| Technology | Compatibility | Note |
|---|---|---|
| NumPy | Yes | Arrays can be plotted directly |
| pandas | Yes | Pyplot functions work on charts made with pandas |
| Jupyter Notebook | Yes | Charts appear inside the notebook |
| LaTeX-style math | Yes | Built-in mathtext, for example `$x^2$` |
| PNG, PDF, SVG | Yes | Titles and labels are included when saved |

## Reference

- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.title*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.title.html
- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.xlabel*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.xlabel.html
- W3Schools. (n.d.). *Matplotlib labels and title*. Retrieved December 30, 2026, from https://www.w3schools.com/python/matplotlib_labels.asp
