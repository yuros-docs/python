---
date: 2026-12-30T18:23:00+07:00
title: "Matplotlib Adding Grid Lines"
group: "matplotlib"
sorts: 453
terms: "programing"
owner: your name
description: "How to add grid lines to a Matplotlib chart, choose their direction, and style them"
---

## General

Grid lines help readers match data points to values on the axes. In `matplotlib.pyplot`, use `grid()` to add them.

## Attribute

| Parameter | Purpose | Value | Default |
|---|---|---|---|
| `visible` | Turns the grid on or off | `True`, `False` | See note below |
| `axis` | Chooses which grid lines to draw | `'x'`, `'y'`, `'both'` | `'both'` |
| `which` | Chooses the tick level | `'major'`, `'minor'`, `'both'` | `'major'` |
| `color` | Line color | Color name or hex code | Light gray |
| `linestyle` | Line style | `'-'`, `'--'`, `':'`, `'-.'` | `'-'` |
| `linewidth` | Line width in points | Number | `0.8` |

Note: calling `grid()` with no arguments toggles the grid. Passing any line property turns it on.

`axis='x'` draws the vertical lines at the x-axis ticks. `axis='y'` draws the horizontal lines at the y-axis ticks.

## Example

Each snippet runs on its own.

###  Code snippet 1: add a grid

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.grid()
plt.show()
```

###  Code snippet 2: x-axis grid lines

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.grid(axis='x')
plt.show()
```

###  Code snippet 3: y-axis grid lines

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.grid(axis='y')
plt.show()
```

###  Code snippet 4: grid line properties

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.grid(color='green', linestyle='--', linewidth=0.5)
plt.show()
```

###  Code snippet 5: major and minor grid

```python
import matplotlib.pyplot as plt
import numpy as np

x = np.array([80, 85, 90, 95, 100, 105, 110, 115, 120, 125])
y = np.array([240, 250, 260, 270, 280, 290, 300, 310, 320, 330])

plt.title("Sports Watch Data")
plt.xlabel("Average Pulse")
plt.ylabel("Calorie Burnage")
plt.plot(x, y)
plt.minorticks_on()
plt.grid(which='major', linewidth=0.8)
plt.grid(which='minor', linestyle=':', linewidth=0.5)
plt.show()
```

## Security and Privacy

- Grid lines make values easier to read off a chart. If exact values are sensitive, aggregate the data before sharing.
- Check charts for personal or confidential information before publishing.

## Technical Summary

- `plt.grid()` acts on the current axes. The object-oriented equivalent is `ax.grid()`.
- Grid lines follow tick positions, so changing the ticks changes the grid.
- Minor grid lines appear only when minor ticks exist.
- To draw the grid behind bars, call `ax.set_axisbelow(True)`.

## Specifications

| Item | Detail |
|---|---|
| Language | Python 3.11 or later (for Matplotlib 3.11) |
| Library | Matplotlib 3.11 |
| Main module | `matplotlib.pyplot` |
| Line width unit | Points |

## Compatibility

| Technology | Compatibility | Note |
|---|---|---|
| NumPy | Yes | Arrays can be plotted directly |
| pandas | Yes | `plt.grid()` works on charts made with pandas |
| Jupyter Notebook | Yes | Charts appear inside the notebook |
| Style sheets | Yes | Some styles, such as `ggplot`, turn the grid on |
| PNG, PDF, SVG | Yes | Grid lines are included when saved |

## Reference

- Matplotlib Development Team. (n.d.). *matplotlib.pyplot.grid*. Matplotlib. Retrieved December 30, 2026, from https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.grid.html
- W3Schools. (n.d.). *Matplotlib adding grid lines*. Retrieved December 30, 2026, from https://www.w3schools.com/python/matplotlib_grid.asp
