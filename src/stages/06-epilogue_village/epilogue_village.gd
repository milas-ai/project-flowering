extends BaseStage


const INTRO_FINAL_POSITION: float = 28.847
const INTRO_DURATION: float = 10.0

@onready var _boat: Node3D = %Boat


func _ready() -> void:
	super._ready()
	_play_intro_cutscene()


func _play_intro_cutscene() -> void:
	var _tween: Tween = create_tween().set_trans(Tween.TRANS_LINEAR)
	
	ControllerManager.input_lock = true
	_boat.row()
	_tween.tween_property(_boat, "global_position:z", INTRO_FINAL_POSITION, INTRO_DURATION)

	await _tween.finished
	_boat.dock()
	await get_tree().create_timer(1.0).timeout
	ControllerManager.input_lock = false
	_player_spawn_point.global_position.z = INTRO_FINAL_POSITION


func _on_display_credits_area_interacted() -> void:
	_main_game.hud_root.display_dialog(tr("EPILOGUE_CREDITS"))
