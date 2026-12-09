extends CanvasLayer

@export var team_container: VBoxContainer

func _on_btn_throw_dice_pressed() -> void:
	var value: int = randi() % 6 + 1
	print("value:", value)

func _on_btn_red_pressed() -> void:
	var spawns: Array[Vector3] = %BoardController.red_team.positions
	print(spawns)
	
	for point in spawns:
		var _pawn: Node3D = %BoardController.pawn_scene.instantiate()
		_pawn.position = point
		%pawns.add_child(_pawn)
		
	# hide the container with the buttons
	team_container.hide()