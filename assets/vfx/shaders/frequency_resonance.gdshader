shader_type spatial;
render_mode
	blend_mix,
	depth_draw_opaque,
	cull_back,
	diffuse_burley,
	specular_schlick_ggx;

/* Appearence Parameters */
uniform vec4 wave_color : source_color;
uniform sampler2D shader_texture :
	source_color,
	filter_linear_mipmap,
	repeat_enable;
	
uniform float effect_roughness : hint_range(0,1);
uniform vec3 uv_scale;
uniform vec3 uv_offset;
uniform float frequency = 0.0;
uniform float amplitude = 0.1;
uniform bool vibrate = false;
/* End Appearence Parameters */

void vertex() {
	if(vibrate){
		UV = UV * uv_scale.xy + uv_offset.xy * (TIME*frequency);
		vec4 albedo_tex = textureLod(shader_texture, UV, 0);
		VERTEX += NORMAL * albedo_tex.r * amplitude;
	}
}

void fragment() {
	vec2 base_uv = UV;
	vec4 shader_tex = texture(shader_texture, base_uv);
	ALBEDO = wave_color.rgb * shader_tex.rgb;
	ROUGHNESS = effect_roughness;
}
