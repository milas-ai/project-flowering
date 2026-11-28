class_name StateDeadPhase
extends State


func enter() -> void:
	body.boss.show()
	body.boss.process_mode = Node3D.PROCESS_MODE_INHERIT
	
	for web in body.web_entrance:
		web.hide()
	body.door_wall.process_mode = Node3D.PROCESS_MODE_DISABLED
	body.transition_area.process_mode = Node3D.PROCESS_MODE_INHERIT


func update(_delta: float) -> void:
	pass


func exit() -> void:
	pass
