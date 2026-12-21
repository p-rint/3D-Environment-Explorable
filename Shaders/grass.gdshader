shader_type spatial;
render_mode unshaded, cull_disabled;

uniform sampler2D color_Noise : source_color;
uniform float color_Noise_Scale : hint_range(0.02, .3, 0.02);

uniform vec3 grass1 : source_color;
uniform vec3 grass2 : source_color;

varying vec3 world_pos;
void vertex() {
	// Called for every vertex the material is visible on.
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

}

void fragment() {
	
	vec4 colorNoise = texture(color_Noise, world_pos.xz * color_Noise_Scale);
	vec3 grassColor = mix(grass1, grass2 ,colorNoise.r);
	
	vec3 fin = vec3(0);
	fin += grassColor;
	
	ALBEDO = fin.rgb;
	//ALBEDO = grassColor.rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
