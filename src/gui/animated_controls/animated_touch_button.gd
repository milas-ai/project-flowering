class_name AnimatedTouchButton
extends TouchScreenButton


var _tween: Tween = null

@onready var _default_scale: Vector2 = scale


func _ready() -> void:
	pressed.connect(_on_button_pressed)
	released.connect(_on_button_released)


func _on_button_pressed() -> void:
	if ControllerManager.input_lock or get_tree().paused:
		return

	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween().set_ease(Tween.EASE_OUT)

	_tween.tween_property(self, "scale", _default_scale * 0.95, 0.05).set_trans(Tween.TRANS_QUAD)
	_tween.parallel().tween_property(self, "modulate", Color(1, 1, 1, 0.5), 0.1).set_trans(Tween.TRANS_QUAD)


func _on_button_released() -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween().set_ease(Tween.EASE_OUT)

	_tween.tween_property(self, "scale", _default_scale, 0.05).set_trans(Tween.TRANS_BACK)
	_tween.parallel().tween_property(self, "modulate", Color(1, 1, 1, 1), 0.1).set_trans(Tween.TRANS_BACK)