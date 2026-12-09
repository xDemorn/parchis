extends Resource
class_name Team

const MAX_POSITIONS: int = 44

@export var name: String = "Sample team"
@export var path: Array[Vector3] = []:
	set(value):
		path = value
		path.resize(MAX_POSITIONS)
@export_category("Pawn positions")
@export var spawn_pos: Vector3
@export var positions: Array[Vector3] = []:
	set(value):
		positions = value
		positions.resize(4)
		
func get_spawn_position():
	return spawn_pos