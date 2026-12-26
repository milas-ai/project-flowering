class_name Player
extends Character


signal update_health(health: int)
signal update_items(items: int)
signal dead()

var input_direction := Vector3.ZERO
var forward_direction := Vector3.ZERO

@onready var state_machine: StateMachine = $StateMachine
@onready var run_particle_emmitter: int = ParticleSystem.instantiate_emitter(ParticleID.WALK_DUST, global_transform.origin)
@onready var character_model: Node3D = $CharacterModel
@onready var _bottle_cap_node: BoneAttachment3D = $CharacterModel/Armature/Skeleton3D/Body_002
@onready var _scissors_node: BoneAttachment3D = $CharacterModel/Armature/Skeleton3D/Body_001
@onready var _camera_pivot: Node3D = $CameraPivot


var health: int = BaseStat.PLAYER.HEALTH:
	set(value):
		health = clamp(value, 0, BaseStat.PLAYER.HEALTH)
		update_health.emit(health)
var items: int = 0:
	set(value):
		items = value
		_update_items_visuals()


func _ready() -> void:
	$"CharacterModel/HurtboxComponent3D".damage = BaseStat.PLAYER.DAMAGE


func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	horizontal_velocity = velocity * Vector3(1,0,1)
	vertical_velocity = velocity * Vector3(0,1,0)


func _exit_tree() -> void:
	ParticleSystem.remove_emitter(run_particle_emmitter)


func process_horizontal_movement(delta: float, direction_vector: Vector3, speed: float) -> void:
	if direction_vector.length() > 0.1:
		if horizontal_velocity.length() > 2 * speed:
			horizontal_velocity = horizontal_velocity.lerp(
					direction_vector * speed, BaseStat.PLAYER.SLIDE_FRICTION * delta)
		else:
			horizontal_velocity = direction_vector * speed
	else:
		if is_on_floor():
			horizontal_velocity = horizontal_velocity.lerp(Vector3.ZERO, BaseStat.PLAYER.FRICTION * delta)
		else:
			horizontal_velocity = horizontal_velocity.lerp(Vector3.ZERO, delta)


func process_rotation(is_sliding: bool) -> void:
	if input_direction.length() > 0.1:
		character_model.look_at(character_model.global_position + input_direction, Vector3.UP, true)
		forward_direction = character_model.global_transform.basis.z
	
	if is_sliding:
		if get_floor_normal().length() > 0.1:
			character_model.look_at(character_model.global_position + horizontal_velocity, get_floor_normal(), true)
			forward_direction = character_model.global_transform.basis.z


func take_damage(amount: int) -> void:
	if health > 0:
		health -= amount
		if health == 0:
			emit_signal("dead")


func set_camera_rotation(target_rotation: float) -> void:
	_camera_pivot.rotation.y = target_rotation


func set_model_rotation(target_direction: Vector3, is_sliding: bool = false) -> void:
	input_direction = target_direction
	process_rotation(is_sliding)
	input_direction = Vector3.ZERO


func _update_items_visuals() -> void:
	_bottle_cap_node.show()
	_scissors_node.show()

	if items < BaseStat.PLAYER.ITEMS.BOTTLE_CAP:
		_bottle_cap_node.hide()
	
	if items < BaseStat.PLAYER.ITEMS.SCISSORS:
		_scissors_node.hide()

	update_items.emit(items)
