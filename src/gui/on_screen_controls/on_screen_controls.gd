extends Control


var _is_running: bool = false

@onready var _movement_joystick = %MovementJoystick


func _ready() -> void:
	_movement_joystick.released.connect(_on_movement_joystick_released)


func _process(_delta: float) -> void:
	var stick_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var should_run := stick_vector.length() >= 0.9
	
	if should_run != _is_running:
		_is_running = should_run
		_emit_run_action(_is_running)


func _on_movement_joystick_released(_final_vector: Vector2) -> void:
	if _is_running:
		_is_running = false
		_emit_run_action(false)


func _emit_run_action(pressed: bool) -> void:
	var input_event := InputEventAction.new()
	input_event.action = "run"
	input_event.pressed = pressed
	Input.parse_input_event(input_event)
