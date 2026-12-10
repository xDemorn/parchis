@tool
extends Window

const Grid := preload("res://addons/board_builder/board_grid.gd")

@onready var _grid: Grid = $Layout/GridCenter/Grid
@onready var _selected_label: Label = $Layout/Header/SelectedCount
@onready var _layer_spin: SpinBox = $Layout/Footer/LayerSpin
@onready var _hover_label: Label = $Layout/Footer/HoverLabel
@onready var _clear_button: Button = $Layout/Footer/ClearButton
@onready var _clear_all_button: Button = $Layout/Footer/ClearAllButton
@onready var _copy_button: Button = $Layout/Footer/CopyButton
@onready var _output: TextEdit = $Layout/Output


func _ready() -> void:
	initial_position = WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN
	close_requested.connect(hide)
	_grid.selection_changed.connect(_on_selection_changed)
	_grid.cell_hovered.connect(_on_cell_hovered)
	_layer_spin.value_changed.connect(_on_layer_changed)
	_clear_button.pressed.connect(_grid.clear_layer)
	_clear_all_button.pressed.connect(_grid.clear_selection)
	_copy_button.pressed.connect(_copy_coordinates)
	_refresh_output()


func _on_selection_changed(coordinates: Array[Vector3i]) -> void:
	var amount := coordinates.size()
	_selected_label.text = "%d cell%s selected" % [amount, "" if amount == 1 else "s"]
	_refresh_output()


func _on_layer_changed(layer: float) -> void:
	_grid.set_layer(int(layer))


func _on_cell_hovered(coordinate: Vector3i) -> void:
	if coordinate == Grid.INVALID:
		_hover_label.text = "Hover: –"
	else:
		_hover_label.text = "Hover: (%d, %d, %d)" % [coordinate.x, coordinate.z, coordinate.y]


func _refresh_output() -> void:
	var parts: PackedStringArray = []
	for coordinate: Vector3i in _grid.selected_coordinates():
		parts.append("Vector3i(%d, %d, %d)" % [coordinate.x, coordinate.z, coordinate.y])
	_output.text = "[%s]" % ", ".join(parts)


func _copy_coordinates() -> void:
	DisplayServer.clipboard_set(_output.text)
	_copy_button.text = "Copied!"
	await get_tree().create_timer(1.0).timeout
	if is_instance_valid(_copy_button):
		_copy_button.text = "Copy coordinates"
