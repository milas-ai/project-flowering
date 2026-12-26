class_name MainGame
extends Node


@export_group("Debug")
@export_enum(
		"Gym:-1",
		"Menu",
		"Prologue Village",
		"Mountain",
		"Cave",
		"Forest",
		"Boss Arena",
		"Epilogue Village",
) var debug_stage: int = 0

var player: Player = null
var options: Options
var _current_stage: BaseStage = null
var _current_stage_uid: String

@onready var stage_root: Node3D = %StageRoot
@onready var entity_root: EntityRoot = %EntityRoot
@onready var hud_root: HudRoot = %HudRoot
@onready var pause_root: Control = %PauseRoot
@onready var _game_container: SubViewportContainer = %GameViewport
@onready var _on_screen_controls: Control = %OnScreenControls
@onready var _unscaled_viewport: SubViewportContainer = %UnscaledViewport


func _ready() -> void:
	ControllerManager.input_lock = true
	ControllerManager.controller_layout_changed.connect(_on_controller_layout_changed)

	_load_save_data()
	_init_player()

	if debug_stage:
		_current_stage_uid = stage_id_to_uid(debug_stage)
		init_game()
	else:
		await _load_stage(get_last_stage_uid())
		hud_root.init_main_menu()


func _input(event: InputEvent) -> void:
	if get_tree().paused or ControllerManager.input_lock:
		return
	
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		get_tree().paused = true
		pause_root.show_pause_menu()


func transition_to_stage(stage_scene_uid: String) -> void:
	var window_size: Vector2 = get_viewport().get_visible_rect().size
	var aspect_ratio: float = window_size.x / window_size.y

	await hud_root.animate_vignette(0.0, 0.5 / aspect_ratio * (4.0/3.0))
	_setup_stage(stage_scene_uid)
	await hud_root.animate_vignette(aspect_ratio / (4.0/3.0), 1.25)


func stage_id_to_uid(stage_id: int) -> String:
	match stage_id:
		-1:
			return SceneUID.STAGES.GYM
		1:
			return SceneUID.STAGES.PROLOGUE_VILLAGE
		2:
			return SceneUID.STAGES.MOUNTAIN
		3: 
			return SceneUID.STAGES.CAVE
		4: 
			return SceneUID.STAGES.FOREST
		5: 
			return SceneUID.STAGES.BOSS_ARENA
		6:
			return SceneUID.STAGES.EPILOGUE_VILLAGE
		_:
			push_error("Invalid stage ID: %d" % stage_id)
			return ""


func init_game(new_game: bool = false) -> void:
	if new_game:
		SaveManager.delete_save()
		_current_stage_uid = SceneUID.STAGES.PROLOGUE_VILLAGE
	await _setup_stage(_current_stage_uid)
	_init_controls()


func position_camera_to_stage(camera_node: Node3D) -> void:
	camera_node.global_position = _current_stage.get_camera_position()


func get_last_stage_uid() -> String:
	var stage_uids: Array = [
		SceneUID.STAGES.PROLOGUE_VILLAGE,
		SceneUID.STAGES.MOUNTAIN,
		SceneUID.STAGES.CAVE,
		SceneUID.STAGES.FOREST,
		SceneUID.STAGES.BOSS_ARENA,
		SceneUID.STAGES.EPILOGUE_VILLAGE
	]

	var current_index: int = stage_uids.find(_current_stage_uid)

	if current_index == stage_uids.size() - 1:
		return stage_uids[current_index]
	else:
		return stage_uids[max(0, current_index - 1)]


func show_on_screen_controls() -> void:
	if ControllerManager.controller_layout.type == ControllerManager.TYPE.TOUCHSCREEN:
		_on_screen_controls.show()
		_on_screen_controls.process_mode = Control.PROCESS_MODE_INHERIT


func hide_on_screen_controls() -> void:
	if ControllerManager.controller_layout.type == ControllerManager.TYPE.TOUCHSCREEN:
		_on_screen_controls.hide()
		_on_screen_controls.process_mode = Control.PROCESS_MODE_DISABLED


func _load_stage(stage_scene_uid: String) -> void:
	if _current_stage:
		_current_stage.queue_free()
		_current_stage = null
		for child in entity_root.get_children():
			if not child is Player:
				child.queue_free()

	# Wait for the last stage to be freed before loading the new one
	await get_tree().process_frame

	var stage_scene: PackedScene = ResourceLoader.load(stage_scene_uid)
	if not stage_scene:
		push_error("Failed to load stage scene: %s" % stage_scene_uid)
		return

	_current_stage = stage_scene.instantiate() as BaseStage
	if not _current_stage:
		push_error("Failed to instantiate stage scene: %s" % stage_scene_uid)
		return

	stage_root.add_child(_current_stage)


