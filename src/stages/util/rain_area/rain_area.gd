extends Area3D


var _rain_emitter: int


func _ready() -> void:
	_rain_emitter = ParticleSystem.instantiate_emitter("rain", global_transform.origin)
	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)
	ParticleSystem.start_emitter(_rain_emitter)
	ParticleSystem.hide_emitter(_rain_emitter)


func _exit_tree() -> void:
	ParticleSystem.remove_emitter(_rain_emitter)


func _on_body_entered(_body: Node) -> void:
	ParticleSystem.show_emitter(_rain_emitter)


func _on_body_exited(_body: Node) -> void:
	ParticleSystem.hide_emitter(_rain_emitter)
