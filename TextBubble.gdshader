shader_type spatial;
render_mode unshaded;

uniform float size = 1;

uniform float alpha;
uniform float random;

uniform bool useLUT;
uniform sampler3D lut;

uniform bool useOverlay;
uniform sampler2D overlayTexture;


void vertex() {
	VERTEX.x += sin(TIME*3.+VERTEX.y*10.+random)*.05;
	VERTEX.y += sin(TIME*3.+VERTEX.x*10.+random)*.04;
	//VERTEX.z += sin(TIME*10.+VERTEX.y*10.)*.05;
	VERTEX *= size;
	VERTEX = floor(VERTEX*64.)/64.;
	//VERTEX += sin(TIME+VERTEX*10.)*.02;
	//VERTEX = floor(VERTEX*12.)/12.;
	// Called for every vertex the material is visible on.
}

float fresnel(float power, vec3 normal, vec3 view){
	return pow(1.-clamp(dot(normalize(normal), normalize(view)), 0., 1.), power);
}

void fragment() {
	vec3 worldNormal = mat3(INV_VIEW_MATRIX) * NORMAL;
	ALBEDO = floor(abs(worldNormal)*4.)/4.;
	float f = fresnel(1., NORMAL, VIEW);
	ALBEDO += f*.8*(sin(VERTEX*10.+TIME*3.+random)*.5+.5);
	ALPHA = mix(f, 1., alpha);
	
	if (useOverlay){
		
	}
	
	if (useLUT){
		ALBEDO = textureLod(lut, ALBEDO, 0.).rgb;
	}
	
	//ALBEDO = pow(ALBEDO, vec3(2.2));
	
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
	// = floor(LIGHT_COLOR * 8.) / 8.;
//}
