@icon ("res://addons/at-icons/node3d/chess_pawn.svg")
extends Node3D
class_name Pawn

const STEP_DURATION: float = 0.25

@export var mesh: MeshInstance3D
@export var hover_material: ShaderMaterial

signal clicked(pawn: Pawn)
	
var current_position: Vector3
var is_on_board: bool = false
var selectable: bool = false
var steps: int = -1 # -1 is to not move
var steps_made: int = 0

var _move_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_position = Vector3(-1, -1, -1)

func spawn(new_position: Vector3) -> void:
	current_position = new_position
	is_on_board = true

	position = current_position
	
func apply_color(color: Color) -> void:
	mesh.set_instance_shader_parameter("pawn_color", color)
	
func move(positions: Array[Vector3]):
	# if its empty we do nothing, but this shouldnt happen so...
	if positions.is_empty():
		return

	# Two live tweens on `position` would fight over it
	if _move_tween and _move_tween.is_running():
		_move_tween.kill()

	_move_tween = create_tween()
	_move_tween.set_trans(Tween.TRANS_SINE)
	_move_tween.set_ease(Tween.EASE_IN_OUT)

	for target in positions:
		_move_tween.tween_property(self, "position", target, STEP_DURATION)
		_move_tween.tween_callback(_on_step_finished.bind(target))

	_move_tween.tween_callback(_on_move_finished)  # your "other function"

func _on_step_finished(target: Vector3) -> void:
	current_position = target
	steps_made += 1
	
func _on_move_finished():
	pass

func _on_area_3d_mouse_exited() -> void:
	mesh.material_overlay = null

func _on_area_3d_mouse_entered() -> void:
	if selectable:
		mesh.material_overlay = hover_material

func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is not InputEventMouseButton or not event.is_pressed() or event.button_index != MOUSE_BUTTON_LEFT:
		return

	clicked.emit(self)
