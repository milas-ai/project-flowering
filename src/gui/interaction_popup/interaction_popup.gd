extends Sprite3D


func _on_touch_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventScreenTouch and event.pressed:
		var press_event := InputEventAction.new()
		press_event.action = "interact"
		press_event.pressed = true
		Input.parse_input_event(press_event)
