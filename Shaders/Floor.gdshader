shader_type spatial;
//render_mode unshaded;

uniform sampler2D splatmap : source_color;
uniform sampler2D grassTexture : source_color;
uniform sampler2D rockTexture : source_color;

uniform sampler2D grass_Noise : source_color;
uniform float grass_Noise_Scale : hint_range(0.02, .3, 0.02);

uniform vec3 lightGrass : source_color;
uniform vec3 darkGrass : source_color;

uniform vec3 groundColor : source_color;

varying vec3 world_pos;
void vertex() {
	// Called for every vertex the material is visible on.
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

}

void fragment() {
	vec4 splat = texture(splatmap, UV);
	vec4 grass = texture(grassTexture, UV * 10.0);
	vec4 rock = texture(rockTexture, -UV * 3.0);
	
	vec4 groundColorN = texture(grass_Noise, world_pos.xz * grass_Noise_Scale);
	vec3 grassColor = mix(lightGrass, darkGrass , groundColorN.r);
	
	vec4 fin = vec4(0);
	fin += vec4(groundColor,0) * 1.0;
	//fin += rock * splat.b;
	
	ALBEDO = fin.rgb;
	//ALBEDO = grassColor.rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
