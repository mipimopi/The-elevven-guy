shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float blur_amount : hint_range(0.0, 1.0) = 0.5;
uniform float max_blur : hint_range(0.0, 8.0) = 4.0;

void fragment() {
	float lod = blur_amount * max_blur;
	COLOR = textureLod(screen_texture, SCREEN_UV, lod);
}