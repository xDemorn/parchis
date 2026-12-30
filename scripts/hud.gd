extends CanvasLayer

@export var match_controller: Match
@export var team_container: VBoxContainer
@export var btn_play: Button
@export var lbl_fps: Label

signal team_selected(team: Team, active_teams: Array [Team])
signal can_spawn_pawn(steps: int) # TODO: rework or remove

signal dice_thrown(steps: int)

var _selected_team: Team = null
var _teams_active: Dictionary = {}

func _ready() -> void:
	_teams_active[match_controller.red_team] = true
	_teams_active[match_controller.green_team] = false
	_teams_active[match_controller.yellow_team] = false
	_teams_active[match_controller.blue_team] = false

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
	dice_thrown.emit(randi() % 6 + 1)

func _on_btn_red_pressed() -> void:
	_selected_team = match_controller.red_team

	update_play_text()

func _on_btn_yellow_pressed() -> void:
	_selected_team = match_controller.yellow_team

	update_play_text()

func _on_btn_blue_pressed() -> void:
	_selected_team = match_controller.blue_team

	update_play_text()

func _on_btn_green_pressed() -> void:
	_selected_team = match_controller.green_team
	
	update_play_text()

func _on_check_red_toggled(toggled_on: bool) -> void:
	_teams_active[match_controller.red_team] = toggled_on

func _on_check_green_toggled(toggled_on: bool) -> void:
	_teams_active[match_controller.green_team] = toggled_on

func _on_check_yellow_toggled(toggled_on: bool) -> void:
	_teams_active[match_controller.yellow_team] = toggled_on

func _on_check_blue_toggled(toggled_on: bool) -> void:
	_teams_active[match_controller.blue_team] = toggled_on


func _on_btn_play_pressed() -> void:
	team_container.hide()

	team_selected.emit(_selected_team, get_active_teams())


func _on_fps_counter_timeout() -> void:
	lbl_fps.text = "%d fps" % Engine.get_frames_per_second()
