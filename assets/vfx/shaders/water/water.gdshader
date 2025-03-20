shader_type spatial;

//render_mode shadows_disabled, specular_toon;
render_mode shadows_disabled;
//render_mode cull_disabled, blend_add, unshaded;
//render_mode shadows_disabled, specular_toon, cull_disabled;
uniform sampler2D DEPTH_TEXTURE : hint_depth_texture, filter_linear_mipmap;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

/*
	Autor: Thiago Cândido Rocha
	Define opções associadas às configurações dos normal maps/texturas da água
*/
group_uniforms normals;
uniform sampler2D noise_texture_1 : hint_normal;
uniform sampler2D noise_texture_2 : hint_normal;
uniform float noise_texture_1_size : hint_range(0.0, 5.0, 0.01) = 1.0;
uniform float noise_texture_2_size : hint_range(0.0, 5.0, 0.01) = 1.0;
uniform sampler2D normalmap: hint_normal;
uniform float normal_scale_factor = 0.1;
/********************************************************/
/*
	Autor: Thiago Cândido Rocha
	Define opções de customização associadas à aparência da água
*/
group_uniforms appearence;
uniform vec3 surface_color : source_color;
uniform vec3 deep_color : source_color;
uniform float beers_law : hint_range(0.0, 20.0, 0.1) = 1.0;
uniform float water_depth : hint_range(0.0, 20.0, 0.1) = 0.0;
uniform float absorbance : hint_range(0.0, 1.5) = 0.0;
uniform float roughness : hint_range(0.0, 1.0) = 0.0;
uniform float reflectivity : hint_range(0.0, 1.0) = 0.0;
uniform float brightness : hint_range(0.0, 5.0) = 1.0;
uniform vec3 emission;
uniform bool is_not_water_plane = false;
/********************************************************/
/*
	Autor: Thiago Cândido Rocha
	Define opções de customização associadas ao efeito de espuma da água
*/
group_uniforms edge;
uniform vec3 edge_color : source_color;
uniform sampler2D edge_noise_texture;
uniform float edge_scale = 0.25;
uniform float near : hint_range(0.0, 100.0) = 0.1;
uniform float far : hint_range(0.0, 4000.0) = 100.0;
/********************************************************/
/*
	Autor: Thiago Cândido Rocha
	Define opções associadas ao movimento da água
*/
group_uniforms wave_movement;
uniform vec2 noise1_direction = vec2(1.0, 2.0);
uniform vec2 noise2_direction = vec2(1.0, 2.0);
uniform float time_scale : hint_range(0.0, 0.2, 0.0005) = 0.025;
uniform float wave_movement_rate : hint_range(0.0, 5.0, 0.005) = 0.0;
uniform float noise_frequency : hint_range(0.0, 100.00) = 1.0;
uniform float noise_amplitude : hint_range(0.0, 30.0) = 0.15;
uniform float horizontal_frequency = 0.0;
uniform float vertical_frequency = 0.0;
uniform float spin = 0.0;
uniform vec2 wave_frequency = vec2(.5, .25);
uniform vec2 wave_amplitude= vec2(12.0, 12.0);
uniform vec2 time_factor = vec2(1.0, 2.0);
uniform vec2 waves_wind_direction = vec2(1.0, 2.0);
uniform float waves_wind_influency = 0.1;
uniform float wave_time = 1.0;
/********************************************************/
varying float height;
varying vec3 world_position;

vec3 screen(vec3 base, vec3 blend){
	return 1.0 - (1.0 - base) * (1.0 - blend);
}

vec3 normal_blend_calculation(float time, vec2 wave1_direction,
								vec2 wave2_direction, vec3 n1, vec3 n2) {
	vec2 wave1_movement = (TIME * wave1_direction) * time_scale;
	vec2 wave2_movement = (TIME * wave2_direction) * time_scale;
	return mix(texture(noise_texture_1, world_position.xz + wave1_movement).rgb, texture(noise_texture_2, world_position.xz + wave2_movement).rgb, 0.5);
}

