extends Camera3D

@export var target: Marker3D
@export var distance := 8.0
@export var min_distance := 2.0
@export var max_distance := 20.0
@export var rotate_speed := 0.005
@export var zoom_speed := 0.5
@export_range(-89, 89) var min_pitch_deg := -80.0
@export_range(-89, 89) var max_pitch_deg := 60.0

var yaw := 0.0
var pitch := deg_to_rad(-20.0)  # negative = camera sits above the target

# TODO: change controls to Input.is_action_pressed("orbit")

func _unhandled_input(event: InputEvent) -> void:
	# Hold right mouse button and drag to orbit
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE):
		yaw -= event.relative.x * rotate_speed
		pitch = clampf(pitch - event.relative.y * rotate_speed,
				deg_to_rad(min_pitch_deg), deg_to_rad(max_pitch_deg))

	# Scroll wheel to zoom
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			distance = maxf(distance - zoom_speed, min_distance)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			distance = minf(distance + zoom_speed, max_distance)

func _process(_delta: float) -> void:
	if target == null:
		return
	var offset := Basis.from_euler(Vector3(pitch, yaw, 0.0)) * Vector3(0, 0, distance)
	global_position = target.global_position + offset
	look_at(target.global_position)