shader_type spatial;
render_mode  cull_disabled;

uniform sampler2D color_Noise : source_color;
uniform float color_Noise_Scale : hint_range(0.02, .3, 0.02);

uniform sampler2D wind_Noise : source_color;
uniform float wind_Noise_Scale : hint_range(0.02, .3, 0.02);
uniform vec2 wind_Speed = vec2(1.0,1.0);

uniform vec3 grass1 : source_color;
uniform vec3 grass2 : source_color;
uniform vec3 grassShadow : source_color;
uniform vec3 groundColor : source_color;

varying vec3 world_pos;
varying float h;
varying vec4 windNoise; 

void vertex() {
	// Called for every vertex the material is visible on.
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	windNoise = texture(wind_Noise, (world_pos.xz * wind_Noise_Scale) + TIME * wind_Speed);
	
	mat4 invModel = inverse(MODEL_MATRIX);
	vec2 localDir = (invModel * vec4(wind_Speed.x, 0, wind_Speed.y, 0)).xz;
	//
	//VERTEX.z += (pow(1.0 - UV.y, 2.0) * .3);
	
	vec2 bendAmt = (wind_Speed * windNoise.r); 
	VERTEX.xz += (1.0 - UV.y) * (localDir * bendAmt);
	NORMAL = vec3(0,1,0);
	
}

void fragment() {
	
	if (!FRONT_FACING){
		NORMAL = -NORMAL;
	}
	vec4 colorNoise = texture(color_Noise, world_pos.xz * color_Noise_Scale);
	vec3 grassColor = mix(grass1, grass2 ,colorNoise.r);
	
	
	
	vec3 fin = vec3(0);
	fin += grassColor;
	fin = mix(fin, groundColor, (UV.y));
	fin = mix(fin, grassShadow, windNoise.r * .2);
	
	
	ALBEDO = fin.rgb;
	ROUGHNESS = 1.0;
	METALLIC = 0.0;
	//NORMAL = mix(NORMAL,vec3(0,1,0), 1.0-UV.y);
	
	//ALBEDO = grassColor.rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
