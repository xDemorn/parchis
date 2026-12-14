@tool
extends Window

const Grid := preload("res://addons/board_builder/board_grid.gd")

@onready var _grid: Grid = $Layout/GridCenter/Grid
@onready var _selected_label: Label = $Layout/Header/SelectedCount
@onready var _hover_label: Label = $Layout/Footer/HoverLabel
@onready var _rotate_button: Button = $Layout/Footer/RotateButton
@onready var _clear_button: Button = $Layout/Footer/ClearButton
@onready var _copy_button: Button = $Layout/Footer/CopyButton
@onready var _output: TextEdit = $Layout/Output


func _ready() -> void:
	initial_position = WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN
	close_requested.connect(hide)
	_grid.selection_changed.connect(_on_selection_changed)
	_grid.cell_hovered.connect(_on_cell_hovered)
	_rotate_button.pressed.connect(_grid.rotate_selection_clockwise)
	_clear_button.pressed.connect(_grid.clear_selection)
	_copy_button.pressed.connect(_copy_coordinates)
	_refresh_output()


func _on_selection_changed(coordinates: Array[Vector3]) -> void:
	var amount := coordinates.size()
	_selected_label.text = "%d cell%s selected" % [amount, "" if amount == 1 else "s"]
	_refresh_output()


func _on_cell_hovered(coordinate: Vector3) -> void:
	if coordinate == Grid.INVALID:
		_hover_label.text = "Hover: –"
	else:
		_hover_label.text = "Hover: (%d, %d, %d)" % [
				int(coordinate.x), int(coordinate.z), int(coordinate.y)]


func _refresh_output() -> void:
	var parts: PackedStringArray = []
	for coordinate: Vector3 in _grid.selected_coordinates():
		# Grid (x, y) maps to world (x, 0, y), matching the 3D board in the scene.
		parts.append("Vector3(%d, %d, %d)" % [
				int(coordinate.x), int(coordinate.z), int(coordinate.y)])
	_output.text = "[%s]" % ", ".join(parts)


func _copy_coordinates() -> void:
	DisplayServer.clipboard_set(_output.text)
	_copy_button.text = "Copied!"
	await get_tree().create_timer(1.0).timeout
	if is_instance_valid(_copy_button):
		_copy_button.text = "Copy coordinates"
