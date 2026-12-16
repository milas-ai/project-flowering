extends Node3D


@onready var _animation_player: AnimationPlayer = $Model/AnimationPlayer


func _ready() -> void:
	dock()


func row() -> void:
	_animation_player.play("row")


func dock() -> void:
	_animation_player.play("dock")
