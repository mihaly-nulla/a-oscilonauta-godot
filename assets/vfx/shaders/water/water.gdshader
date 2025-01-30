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
/********************************************************/
/*
	Autor: Thiago Cândido Rocha
	Define opções de customização associadas ao efeito de espuma da água
*/
group_uniforms edge;
uniform vec3 edge_color : source_color;
uniform float edge_scale = 0.25;
uniform float near : hint_range(0.0, 100.0) = 0.1;
uniform float far : hint_range(0.0, 4000.0) = 100.0;
/********************************************************/
/*
	Autor: Thiago Cândido Rocha
	Define opções associadas ao movimento da água
*/
group_uniforms wave_movement;
uniform float wave1_direction_x : hint_range(-10.0, 10.0, 1.0) = 2.0;
uniform float wave1_direction_y : hint_range(-10.0, 10.0, 1.0) = 0.0;
uniform float wave2_direction_x : hint_range(-10.0, 10.0, 1.0) = 0.0;
uniform float wave2_direction_y : hint_range(-10.0, 10.0, 1.0) = 1.0;
uniform float time_scale : hint_range(0.0, 0.2, 0.0005) = 0.025;
uniform float wave_movement_rate : hint_range(0.0, 5.0, 0.005) = 0.0;
uniform float noise_frequency : hint_range(0.0, 1000.0, 5.0) = 1.0;
uniform float noise_amplitude : hint_range(0.0, 10.0) = 0.15;
uniform float horizontal_frequency = 0.0;
uniform float vertical_frequency = 0.0;
uniform float spin = 0.0;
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

void vertex() {
	float time = -TIME * time_scale;
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	height = texture(normalmap, world_position.xz / noise_frequency + TIME * time_scale).r;
	VERTEX.y += height * noise_amplitude;
	//VERTEX += NORMAL * noise_amplitude * texture(noise_texture_1,vec2(UV.x * horizontal_frequency + spin * (time /2.0), (UV.y * vertical_frequency) + time)).r;;
}
void fragment() {
	/* Normal maps Logic */
	float time = (TIME * wave_movement_rate) * time_scale;
	vec2 wave1_direction = vec2(wave1_direction_x,wave1_direction_y);
	vec2 wave2_direction = vec2(wave2_direction_x, wave2_direction_y);
	vec3 n1 = texture(noise_texture_1, (UV * wave1_direction) + time).rgb * noise_texture_1_size;
	vec3 n2 = texture(noise_texture_2, (UV * wave2_direction) - time * 0.2).rgb * noise_texture_2_size;
	vec3 normal_blend = normal_blend_calculation(time, wave1_direction, wave2_direction, n1, n2);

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

	/* Surface foam logic */
	float sum = (n1.r + n2.r) - 1.0;
	float z_depth = rim(texture(DEPTH_TEXTURE, SCREEN_UV).x);
	float z_pos = rim(FRAGCOORD.z);
	float diff = z_depth - z_pos;
	vec2 displacement = vec2(sum * 0.1);
	diff += displacement.x * 70.0;

	vec4 alpha = texture(SCREEN_TEXTURE, SCREEN_UV + displacement);
	float fin = 0.0;
	if (sum > 0.0 && sum < 0.4) fin = 0.1;
	if (sum > 0.4 && sum < 0.8) fin = 0.0;
	if (sum > 0.8) fin = 1.0;

	float foam_blend = clamp(1.0 - (vertical_depth / edge_scale), 0.0, 1.0);
	vec3 foam = foam_blend * edge_color;

	// Mix them all together
	vec3 color_out = mix(deep_color, surface_color, depth_fade_blend);
	color_out = mix(edge_color, color_out, step(edge_scale, diff));
	//color_out = screen(color_out, foam);

	// Normal maps
	ALBEDO = brightness * (vec3(fin) + color_out);
	ALPHA = alpha_blend;
	ROUGHNESS = roughness;
	METALLIC = reflectivity;
	NORMAL_MAP = texture(normalmap, vec2(0,0)).rgb;
	EMISSION = emission;
	//SPECULAR = 10.0;
}
