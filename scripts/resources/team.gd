extends Resource
class_name Team

enum TeamColor {
	Red,
	Green,
	Yellow,
	Blue
}
	
var team_names: Array[String] = ["red", "green", "yellow", "blue"]

@export_category("Basic")
@export var id: int = 0
@export var name: TeamColor = TeamColor.Red
@export var color: Color
@export var path: Array[Vector3] = []
@export_category("Pawn positions")
@export var spawn_pos: Vector3
@export var positions: Array[Vector3] = []

func convert_name() -> String:
	return team_names[name]