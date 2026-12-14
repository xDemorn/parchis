# Board Builder

Editor plugin that opens a standalone window with an 11 x 11 2D grid backed by
`Vector3` cell coordinates.

## Usage

Enable the plugin in **Project > Project Settings > Plugins**, then open the window with
the **Board Builder** button in the editor toolbar or **Project > Tools > Board Builder**.

- Click a cell to mark it, click again to unmark it. The marks form an ordered path in
  click order, which is the order used in the copied output.
- **Rotate clockwise** rotates the whole path 90 degrees clockwise around the centre
  `(0, 0)`. Cell i of the path becomes rotated cell i, so the path order is preserved.
  Click it repeatedly for 180 / 270 degrees, or to get back to the start.
  This is handy for marking one team's cells (e.g. red) and rotating them into another
  team's cells (e.g. green).
- **Clear** unmarks everything; **Copy coordinates** copies the GDScript array of
  `Vector3` to the clipboard (the text box is editable, so it can be adjusted first).
- The bottom label shows the `(x, z, y)` coordinate under the mouse pointer.
- The board cells are tinted with the team colours (red, yellow, blue, green) to match
  the board mesh in the scene. Marked cells turn blue on top of that layout.

## Coordinates

Cells are addressed from -5 to 5 on the x and y axes, so the centre cell of the grid is
`(0, 0, 0)`; it is tinted amber and the axes cross at its centre. `x` grows to the right
and `y` grows downwards, matching Godot's 2D axes. `z` is always `0` — there is a single
layer.

Rotation maps `(x, y)` to `(-y, x)`, which is clockwise on screen (where y grows down),
and leaves `z` untouched. Coordinates are integer-valued floats.

Grid `(x, y)` maps to world `(x, 0, y)` — the 3D board lies on the XZ plane. The copied
output is a ready-to-use literal in click order, e.g.:

```gdscript
@export var cells: Array[Vector3] = [Vector3(-5, 0, -5), Vector3(0, 0, 0)]
```

Note: the `Control` used to draw the grid uses `Vector2` for canvas pixel positions only;
all board coordinates are `Vector3`.
