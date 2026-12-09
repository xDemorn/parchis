@icon ("res://addons/at-icons/node3d/chess_pawn.svg")
extends Node3D
class_name Pawn

@export var color: EColor = EColor.NotAssigned
@export var boardPosition: int = -1

enum EColor {
	NotAssigned,
	Red,
	Blue,
	Yellow,
	Green
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
