@tool
extends Control
## An 11 x 11 grid of cells where the centre cell is the coordinate (0, 0, layer).
## The z component is the layer chosen in the window; the visible grid never changes.
## Click a cell to mark it; the marked coordinates can be copied from the window.

signal cell_toggled(coordinate: Vector3i, selected: bool)
signal cell_hovered(coordinate: Vector3i)
signal selection_changed(coordinates: Array[Vector3i])
signal layer_changed(layer: int)

const GRID_SIZE := 11
const HALF := 5
const CELL_SIZE := 48.0
const INVALID := Vector3i(2147483647, 2147483647, 2147483647)

const EVEN_COLOR := Color(0.16, 0.17, 0.21)
const ODD_COLOR := Color(0.19, 0.20, 0.25)
const GRID_COLOR := Color(0.36, 0.39, 0.46)
const TEXT_COLOR := Color(0.72, 0.76, 0.84)
const AXIS_COLOR := Color(0.95, 0.72, 0.30)
const CENTER_COLOR := Color(0.34, 0.29, 0.16)
const SELECTED_COLOR := Color(0.24, 0.55, 0.80)
const OTHER_LAYER_COLOR := Color(0.95, 0.72, 0.30, 0.55)
const HOVER_COLOR := Color(1.0, 1.0, 1.0)

# teams colors
const RED_COLOR := Color(0.8, 0.2, 0.2)
const GREEN_COLOR := Color(0.2, 0.8, 0.2)
const YELLOW_COLOR := Color(0.8, 0.8, 0.2)
const BLUE_COLOR := Color(0.2, 0.2, 0.8)

var _selected: Dictionary = {}
var _hovered := INVALID
var _layer := 0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	custom_minimum_size = Vector2(GRID_SIZE, GRID_SIZE) * CELL_SIZE


func _notification(what: int) -> void:
	if what == NOTIFICATION_MOUSE_EXIT:
		_hovered = INVALID
		queue_redraw()
		cell_hovered.emit(INVALID)


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var coordinate := _coordinate_at(event.position)
		if coordinate != _hovered:
			_hovered = coordinate
			queue_redraw()
			cell_hovered.emit(coordinate)
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			toggle_cell(_coordinate_at(event.position))


func _draw() -> void:
	var font := ThemeDB.fallback_font
	var font_size := 9
	var grid_px := GRID_SIZE * CELL_SIZE

	# Cells marked on another layer get a small corner dot instead of a full fill.
	var other_layer_cells: Dictionary = {}
	for key: Vector3i in _selected:
		if key.z != _layer:
			other_layer_cells[Vector2i(key.x, key.y)] = true

	for gy in range(GRID_SIZE):
		for gx in range(GRID_SIZE):
			var origin := Vector2(gx, gy) * CELL_SIZE
			var cell := Rect2(origin, Vector2(CELL_SIZE, CELL_SIZE))
			var coordinate := Vector3i(gx - HALF, gy - HALF, _layer)

			var _x = coordinate.x
			var _y = coordinate.y

			var color := EVEN_COLOR
			if (gx + gy) % 2 == 1:
				color = ODD_COLOR
			if _x == 0 and _y == 0:
				color = CENTER_COLOR
			if _x == 0 and _y < 0 and _y > -5 or _x == 1 and _y == -5 or _x >= 4 and _x <= 5 and _y <= -4 and _y >= -5:
				color = RED_COLOR
			if _x == 0 and _y > 0 and _y < 5 or _x == -1 and _y == 5 or _x >= -5 and _x <= -4 and _y >= 4 and _y <= 5:
				color = GREEN_COLOR
			if _x < 0 and _y == 0 and _x > -5 or _x == -5 and _y == -1 or _x >= -5 and _x <= -4 and _y <= -4 and _y >= -5:
				color = YELLOW_COLOR
			if _x > 0 and _y == 0 and _x < 5 or _x == 5 and _y == 1 or _x >= 4 and _x <= 5 and _y >= 4 and _y <= 5:
				color = BLUE_COLOR
			if _selected.has(coordinate):
				color = SELECTED_COLOR
			draw_rect(cell, color)
			draw_rect(cell, GRID_COLOR, false, 1.0)
			if other_layer_cells.has(Vector2i(coordinate.x, coordinate.y)):
				draw_circle(origin + Vector2(CELL_SIZE - 7, 7), 3.0, OTHER_LAYER_COLOR)

	# Axes crossing exactly at the centre of the (0, 0, layer) cell.
	var middle := (HALF + 0.5) * CELL_SIZE
	draw_line(Vector2(middle, 0), Vector2(middle, grid_px), AXIS_COLOR, 1.0)
	draw_line(Vector2(0, middle), Vector2(grid_px, middle), AXIS_COLOR, 1.0)
	draw_circle(Vector2(middle, middle), 4.0, AXIS_COLOR)

	# Labels last so they stay readable on top of the axes.
	for gy in range(GRID_SIZE):
		for gx in range(GRID_SIZE):
			var coordinate := Vector3i(gx - HALF, gy - HALF, _layer)
			# Cells stay labelled with (x, y); the active z is shown in the window.
			var label := "(%d, %d)" % [coordinate.x, coordinate.y]
			var label_color := AXIS_COLOR if coordinate.x == 0 and coordinate.y == 0 else TEXT_COLOR
			draw_string(font, Vector2(gx, gy) * CELL_SIZE + Vector2(4, 13), label,
					HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, label_color)

	if _hovered != INVALID:
		var origin := Vector2(_hovered.x + HALF, _hovered.y + HALF) * CELL_SIZE
		draw_rect(Rect2(origin + Vector2(1, 1),
				Vector2(CELL_SIZE - 2, CELL_SIZE - 2)), HOVER_COLOR, false, 2.0)


func _coordinate_at(position: Vector2) -> Vector3i:
	var cell := Vector2i(int(floor(position.x / CELL_SIZE)),
			int(floor(position.y / CELL_SIZE)))
	if cell.x < 0 or cell.x >= GRID_SIZE or cell.y < 0 or cell.y >= GRID_SIZE:
		return INVALID
	return Vector3i(cell.x - HALF, cell.y - HALF, _layer)


func set_layer(layer: int) -> void:
	if layer == _layer:
		return
	_layer = layer
	_hovered = INVALID
	queue_redraw()
	cell_hovered.emit(INVALID)
	layer_changed.emit(_layer)


func get_layer() -> int:
	return _layer


func toggle_cell(coordinate: Vector3i) -> void:
	if absi(coordinate.x) > HALF or absi(coordinate.y) > HALF:
		return
	var is_selected := not _selected.has(coordinate)
	if is_selected:
		_selected[coordinate] = true
	else:
		_selected.erase(coordinate)
	queue_redraw()
	cell_toggled.emit(coordinate, is_selected)
	selection_changed.emit(selected_coordinates())


func clear_selection() -> void:
	_selected.clear()
	queue_redraw()
	selection_changed.emit(selected_coordinates())


func clear_layer() -> void:
	for coordinate: Vector3i in _selected.keys():
		if coordinate.z == _layer:
			_selected.erase(coordinate)
	queue_redraw()
	selection_changed.emit(selected_coordinates())


func selected_coordinates() -> Array[Vector3i]:
	var coordinates: Array[Vector3i] = []
	for coordinate: Vector3i in _selected.keys():
		coordinates.append(coordinate)
	coordinates.sort_custom(func(a: Vector3i, b: Vector3i) -> bool:
		if a.z != b.z:
			return a.z < b.z
		if a.y != b.y:
			return a.y < b.y
		return a.x < b.x)
	return coordinates
