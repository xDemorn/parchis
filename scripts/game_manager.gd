extends Node3D

@export var board_controller: BoardController

var team_turn: Team = null
var choosen_team: Team = null

@export var pawns: Dictionary = {}

func _on_board_controller_spawn_pawn(pawn: Pawn, starting_position: Vector3) -> void:
	pawn.spawn(starting_position)

func _on_board_controller_move_pawn(pawn: Pawn, steps: int) -> void:
	pass # Replace with function body.

func _on_hud_team_selected(_selected_team: Team) -> void:
	choosen_team = _selected_team

	var teams: Array[Team] = board_controller.get_available_teams()

	for team in teams:
		for point in team.positions:
			var _pawn: Node3D = board_controller.pawn_scene.instantiate()
			_pawn.position = point
			if team.name == choosen_team.name:
				_pawn.clicked.connect(_on_pawn_clicked)
			%pawns.add_child(_pawn)

func _on_pawn_clicked(pawn: Pawn) -> void:
	# setting the clicked pawn to the team's starting position
	pawn.spawn(choosen_team.spawn_pos)

func _on_hud_can_spawn_pawn(steps: int) -> void:
	pass # Replace with function body.
