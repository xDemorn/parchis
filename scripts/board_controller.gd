@icon ("res://addons/at-icons/node/checkerboard.svg")
extends Node
class_name BoardController

@export var rules: GameRules
@export var pawn_scene: PackedScene
@export_category("Teams")
@export var red_team: Team
@export var green_team: Team
@export var yellow_team: Team
@export var blue_team: Team

signal spawn_pawn(pawn: Pawn, starting_position: Vector3)
signal move_pawn(pawn: Pawn, steps: int)

func _ready() -> void:
	assert(red_team.positions.size() == 4, "Red team must have exactly 4 positions.")
	assert(green_team.positions.size() == 4, "Green team must have exactly 4 positions.")
	assert(yellow_team.positions.size() == 4, "Yellow team must have exactly 4 positions.")
	assert(blue_team.positions.size() == 4, "Blue team must have exactly 4 positions.")
	
	assert(red_team.path.size() == 44, "Red team must have exactly 44 cells.")
	assert(green_team.path.size() == 44, "Green team must have exactly 44 cells.")
	assert(yellow_team.path.size() == 44, "Yellow team must have exactly 44 cells.")
	assert(blue_team.path.size() == 44, "Blue team must have exactly 44 cells.")
