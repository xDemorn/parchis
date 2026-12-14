extends CanvasLayer

@export var board_controller: BoardController
@export var team_container: VBoxContainer

signal team_selected(team: Team)
signal can_spawn_pawn(steps: int)

func _on_btn_throw_dice_pressed() -> void:
	var value: int = randi() % 6 + 1
	print("dice value:", value)

	# TODO: check if the player already has a pawn on the board, if it has only allow 1 throw if it doesnt have any or is at home allow 3 throws
	# if the throw equals board_controller.rules.leave_number allow the player to choose which pawn put on the board
	# for now it only checks if the generated number equals to the rule leave number
	if value == board_controller.rules.leave_number:
		can_spawn_pawn.emit(value)

func _on_btn_red_pressed() -> void:
	# hide the container with the buttons
	team_container.hide()

	team_selected.emit(board_controller.red_team)

func _on_btn_yellow_pressed() -> void:
	# hide the container with the buttons
	team_container.hide()

	team_selected.emit(board_controller.yellow_team)

func _on_btn_blue_pressed() -> void:
	# hide the container with the buttons
	team_container.hide()

	team_selected.emit(board_controller.blue_team)

func _on_btn_green_pressed() -> void:
	# hide the container with the buttons
	team_container.hide()

	team_selected.emit(board_controller.green_team)
