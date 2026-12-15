class_name Beetle
extends Enemy


signal shoot(direction, location, speed)

static var SPEED: float = BaseStat.ENEMY.BEETLE.SPEED
static var FRICTION: float = BaseStat.ENEMY.BEETLE.FRICTION

var _bullet_speed: float = BaseStat.ENEMY.BEETLE.BULLET_SPEED

@onready var _bullet_marker: Marker3D = $BulletMarker


func _ready() -> void:
	super._ready()
	_health = BaseStat.ENEMY.BEETLE.HEALTH


func attack_player() -> void:
	if _is_player_in_rotation_range():
		look_at(player.global_transform.origin, Vector3.UP)
		rotation.x = 0
	animation_player.stop()
	animation_player.clear_queue()
	animation_player.play("attack")
	ParticleSystem.play(ParticleID.ACID_SPEW, _bullet_marker.global_transform.origin, global_rotation)
	get_tree().create_timer(0.72).timeout.connect(_shoot_bullet)
	animation_player.queue("idle")


func _shoot_bullet() -> void:
	if _is_player_in_rotation_range():
		look_at(player.global_transform.origin, Vector3.UP)
		shoot.emit(rotation, _bullet_marker.global_transform.origin, _bullet_speed)
		rotation.x = 0
	else:
		shoot.emit(rotation, _bullet_marker.global_transform.origin, _bullet_speed)
