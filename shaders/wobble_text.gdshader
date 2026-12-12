shader_type canvas_item;

uniform float speed : hint_range(1.0, 20.0) = 6.0;
uniform float strength : hint_range(0.0, 10.0) = 1.5;
uniform float scale : hint_range(1.0, 50.0) = 15.0;

void vertex() {
	float stepped_time = floor(TIME * speed);
	
	VERTEX.x += sin(stepped_time * 12.9898 + VERTEX.y * scale) * strength;
	VERTEX.y += cos(stepped_time * 78.233 + VERTEX.x * scale) * strength;
}