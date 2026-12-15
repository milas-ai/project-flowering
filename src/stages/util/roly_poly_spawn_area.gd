class_name RolyPolySpawnArea
extends Area3D


var _roly_poly_alive: bool = false

@onready var _entity_root: EntityRoot = $/root/MainGame.entity_root


func _ready() -> void:
	body_entered.connect(_on_area_body_entered)


func _on_area_body_entered(_body: Node3D) -> void:
	if not _roly_poly_alive:
		var roly_poly: Enemy = _entity_root.spawn_roly_poly(global_position)
		roly_poly.tree_exited.connect(func() -> void: _roly_poly_alive = false)
		_roly_poly_alive = true