func _setup_stage(stage_scene_uid: String) -> void:
	# Avoid collision issues during stage transition
	player.global_position.y = 1000.0
	
	_load_stage(stage_scene_uid)
	_current_stage_uid = stage_scene_uid
	_save_game()

	# Wait for the new stage to be added to the scene tree before adding the player
	await get_tree().process_frame
	_setup_player()

	pause_root.init_options_menu()
	entity_root.spawn_enemies(_current_stage.enemy_spawn_points)
	entity_root.spawn_npcs(_current_stage.npc_spawn_points)

	if _current_stage.has_life_hud:
		hud_root.load_main_stage_hud()
	else:
		hud_root.free_main_stage_hud()


func _setup_player() -> void:
	player.health = BaseStat.PLAYER.HEALTH
	player.state_machine.reset_pressed_inputs()
	_place_player_at_spawn_point()
	player.items = _current_stage.player_items_on_spawn
	player.get_node("%MainCamera").current = true
	player.show()


func _change_volume(volume_type: String, delta: int) -> void:
	if not options.volume.has(volume_type):
		push_error("Invalid volume type: %s" % volume_type)
		return

	options.volume[volume_type] = clamp(options.volume[volume_type] + delta, 0, 100)
	options.volume_change.emit(options.volume)

	AudioServer.set_bus_volume_linear(
			AudioServer.get_bus_index(volume_type.capitalize()),
			options.volume[volume_type] / 100.0)


func _set_aspect_ratio(retro_aspect_ratio: bool) -> void:
	options.retro_aspect_ratio = retro_aspect_ratio
	if options.retro_aspect_ratio:
		get_tree().root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	else:
		get_tree().root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP_HEIGHT


func _set_fullscreen(fullscreen: bool) -> void:
	options.fullscreen = fullscreen
	if options.fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _set_language(index: int) -> void:
	options.language = Options.language_index_to_string(index)
	TranslationServer.set_locale(options.language)


func _change_pixelization_level(delta: int) -> void:
	options.pixelization_level = clamp(1, options.pixelization_level + delta, 11)
	_game_container.stretch_shrink = options.pixelization_level


func _set_camera_sensitivity(camera_sensitivity: int) -> void:
	options.camera_sensitivity = max(1, camera_sensitivity)


func _save_game() -> void:
	var save_data: SaveManager.SaveData = SaveManager.SaveData.new()
	save_data.options = options
	save_data.stage_uid = _current_stage_uid
	SaveManager.save(save_data)


func _exit_game() -> void:
	_save_game()
	get_tree().quit()


func _init_player() -> void:
	var player_scene: PackedScene = ResourceLoader.load(SceneUID.PLAYER)
	if not player_scene:
		push_error("Failed to load player scene.")
		return

	player = player_scene.instantiate() as Player
	if not player:
		push_error("Failed to instantiate player scene.")
		return

	player.dead.connect(_on_player_dead)
	player.update_items.connect(_on_screen_controls._on_player_update_items)
	player.hide()
	entity_root.add_child(player)


func _place_player_at_spawn_point() -> void:
	if not player or not _current_stage:
		push_error("Player or current stage is not initialized.")
		return

	player.global_position = _current_stage.get_player_spawn_point()


func _load_save_data() -> void:
	var save_data: SaveManager.SaveData = SaveManager.load()
	if save_data:
		options = save_data.options
		_current_stage_uid = save_data.stage_uid
	else:
		options = Options.new()
		_current_stage_uid = SceneUID.STAGES.PROLOGUE_VILLAGE
	_change_volume("master", 0)
	_change_volume("music", 0)
	_change_volume("sfx", 0)
	_set_aspect_ratio(options.retro_aspect_ratio)
	_set_fullscreen(options.fullscreen)
	_set_language(Options.language_string_to_index(options.language))
	_change_pixelization_level(0)


func _on_player_dead() -> void:
	var window_size: Vector2 = get_viewport().get_visible_rect().size
	var aspect_ratio: float = window_size.x / window_size.y

	ControllerManager.input_lock = true
	player.state_machine.transition_to("StatePlayerDead")
	await hud_root.animate_vignette(0.15, player.animation_player.current_animation_length/2)
	await player.animation_player.animation_finished
	await hud_root.animate_vignette(0.0, 0.5 / aspect_ratio * (4.0/3.0))
	await _setup_stage(_current_stage_uid)
	player.state_machine.transition_to("StatePlayerIdle")
	await hud_root.animate_vignette(aspect_ratio / (4.0/3.0), 1.25)
	ControllerManager.input_lock = false


func _init_controls() -> void:
	ControllerManager.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	if ControllerManager.controller_layout.type == ControllerManager.TYPE.TOUCHSCREEN:
		_unscaled_viewport.mouse_filter = Control.MOUSE_FILTER_PASS
		show_on_screen_controls()


func _on_controller_layout_changed() -> void:
	if ControllerManager.input_lock:
		return

	if ControllerManager.controller_layout.type == ControllerManager.TYPE.TOUCHSCREEN:
		_unscaled_viewport.mouse_filter = Control.MOUSE_FILTER_PASS
		show_on_screen_controls()
	else:
		_on_screen_controls.process_mode = Control.PROCESS_MODE_DISABLED
		hide_on_screen_controls()
