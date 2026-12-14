extends Node3D

@export var board_controller: BoardController

var team_turn: Team = null
var chosen_team: Team = null

@export var _pawns: Dictionary = {}

func _on_board_controller_spawn_pawn(pawn: Pawn, starting_position: Vector3) -> void:
	pawn.spawn(starting_position)

func _on_board_controller_move_pawn(pawn: Pawn, steps: int) -> void:
	pass # Replace with function body.

func _on_hud_team_selected(_selected_team: Team, active_teams: Array[Team]) -> void:
	chosen_team = _selected_team
	
	print(active_teams)

	for team in active_teams:
		for point in team.positions:
			var _pawn: Pawn = board_controller.pawn_scene.instantiate()
			_pawn.position = point
			if team.id == chosen_team.id:
				_pawn.clicked.connect(_on_pawn_clicked)
				
			_pawn.apply_color(team.color)
			%pawns.add_child(_pawn)

func _on_pawn_clicked(pawn: Pawn) -> void:
	# if cant be selected do nothing
	if not pawn.selectable:
		return

	# setting the clicked pawn to the team's starting position
	pawn.spawn(chosen_team.spawn_pos)
	
	_pawns[chosen_team.spawn_pos] = pawn

func _on_hud_can_spawn_pawn(steps: int) -> void:
	pass # Replace with function body.
