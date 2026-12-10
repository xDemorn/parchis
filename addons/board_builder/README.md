# Board Builder

Editor plugin that opens a standalone window with an 11 x 11 2D grid backed by
`Vector3i` cell coordinates.

## Usage

Enable the plugin in **Project > Project Settings > Plugins**, then open the window with
the **Board Builder** button in the editor toolbar or **Project > Tools > Board Builder**.

- Click a cell to mark it, click again to unmark it.
- **Layer (z)** picks the z component used for new cells. The visible grid never changes;
  cells marked on other layers get a small amber corner dot, and only the current layer's
  cells are filled blue.
- **Clear layer** unmarks the current layer, **Clear all** unmarks everything.
- **Copy coordinates** copies the GDScript array of `Vector3i` to the clipboard (the text
  box is editable, so it can be adjusted first).
- The bottom label shows the full `(x, y, z)` coordinate under the mouse pointer.

## Coordinates

Cells are addressed from -5 to 5 on the x and y axes, so the centre cell of the grid is
`(0, 0, z)`; it is tinted amber and the axes cross at its centre. `x` grows to the right
and `y` grows downwards, matching Godot's 2D axes. `z` is the layer selected in the
window (any integer), `0` by default, and is part of the cell key `(x, y, z)`.

The copied output is a ready-to-use literal, e.g.:

```gdscript
@export var cells: Array[Vector3i] = [Vector3i(-5, -5, 0), Vector3i(0, 0, 0)]
```

Note: the `Control` used to draw the grid uses `Vector2` for canvas pixel positions only;
all board coordinates are `Vector3i`.
