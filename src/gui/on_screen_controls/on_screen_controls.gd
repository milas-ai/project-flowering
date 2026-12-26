extends Control


const RUN_THRESHOLD: float = 0.8

var _is_running: bool = false

@onready var _movement_joystick = %MovementJoystick
@onready var _stun_button = %StunTouchButton
@onready var _attack_button = %AttackTouchButton
@onready var _push_button = %PushTouchButton
@onready var _slide_button = %SlideTouchButton
@onready var _block_button = %BlockTouchButton


func _ready() -> void:
	_movement_joystick.released.connect(_on_movement_joystick_released)


func _process(_delta: float) -> void:
	var stick_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var should_run := stick_vector.length() >= RUN_THRESHOLD
	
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


func _on_player_update_items(items: int) -> void:
	_stun_button.show()
	_attack_button.show()
	_push_button.show()
	_slide_button.show()
	_block_button.show()

	if items < BaseStat.PLAYER.ITEMS.FIREFLY:
		_stun_button.hide()
	if items < BaseStat.PLAYER.ITEMS.SCISSORS:
		_attack_button.hide()
		_push_button.hide()
	if items < BaseStat.PLAYER.ITEMS.BOTTLE_CAP:
		_slide_button.hide()
		_block_button.hide()
