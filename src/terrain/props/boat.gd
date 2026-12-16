extends Node3D


@onready var _animation_player: AnimationPlayer = $Model/AnimationPlayer
@onready var _invisible_wall: StaticBody3D = $InvisibleWall


func _ready() -> void:
	_animation_player.play("RESET")


func row() -> void:
	_invisible_wall.process_mode = Node.PROCESS_MODE_ALWAYS
	_animation_player.play("row")


func dock() -> void:
	_animation_player.play("dock")
	_invisible_wall.process_mode = Node.PROCESS_MODE_DISABLED
