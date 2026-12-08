shader_type canvas_item;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float color_steps : hint_range(3.0, 32.0) = 8.0;
uniform float dither_strength : hint_range(0.0, 1.0) = 1.0;
uniform float pixel_scale : hint_range(1.0, 6.0) = 3.0;

float bayer4(vec2 frag_xy) {
	vec2 p = mod(floor(frag_xy), 4.0);
	int x = int(p.x);
	int y = int(p.y);
	int idx = x + y * 4;
	float v = 0.0;
	if (idx == 0) v = 0.0; else if (idx == 1) v = 8.0; else if (idx == 2) v = 2.0; else if (idx == 3) v = 10.0;
	else if (idx == 4) v = 12.0; else if (idx == 5) v = 4.0; else if (idx == 6) v = 14.0; else if (idx == 7) v = 6.0;
	else if (idx == 8) v = 3.0; else if (idx == 9) v = 11.0; else if (idx == 10) v = 1.0; else if (idx == 11) v = 9.0;
	else if (idx == 12) v = 15.0; else if (idx == 13) v = 7.0; else if (idx == 14) v = 13.0; else v = 5.0;
	return (v + 0.5) / 16.0;
}

void fragment() {
	vec2 px = vec2(pixel_scale) * SCREEN_PIXEL_SIZE;
	vec2 puv = floor(SCREEN_UV / max(vec2(0.0001), px)) * px;
	vec3 col = texture(screen_texture, clamp(puv, vec2(0.0), vec2(1.0))).rgb;
	float b = bayer4(FRAGCOORD.xy / pixel_scale) - 0.5;
	vec3 dithered = col + (b * 0.45 / color_steps) * dither_strength;
	vec3 quant = floor(clamp(dithered, vec3(0.0), vec3(1.0)) * color_steps + 0.5) / color_steps;
	COLOR = vec4(quant, 1.0);
}
