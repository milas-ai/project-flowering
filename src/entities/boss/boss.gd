class_name Boss
extends StaticBody3D


@warning_ignore_start("unused_signal")
signal boss_hurt
signal boss_dead

var _health: int = BaseStat.BOSS.HEALTH

@onready var animation_player: AnimationPlayer = $CharacterModel/AnimationPlayer
@onready var head_marker: Marker3D = $Markers/HeadMarker
@onready var web_shot_scene: PackedScene = preload(SceneUID.ENTITIES.WEB_SHOT)
@onready var state_machine: StateMachine = $StateMachine
@onready var _player: Node3D = $/root/MainGame.player
@onready var _entity_root: Node3D = $/root/MainGame.entity_root
@onready var _shoot_marker: Marker3D = $Markers/ShootMarker
@onready var _material: StandardMaterial3D = $CharacterModel/Armature/Skeleton3D/Bone/face_004.get_active_material(0)


func attack_player() -> void:
	animation_player.stop()
	animation_player.clear_queue()
	animation_player.play("fire")
	get_tree().create_timer(0.45).timeout.connect(
			func():
				if state_machine.get_current_state() == "StateBossAttack":
					ParticleSystem.play(
							ParticleID.SPIDER_SHOT,
							_shoot_marker.global_transform.origin + Vector3.UP * 0.25,
							Vector3(rotation.x, -rotation.y, rotation.z)
					)
					get_tree().create_timer(0.17).timeout.connect(_shoot_player))


func apply_stun() -> void:
	if state_machine.get_current_state() == "StateBossAttack":
		state_machine.transition_to("StateBossStunned")


func take_damage(amount: int) -> void:
	if _health > 0 and state_machine.get_current_state() == "StateBossStunned":
		_health -= amount
		if _health <= 0:
			state_machine.transition_to("StateBossDead")
		else:
			state_machine.transition_to("StateBossHurt")


func flash_material() -> void:
	var flash_duration: float = 0.067
	var tween := create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)

	tween.tween_property(_material, "emission_energy_multiplier", 1.0, flash_duration)
	tween.tween_property(_material, "emission_energy_multiplier", 0.0, flash_duration)
	tween.tween_property(_material, "emission_energy_multiplier", 1.0, flash_duration)
	tween.tween_property(_material, "emission_energy_multiplier", 0.0, flash_duration)


func _shoot_player() -> void:
	var spawned_bullet: WebShot = web_shot_scene.instantiate()
	_entity_root.add_child(spawned_bullet)
	spawned_bullet.position = _shoot_marker.global_transform.origin
	spawned_bullet.look_at(_player.global_transform.origin, Vector3.UP, true)
	spawned_bullet.rotation.x = 0
	spawned_bullet.velocity = spawned_bullet.global_transform.basis.z
	spawned_bullet.speed = BaseStat.BOSS.BULLET_SPEED
