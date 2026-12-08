class_name StateStompPhase
extends State


const FREEZE_TIME: float = 0.25

var _side_stomp_in_process: bool
var _center_stomp_in_process: bool
var _warm_up_in_process: bool
var _light_tween: Tween
var _last_player_position: Vector3

@onready var _center_radius: float = body.get_node("StageTerrain/CenterArea/CollisionShape3D").shape.radius


func enter() -> void:
	_center_stomp_in_process = false
	_side_stomp_in_process = false
	_warm_up_in_process = false
	body.drop_stone(_pick_random_center_position())


func update(_delta: float) -> void:
	if not _side_stomp_in_process:
		_side_stomp()
	if not _center_stomp_in_process:
		if body.player_on_center_area:
			_begin_center_stomp()
	else:
		if not body.player_on_center_area:
			_cancel_center_stomp()
		else:
			if _warm_up_in_process:
				_last_player_position = body.player.global_transform.origin
				body.stomp_light_center.position.x = _last_player_position.x
				body.stomp_light_center.position.z = _last_player_position.z


func exit() -> void:
	_cancel_center_stomp()


func _begin_center_stomp() -> void:
	_center_stomp_in_process = true
	body.spider_leg_center.process_mode = Node3D.PROCESS_MODE_INHERIT
	body.spider_leg_center.reset()

	_warm_up_in_process = true
	body.stomp_light_center.position.y = 0.0
	_light_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_light_tween.tween_property(body.stomp_light_center, "position:y", 6.67, BaseStat.BOSS.STOMP_WARMUP_TIME/2.0)
	
	get_tree().create_timer(BaseStat.BOSS.STOMP_WARMUP_TIME/2.0 - FREEZE_TIME).timeout.connect(
			func():
				if _center_stomp_in_process:
					_warm_up_in_process = false)

	_light_tween.finished.connect(
			func():
				if _center_stomp_in_process:
					_center_stomp())


func _center_stomp() -> void:
	body.spider_leg_center.position = _last_player_position
	body.spider_leg_center.rotation.y = randf_range(0.0, 2*PI)
	body.spider_leg_center.show()
	body.spider_leg_center.stomp()
	await get_tree().create_timer(0.27).timeout
	ParticleSystem.play(ParticleID.RAISE_DUST_BIG, _last_player_position + Vector3.UP * 0.25)
	body.stomp_light_center.position.y = 0.0
	await get_tree().create_timer(BaseStat.BOSS.STOMP_COOLDOWN).timeout
	body.spider_leg_center.process_mode = Node3D.PROCESS_MODE_DISABLED
	body.spider_leg_center.hide()
	_center_stomp_in_process = false


func _side_stomp() -> void:
	var angle: float = _pick_random_close_angle()
	var position: Vector3 = Vector3(cos(angle), 0.0, sin(angle)) * 20.0
	_side_stomp_in_process = true
	await body.stomp(body.spider_leg_side, body.stomp_light_side, position, PI/2 - angle)
	_side_stomp_in_process = false


func _cancel_center_stomp() -> void:
	_center_stomp_in_process = false
	_warm_up_in_process = false
	if _light_tween and _light_tween.is_valid():
		_light_tween.kill()
		_light_tween = null
		body.stomp_light_center.position.y = 0.0


func _pick_random_center_position() -> Vector3:
	var random_angle: float = randf_range(0.0, 2*PI)
	var random_radius: float = randf_range(0.0, _center_radius)
	var x: float = random_radius * cos(random_angle)
	var z: float = random_radius * sin(random_angle)
	if body.player.global_transform.origin.distance_to(Vector3(x, 0.0, z)) < 1.67:
		return _pick_random_center_position()
	return Vector3(x, 0.0, z)


func _pick_random_close_angle() -> float:
	var player_position: Vector3 = body.player.global_transform.origin
	var _player_quarter: int
	
	if player_position.x > 0:
		if player_position.z > 0:
			_player_quarter = 1
		else:
			_player_quarter = 4
	else:
		if player_position.z > 0:
			_player_quarter = 2
		else:
			_player_quarter = 3

	return (PI / 2) * randf_range(_player_quarter - 1, _player_quarter)
