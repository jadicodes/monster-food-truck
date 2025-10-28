shader_type canvas_item;

uniform bool allow_out_of_bounds = true;
uniform float outline_thickness : hint_range(0.0, 16.0, 1.0) = 1.0;
uniform vec4 outline_color : source_color = vec4(1.0);
uniform bool enabled = false;
uniform vec4 modulate_color : source_color = vec4(1.0);

bool is_inside_usquare(vec2 x) {
	return x == clamp(x, vec2(0.0), vec2(1.0));
}

vec4 blend(vec4 bottom, vec4 top) {
    float alpha = top.a + bottom.a * (1.0 - top.a);
    if (alpha < 0.0001) return vec4(0.0);
    vec3 color = mix(bottom.rgb * bottom.a, top.rgb, top.a) / alpha;
    return vec4(color, alpha);
}

void fragment() {
	vec4 texture_color = texture(TEXTURE, UV) * modulate_color;
	vec4 result_color = texture_color;

	if (enabled && outline_thickness > 0.0 && outline_color.a > 0.0) {
		float max_alpha = 0.0;

		for (float y = -outline_thickness; y <= outline_thickness; y++) {
			for (float x = -outline_thickness; x <= outline_thickness; x++) {
				vec2 offset_uv = UV + vec2(x, y) * TEXTURE_PIXEL_SIZE;

				if (!allow_out_of_bounds && !is_inside_usquare(offset_uv)) continue;

				if (length(vec2(x, y)) <= outline_thickness) {
					float sample_alpha = texture(TEXTURE, offset_uv).a;
					max_alpha = max(max_alpha, sample_alpha);
				}
			}
		}

		vec4 outline = vec4(outline_color.rgb, max_alpha * outline_color.a);
		result_color = blend(outline, texture_color);
	}

	COLOR = result_color;
}
