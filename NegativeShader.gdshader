shader_type spatial;
//render_mode blend_mul;
render_mode unshaded;


uniform sampler2D screen_texture : hint_screen_texture, filter_nearest_mipmap;

void vertex() {
	//VERTEX.x += sin(TIME*3.+VERTEX.y*10.)*.05;
	//VERTEX.y += sin(TIME*3.+VERTEX.x*10.)*.04;
	//VERTEX.z += sin(TIME*10.+VERTEX.y*10.)*.05;
	//VERTEX = floor(VERTEX*64.)/64.;
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec3 col = textureLod(screen_texture, SCREEN_UV, 0.).rgb;
	col = 1. - col;
	ALBEDO = col;
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
