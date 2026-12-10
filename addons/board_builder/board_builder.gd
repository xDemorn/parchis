@tool
extends EditorPlugin

const WINDOW_SCENE := preload("res://addons/board_builder/board_builder_window.tscn")
const MENU_ITEM := "Board Builder"

var _window: Window
var _toolbar_button: Button

func _enter_tree() -> void:
	_toolbar_button = Button.new()
	_toolbar_button.text = "Board Builder"
	_toolbar_button.tooltip_text = "Open the 11 x 11 board builder window"
	_toolbar_button.flat = true
	_toolbar_button.pressed.connect(_open_window)
	add_control_to_container(CONTAINER_TOOLBAR, _toolbar_button)
	add_tool_menu_item(MENU_ITEM, _open_window)

func _exit_tree() -> void:
	remove_tool_menu_item(MENU_ITEM)
	if is_instance_valid(_toolbar_button):
		remove_control_from_container(CONTAINER_TOOLBAR, _toolbar_button)
		_toolbar_button.queue_free()
	_toolbar_button = null
	if is_instance_valid(_window):
		_window.queue_free()
	_window = null

func _open_window() -> void:
	if not is_instance_valid(_window):
		_window = WINDOW_SCENE.instantiate() as Window
		_window.transient = true
		EditorInterface.get_base_control().add_child(_window)
	_window.popup_centered()
	_window.grab_focus()
