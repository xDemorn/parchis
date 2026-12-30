extends Node3D

@export var match_controller: Match

var team_turn: Team = null
var chosen_team: Team = null
var player_pawns: Array[Pawn] = []

func _on_match_spawn_pawn(pawn: Pawn, starting_position: Vector3) -> void:
	pawn.spawn(starting_position)

func _on_match_move_pawn(pawn: Pawn, steps: int) -> void:
	pass # Replace with function body.

func _on_hud_team_selected(_selected_team: Team, active_teams: Array[Team]) -> void:
	chosen_team = _selected_team

	for team in active_teams:
		for point in team.positions:
			var _pawn: Pawn = match_controller.pawn_scene.instantiate()
			_pawn.position = point
			
			# only allow clicking to the team the user chose
			if team.id == chosen_team.id:
				_pawn.clicked.connect(_on_pawn_clicked)

				# lets add the player pawns to a list so we can keep track of them
				player_pawns.push_back(_pawn)
				
			_pawn.apply_color(team.color)
			%pawns.add_child(_pawn)

func _on_pawn_clicked(pawn: Pawn) -> void:
	# if cant be selected do nothing
	if not pawn.selectable:
		return
	
	if not pawn.is_on_board:
		# setting the clicked pawn to the team's starting position
		pawn.spawn(chosen_team.path[0])
	else:
		var begin: int = pawn.steps_made + 1
		var end: int = begin + pawn.steps
		
		var cells: Array[Vector3] = chosen_team.path.slice(begin, end)
		pawn.move(cells)
	
	# once clicked on the desired pawn we can set them to not selectable again
	for _pawn in player_pawns:
		_pawn.selectable = false

func _on_hud_dice_thrown(steps: int) -> void:
	print("can do %d moves" % steps)

	# TODO: once when the AI for the other pawns is done check if the player already has a pawn on the board, if it has only allow 1 throw if it doesnt have any or is at home allow 3 throws
	# if the throw equals match_controller.rules.leave_number allow the player to choose which pawn put on the board
	# for now it only checks if the generated number equals to the rule leave number
	
	var a: bool = has_pawn_on_board()
	
	if not a:
		if steps == match_controller.rules.leave_number:
			print("can move a pawn")
			
			# lets make the pawns selectable
			# TODO: check if a pawn can be selectable first, for when it has another pawn in front or something like that or it can move that many cells
			for pawn in player_pawns:
				pawn.selectable = true

	for pawn in player_pawns:
		pawn.selectable = true
		pawn.steps = steps

func has_pawn_on_board() -> bool:
	var found: bool = false

	for pawn in player_pawns:
		if pawn.is_on_board:
			found = true
			break
	
	return found