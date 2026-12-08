shader_type spatial;
render_mode vertex_lighting, diffuse_lambert, specular_disabled;

uniform vec4 base_color : source_color = vec4(0.68, 0.72, 0.66, 1.0);
uniform sampler2D albedo_tex : source_color, filter_nearest;
uniform bool use_texture = false;
uniform float snap_resolution : hint_range(32.0, 480.0) = 160.0;
uniform float jitter_strength : hint_range(0.0, 1.0) = 1.0;
uniform float roughness_val : hint_range(0.0, 1.0) = 0.85;

void vertex() {
	vec4 view_pos = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	vec4 clip_pos = PROJECTION_MATRIX * view_pos;
	vec4 snapped = clip_pos;
	snapped.xyz = clip_pos.xyz / max(0.0001, clip_pos.w);
	vec2 grid = vec2(snap_resolution, snap_resolution * 0.75);
	snapped.xy = floor(snapped.xy * grid + 0.5) / grid;
	snapped.xyz *= clip_pos.w;
	POSITION = mix(clip_pos, snapped, jitter_strength);
}

void fragment() {
	vec2 grid_uv = floor(UV * 16.0) / 16.0;
	float checker = mod(floor(grid_uv.x * 16.0) + floor(grid_uv.y * 16.0), 2.0);
	vec3 proc = base_color.rgb * mix(0.86, 1.0, checker);
	vec3 tex_col = use_texture ? texture(albedo_tex, UV).rgb * base_color.rgb : proc;
	ALBEDO = tex_col;
	ROUGHNESS = roughness_val;
}
