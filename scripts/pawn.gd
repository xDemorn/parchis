@icon ("res://addons/at-icons/node3d/chess_pawn.svg")
extends Node3D
class_name Pawn

@export var mesh: MeshInstance3D
@export var hover_material: ShaderMaterial

signal clicked(pawn: Pawn)
	
var current_position: Vector3
var is_on_board: bool = false
var selectable: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_position = Vector3(-1, -1, -1)

func spawn(new_position: Vector3) -> void:
	current_position = new_position
	is_on_board = true

	position = current_position
	
func apply_color(color: Color) -> void:
	mesh.set_instance_shader_parameter("pawn_color", color)

func move_to(position: Vector3) -> void:
	print("[pawn.gd] TODO: move_to")

func _on_area_3d_mouse_exited() -> void:
	mesh.material_overlay = null

func _on_area_3d_mouse_entered() -> void:
	if selectable:
		mesh.material_overlay = hover_material


func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is not InputEventMouseButton or not event.is_pressed() or event.button_index != MOUSE_BUTTON_LEFT:
		return

	clicked.emit(self)
