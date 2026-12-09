extends Node3D

@export var float_range: float = .6
@export var float_speed: float = 2
@export var rotation_range: float = 1.5
@export var rotation_speed: float = 1.5

var time_passed: float = 0


func _process(delta: float) -> void:
	position = Vector3.UP * sin(time_passed * float_speed) * float_range
	rotation = Vector3(1,.5,0) * sin(time_passed * rotation_speed) * rotation_range
	time_passed += delta
