extends CanvasLayer

@export var board_controller: BoardController
@export var team_container: VBoxContainer
@export var btn_play: Button

signal team_selected(team: Team, active_teams: Array [Team])
signal can_spawn_pawn(steps: int)

var _selected_team: Team = null
var _teams_active: Dictionary = {}

func _ready() -> void:
	_teams_active[board_controller.red_team] = true
	_teams_active[board_controller.green_team] = true
	_teams_active[board_controller.yellow_team] = true
	_teams_active[board_controller.blue_team] = true

func get_active_teams() -> Array[Team]:
	var teams: Array[Team] = []
	
	for team in _teams_active:
		if _teams_active[team]:
			teams.push_back(team)
	
	return teams

func update_play_text():
	btn_play.text = "PLAY as the %s team" % [_selected_team.convert_name()]
	
	if btn_play.disabled:
		btn_play.disabled = false

func _on_btn_throw_dice_pressed() -> void:
	var value: int = randi() % 6 + 1
	print("dice value:", value)

	# TODO: check if the player already has a pawn on the board, if it has only allow 1 throw if it doesnt have any or is at home allow 3 throws
	# if the throw equals board_controller.rules.leave_number allow the player to choose which pawn put on the board
	# for now it only checks if the generated number equals to the rule leave number
	if value == board_controller.rules.leave_number:
		can_spawn_pawn.emit(value)

func _on_btn_red_pressed() -> void:
	_selected_team = board_controller.red_team

	update_play_text()

func _on_btn_yellow_pressed() -> void:
	_selected_team = board_controller.yellow_team

	update_play_text()

func _on_btn_blue_pressed() -> void:
	_selected_team = board_controller.blue_team

	update_play_text()

func _on_btn_green_pressed() -> void:
	_selected_team = board_controller.green_team
	
	update_play_text()

func _on_check_red_toggled(toggled_on: bool) -> void:
	_teams_active[board_controller.red_team] = toggled_on

func _on_check_green_toggled(toggled_on: bool) -> void:
	_teams_active[board_controller.green_team] = toggled_on

func _on_check_yellow_toggled(toggled_on: bool) -> void:
	_teams_active[board_controller.yellow_team] = toggled_on

func _on_check_blue_toggled(toggled_on: bool) -> void:
	_teams_active[board_controller.blue_team] = toggled_on


func _on_btn_play_pressed() -> void:
	team_container.hide()

	team_selected.emit(_selected_team, get_active_teams())
