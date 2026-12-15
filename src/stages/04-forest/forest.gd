extends BaseStage


var _fireflies_emitter: int


func _ready() -> void:
	super._ready()
	var fireflies_position = $Markers/FirefliesMarker.global_transform.origin
	_fireflies_emitter = ParticleSystem.instantiate_emitter("fireflies", fireflies_position)
	ParticleSystem.start_emitter(_fireflies_emitter)


func _exit_tree() -> void:
	ParticleSystem.remove_emitter(_fireflies_emitter)


func _on_get_item_area_interacted() -> void:
	_main_game.player.items = BaseStat.PLAYER.ITEMS.FIREFLY
	$InteractableAreas/GetItemArea.disable()
	$InteractableAreas/GetItemArea/Item.queue_free()
	ParticleSystem.stop_emitter(_fireflies_emitter)


func _on_display_firefly_tutorial_area_interacted() -> void:
	_main_game.hud_root.display_dialog(tr("FIREFLY_TUTORIAL").format({
			"stun_key" : "[img=0x100]%s[/img]" % ControllerManager.controller_layout.STUN.resource_path,
	}))


func _on_display_stun_tutorial_area_interacted() -> void:
	_main_game.hud_root.display_dialog(tr("STUN_TUTORIAL"))


func _on_display_stun_explosion_tutorial_area_interacted() -> void:
	_main_game.hud_root.display_dialog(tr("STUN_EXPLOSION_TUTORIAL"))
