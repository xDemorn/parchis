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

func _ready() -> void:
	pass