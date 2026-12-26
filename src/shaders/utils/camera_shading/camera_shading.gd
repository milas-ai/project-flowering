extends MeshInstance3D


func _ready() -> void:
	# Replace mobile edge detection shader with default one if not using forward plus rendering method
	if RenderingServer.get_current_rendering_method() != "forward_plus":
		return
	if not ResourceLoader.exists(AssetUID.SHADER.EDGE_DETECTION):
		return
	
	var surface_material := get_surface_override_material(0) as ShaderMaterial
	surface_material.shader = load(AssetUID.SHADER.EDGE_DETECTION)
