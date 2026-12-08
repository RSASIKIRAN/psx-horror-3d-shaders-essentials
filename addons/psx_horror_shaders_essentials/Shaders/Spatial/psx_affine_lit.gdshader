shader_type spatial;
render_mode vertex_lighting, specular_disabled;

uniform vec4 tint_color : source_color = vec4(0.62, 0.66, 0.58, 1.0);
uniform vec4 fog_color : source_color = vec4(0.05, 0.07, 0.08, 1.0);
uniform float affine_strength : hint_range(0.0, 1.0) = 0.85;
uniform float snap_res : hint_range(48.0, 360.0) = 160.0;
uniform float fog_density : hint_range(0.0, 0.35) = 0.09;

varying float v_clip_w;
varying vec2 v_affine_uv;
varying vec2 v_persp_uv;
varying float v_dist;

void vertex() {
	vec4 vp = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	v_dist = -vp.z;
	vec4 cp = PROJECTION_MATRIX * vp;
	vec4 sp = cp;
	sp.xyz = cp.xyz / max(0.0001, cp.w);
	sp.xy = floor(sp.xy * vec2(snap_res, snap_res * 0.75) + 0.5) / vec2(snap_res, snap_res * 0.75);
	sp.xyz *= cp.w;
	POSITION = sp;
	v_clip_w = max(0.25, cp.w);
	v_persp_uv = UV;
	v_affine_uv = UV * v_clip_w;
}

void fragment() {
	vec2 uv_aff = v_affine_uv / max(0.25, v_clip_w);
	vec2 uv = mix(v_persp_uv, uv_aff + vec2(sin(v_clip_w * 1.4) * 0.03 * affine_strength, 0.0), affine_strength);
	float pat = mod(floor(uv.x * 12.0) + floor(uv.y * 12.0), 2.0);
	vec3 base = tint_color.rgb * mix(0.75, 1.0, pat);
	float fog = clamp(1.0 - exp(-v_dist * fog_density), 0.0, 1.0);
	ALBEDO = mix(base, fog_color.rgb, fog);
	EMISSION = fog_color.rgb * fog * 0.35;
	ROUGHNESS = 0.92;
}
