extends Resource
class_name Team

@export var name: String = "Sample team"
@export var path: Array[Vector3] = []
@export_category("Pawn positions")
@export var spawn_pos: Vector3
@export var positions: Array[Vector3] = []