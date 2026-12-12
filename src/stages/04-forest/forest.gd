extends BaseStage


var _rain_emitters: Array[int] = []


func _ready() -> void:
	super._ready()
	for marker in get_tree().get_nodes_in_group("rain_markers"):
		_rain_emitters.append(ParticleSystem.instantiate_emitter("rain", marker.global_transform.origin))
	_start_rain()


func _start_rain() -> void:
	for emitter in _rain_emitters:
		ParticleSystem.start_emitter(emitter)


func _on_get_item_area_interacted() -> void:
	_main_game.player.items = BaseStat.PLAYER.ITEMS.FIREFLY
	$InteractableAreas/GetItemArea.disable()
	$InteractableAreas/GetItemArea/Item.queue_free()
