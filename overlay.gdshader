shader_type canvas_item;

uniform sampler2D texture_overlay: repeat_enable, filter_nearest;
uniform float scale = 0.2;

vec4 overlay(vec4 base, vec4 blend){
	vec4 limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}


void fragment() {
  vec2 scaledUV = UV * scale;
	vec4 blend =  texture(texture_overlay, scaledUV);

	vec4 base = texture(TEXTURE, UV);

	COLOR = overlay(base,blend);

}