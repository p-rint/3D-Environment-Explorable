shader_type spatial;

uniform sampler2D splatmap : source_color;
uniform sampler2D grassTexture : source_color;
uniform sampler2D rockTexture : source_color;

uniform sampler2D grass_Noise : source_color;
uniform float grass_Noise_Scale : hint_range(0.02, .3, 0.02);

uniform vec3 grass1 : source_color;
uniform vec3 grass2 : source_color;

varying vec3 world_pos;
void vertex() {
	// Called for every vertex the material is visible on.
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

}

void fragment() {
	vec4 splat = texture(splatmap, UV);
	vec4 grass = texture(grassTexture, UV * 10.0);
	vec4 rock = texture(rockTexture, -UV * 3.0);
	
	vec4 colorNoise = texture(grass_Noise, world_pos.xz * grass_Noise_Scale);
	vec3 grassColor = mix(grass1, grass2 ,0);
	
	vec4 fin = vec4(0);
	fin += vec4(grassColor,0) * splat.r;
	fin += rock * splat.b;
	
	ALBEDO = fin.rgb;
	//ALBEDO = grassColor.rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