float rim(float depth) {
	depth = 2.0 * depth - 1.0;
	return near * far / (far + depth * (near - far));
}

float edge_detection(float depth) {
	depth = 2.0 * depth - 1.0;
	return near * far / (far + depth * (near - far));
}

void vertex() {
	float time = TIME * time_scale;
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

	vec2 sample_uv = (world_position.xz * normal_scale_factor) / noise_frequency; //Variável que armazena informações dos vértices
	if(wave_time != 0.0) {
		sample_uv += normalize(waves_wind_direction) * (wave_time * time_scale);
	} else {
		sample_uv += normalize(waves_wind_direction) * time;
	}
	

	height = texture(normalmap, sample_uv).r;
	if(is_not_water_plane) {
		float time = TIME * time_scale;
		VERTEX += NORMAL * noise_amplitude *
			texture(noise_texture_1,
					vec2(UV.x * horizontal_frequency + spin * (time /2.0),
					(UV.y * vertical_frequency) + time)
			).r;
	} else {
		VERTEX.y += height * noise_amplitude;
	}
}
void fragment() {
	/* Normal maps Logic */
	float time = (TIME * wave_movement_rate) * time_scale;
	vec3 n1 = texture(noise_texture_1, (UV * noise1_direction) + time).rgb * noise_texture_1_size;
	vec3 n2 = texture(noise_texture_2, (UV * noise2_direction) - time * 0.2).rgb * noise_texture_2_size;
	vec3 normal_blend = normal_blend_calculation(time, noise1_direction, noise2_direction, n1, n2);

	// Depth texture magic
	float depth = texture(DEPTH_TEXTURE, SCREEN_UV, 0.0).r;
  	vec3 ndc = vec3(SCREEN_UV * 2.0 - 1.0, depth);
	vec4 world = INV_VIEW_MATRIX * INV_PROJECTION_MATRIX * vec4(ndc, 1.0);
	float depth_texture_y = world.y / world.w;
	float vertex_y = (INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).y;
	float vertical_depth = vertex_y - depth_texture_y;

	// Changes the color of geometry behind it as the water gets deeper
	float depth_fade_blend = exp(-vertical_depth / water_depth);
	depth_fade_blend = clamp(depth_fade_blend, 0.0, 1.0);

	// Makes the water more transparent as it gets more shallow
	float alpha_blend = -vertical_depth * absorbance;
	alpha_blend = clamp(1.0 - exp(alpha_blend), 0.0, 1.0);

	float sum = (n1.r + n2.r) - 1.0;
	float z_depth = rim(texture(DEPTH_TEXTURE, SCREEN_UV).x);
	float z_pos = rim(FRAGCOORD.z);

	float diff = z_depth - z_pos;
	vec2 displacement = vec2(sum * 0.1);
	diff += displacement.x * 70.0;

	// Getting edge depth calc
	float foam_blend = clamp(1.0 - (vertical_depth / edge_scale), 0.0, 1.0);
	float foam_noise = texture(edge_noise_texture, SCREEN_UV * 1.0).r;
	foam_blend *= foam_noise;
	vec3 foam = foam_blend * edge_color;

	vec3 color_out = mix(deep_color, surface_color, depth_fade_blend);
	color_out = mix(edge_color, color_out, step(edge_scale, diff));

	float fin = 0.0;
	if (sum > 0.0 && sum < 0.4) fin = 0.1;
	if (sum > 0.4 && sum < 0.8) fin = 0.0;
	if (sum > 0.8) fin = 1.0;

	color_out = screen(color_out, foam);
	ALBEDO = brightness *  vec3(fin) + color_out;
	ALPHA = alpha_blend;
	ROUGHNESS = roughness;
	METALLIC = reflectivity;
	NORMAL_MAP = texture(normalmap, vec2(0,0)).rgb;
	EMISSION = emission;
	//SPECULAR = 10.0;


}