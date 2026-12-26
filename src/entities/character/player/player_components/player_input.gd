class_name PlayerInput
extends Node


const MOUSE_DEGREES_PER_UNIT: float = 0.0002
const JOYSTICK_DEGREES_PER_UNIT: float = 0.001
const MOBILE_JOYSTICK_MOVEMENT: float = 1.5

signal jump_pressed
signal push_pressed
signal stun_pressed
signal attack_pressed
signal block_pressed
signal block_released
signal run_pressed
signal run_released
signal slide_pressed
signal slide_released

@onready var _camera_pivot: Node3D = $"../CameraPivot"
@onready var _main_game: MainGame = $/root/MainGame


func _ready() -> void:
	Input.set_use_accumulated_input(false)


func _unhandled_input(event: InputEvent) -> void:
	if ControllerManager.input_lock:
		return

	if event is InputEventMouseMotion:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			_mouse_rotate(event)

	if Input.is_action_just_pressed("jump"):
		jump_pressed.emit()
	if Input.is_action_just_pressed("push"):
		push_pressed.emit()
	if Input.is_action_just_pressed("stun"):
		stun_pressed.emit()
	if Input.is_action_just_pressed("attack"):
		attack_pressed.emit()
	if Input.is_action_just_pressed("block"):
		block_pressed.emit()
	if Input.is_action_just_released("block"):
		block_released.emit()
	if Input.is_action_just_pressed("run"):
		run_pressed.emit()
	if Input.is_action_just_released("run"):
		run_released.emit()
	if Input.is_action_just_pressed("slide"):
		slide_pressed.emit()
	if Input.is_action_just_released("slide"):
		slide_released.emit()


func _process(delta: float) -> void:
	_calculate_input_direction(delta)

	if Input.get_connected_joypads().size() > 0:
		_joystick_rotate(Input.get_joy_axis(0, JOY_AXIS_RIGHT_X))

	if Input.is_action_pressed("camera_left"):
		_joystick_rotate(-MOBILE_JOYSTICK_MOVEMENT)
	elif Input.is_action_pressed("camera_right"):
		_joystick_rotate(MOBILE_JOYSTICK_MOVEMENT)


func _mouse_rotate(event: InputEventMouseMotion) -> void:
	var viewport_transform: Transform2D = get_tree().root.get_final_transform()
	var mouse_motion: Vector2 = event.xformed_by(viewport_transform).relative
	
	_camera_pivot.rotate_y(
			-mouse_motion.x *
			_main_game.options.camera_sensitivity *
			_main_game.options.pixelization_level *
			MOUSE_DEGREES_PER_UNIT)


func _joystick_rotate(axis_value: float) -> void:
	_camera_pivot.rotate_y(
			-axis_value *
			_main_game.options.camera_sensitivity *
			_main_game.options.pixelization_level *
			JOYSTICK_DEGREES_PER_UNIT)


func _calculate_input_direction(delta: float) -> void:
	var input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if ControllerManager.input_lock:
		input_vector = Vector2.ZERO
	
	input_vector = input_vector.rotated(-_camera_pivot.rotation.y)

	var direction: Vector3 = (
			Vector3(input_vector.x,0,input_vector.y) * _main_game.player.transform.basis
	).normalized()

	_main_game.player.input_direction = Math.lerpfd(
			_main_game.player.input_direction,
			direction,
			BaseStat.PLAYER.TURNING_SPEED,
			delta
	) * Vector3(1,0,1)
