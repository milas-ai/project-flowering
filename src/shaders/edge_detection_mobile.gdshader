shader_type spatial;
render_mode ambient_light_disabled, specular_disabled;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest, repeat_disable;
uniform sampler2D depth_texture : hint_depth_texture, filter_nearest, repeat_disable;

vec3 view_position(vec2 uv, mat4 inv_projection_matrix) {
	float depth_raw = texture(depth_texture, uv).x;
	vec3 normalized_device_coordinates = vec3(uv * 2.0 - 1.0, depth_raw);
	vec4 view_space_position = inv_projection_matrix * vec4(normalized_device_coordinates, 1.0);
	view_space_position.xyz /= view_space_position.w;
	return view_space_position.xyz;
}

float linear_depth(vec2 uv, mat4 inv_projection_matrix) {
	return -view_position(uv, inv_projection_matrix).z;
}

vec3 reconstruct_normal(vec2 uv, mat4 inv_projection_matrix, vec2 texel_size) {
	vec3 center = view_position(uv, inv_projection_matrix);
	vec3 left = view_position(uv + vec2(-texel_size.x, 0.0), inv_projection_matrix);
	vec3 right = view_position(uv + vec2(texel_size.x, 0.0), inv_projection_matrix);
	vec3 top = view_position(uv + vec2(0.0, -texel_size.y), inv_projection_matrix);
	vec3 bottom = view_position(uv + vec2(0.0, texel_size.y), inv_projection_matrix);

	vec3 dx = abs(right.z - center.z) < abs(center.z - left.z) ? (right - center) : (center - left);
	vec3 dy = abs(bottom.z - center.z) < abs(center.z - top.z) ? (bottom - center) : (center - top);

	vec3 normal_raw = cross(dy, dx);
	if (length(normal_raw) < 1e-12) {
		return vec3(0.0, 0.0, 1.0);
	}
	vec3 normal = normalize(normal_raw);
	if (dot(normal, center) > 0.0) {
		normal = -normal;
	}
	return normal;
}

float normal_edge_indicator(vec3 normal, vec3 offset_normal, float depth_border) {
	float normal_difference = dot(normal - offset_normal, vec3(1.0));
	float normal_indicator = clamp(smoothstep(-0.01, 0.01, normal_difference), 0.0, 1.0);
	float depth_indicator = clamp(sign(depth_border * 0.25 + 0.0025), 0.0, 1.0);
	return (1.0 - dot(normal, offset_normal)) * depth_indicator * normal_indicator;
}

void vertex() {
	POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

void fragment() {
	float edge_opacity = 0.8;
	float offset_size = 1.0 / VIEWPORT_SIZE.x; // Using texel size based on viewport
	vec2 texel_size = 1.0 / VIEWPORT_SIZE;

	vec2 offset[4];
	offset[0] = SCREEN_UV + vec2(0.0, -1.0) * offset_size; // top
	offset[1] = SCREEN_UV + vec2(0.0, 1.0) * offset_size; // bottom
	offset[2] = SCREEN_UV + vec2(-1.0, 0.0) * offset_size; // left
	offset[3] = SCREEN_UV + vec2(1.0, 0.0) * offset_size; // right

	float depth = linear_depth(SCREEN_UV, INV_PROJECTION_MATRIX);
	float depth_border = 0.0;
	float inverse_depth_border = 0.5;
	for (int i = 0; i < offset.length(); i++) {
		float offset_depth = linear_depth(offset[i], INV_PROJECTION_MATRIX);
		depth_border += clamp(offset_depth - depth, 0.0, 1.0);
		inverse_depth_border += clamp(depth - offset_depth, 0.0, 1.0);
	}
	inverse_depth_border = clamp(step(0.9, inverse_depth_border) * 10.0, 0.0, 1.0);
	depth_border = smoothstep(0.25, 0.35, depth_border);

	vec3 normal = reconstruct_normal(SCREEN_UV, INV_PROJECTION_MATRIX, texel_size);
	float normal_border = 0.0;
	for (int i = 0; i < offset.length(); i++) {
		vec3 offset_normal = reconstruct_normal(offset[i], INV_PROJECTION_MATRIX, texel_size);
		normal_border += normal_edge_indicator(normal, offset_normal, depth_border);
	}
	normal_border = step(0.2, normal_border);
	normal_border = clamp(normal_border - inverse_depth_border, 0.0, 1.0);

	ALBEDO = texture(screen_texture, SCREEN_UV).rgb;
	ALPHA = clamp(0.1, edge_opacity, (depth_border + normal_border * 5.0));
}

void light() {
	float light_intensity = 1.5;

	vec3 normal = reconstruct_normal(SCREEN_UV, INV_PROJECTION_MATRIX, 1.0 / VIEWPORT_SIZE);
	float light_alignment = clamp(dot(normal, LIGHT), 0.0, 1.0);
	light_alignment = pow(light_alignment, 2.25); // Sharpen transition of light and shadow

	if (LIGHT_IS_DIRECTIONAL) {
		DIFFUSE_LIGHT += mix(vec3(1.0), light_alignment * LIGHT_COLOR * light_intensity, ALPHA);
	}
}
