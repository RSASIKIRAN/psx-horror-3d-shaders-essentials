shader_type canvas_item;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float strength : hint_range(0.0, 1.0) = 0.85;
uniform float warp_amt : hint_range(0.0, 0.04) = 0.014;

void fragment() {
	vec2 uv = SCREEN_UV;
	float band = smoothstep(0.84, 0.99, fract(uv.y - TIME * 0.22));
	float tear = sin(uv.y * 85.0 + TIME * 18.0) * warp_amt * band * strength;
	uv.x = clamp(uv.x + tear, 0.0, 1.0);
	vec2 shift = vec2(0.0028 * strength + band * 0.004, 0.0);
	vec3 col = vec3(
		texture(screen_texture, clamp(uv + shift, vec2(0.0), vec2(1.0))).r,
		texture(screen_texture, uv).g,
		texture(screen_texture, clamp(uv - shift, vec2(0.0), vec2(1.0))).b
	);
	float scan = smoothstep(0.25, 0.78, fract(uv.y * 230.0));
	float grain = fract(sin(dot(uv * 320.0 + vec2(TIME * 7.0), vec2(12.9898, 78.233))) * 43758.5);
	col += (grain - 0.5) * 0.07 * strength;
	col *= 1.0 - 0.22 * scan * strength;
	col += vec3(0.06, 0.07, 0.08) * band * strength;
	COLOR = vec4(clamp(col, vec3(0.0), vec3(1.0)), 1.0);
}
