shader_type sky;

uniform vec4 sky_top : source_color = vec4(0.05, 0.02, 0.04, 1.0);
uniform vec4 horizon_col : source_color = vec4(0.24, 0.05, 0.06, 1.0);
uniform vec4 moon_col : source_color = vec4(0.98, 0.28, 0.2, 1.0);
uniform float bands : hint_range(4.0, 32.0) = 12.0;

void sky() {
	float h = clamp(EYEDIR.y, 0.0, 1.0);
	float qh = floor(h * bands) / bands;
	vec3 col = mix(horizon_col.rgb, sky_top.rgb, qh);
	vec3 moon_dir = normalize(vec3(0.25, 0.35, -0.9));
	float m = smoothstep(0.988, 0.994, dot(normalize(EYEDIR), moon_dir));
	float halo = pow(max(0.0, dot(normalize(EYEDIR), moon_dir)), 22.0) * 0.45;
	COLOR = col + moon_col.rgb * (m + halo);
}
