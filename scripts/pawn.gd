@icon ("res://addons/at-icons/node3d/chess_pawn.svg")
extends Node3D
class_name Pawn

enum EColor {
	NotAssigned,
	Red,
	Blue,
	Yellow,
	Green
}

@export var color: EColor = EColor.NotAssigned
@export var boardPosition: int = -1
	
var current_position: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_position = Vector3(-1, -1, -1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
