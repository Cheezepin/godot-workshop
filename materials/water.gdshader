shader_type canvas_item;
uniform float speed = 1.0f;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 uv = UV;
	uv.x = mod(uv.x + TIME*speed, 1.0);
	uv.y = uv.y + 0.05*sin(TIME*speed);
	COLOR = texture(TEXTURE, uv); 
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
