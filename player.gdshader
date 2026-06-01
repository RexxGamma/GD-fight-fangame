shader_type canvas_item;

uniform float flash = 0.0;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);

	tex.rgb = mix(tex.rgb, vec3(1.0), flash);

	COLOR = tex;
}