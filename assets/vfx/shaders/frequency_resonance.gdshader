shader_type spatial;
render_mode
	blend_mix,
	depth_draw_opaque,
	cull_back,
	diffuse_burley,
	specular_schlick_ggx;

/* Appearence Parameters */
uniform sampler2D albedo_texture : filter_linear_mipmap,repeat_enable;
uniform vec4 albedo : source_color;
uniform sampler2D texture_albedo :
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
		vec4 albedo_tex = textureLod(texture_albedo, UV, 0);
		VERTEX += NORMAL * albedo_tex.r * amplitude;
	}
}

void fragment() {
	vec2 base_uv = UV;
	vec4 albedo_tex = texture(texture_albedo, base_uv);
	ALBEDO = albedo_tex.rgb * albedo.rgb;
	ROUGHNESS = effect_roughness;
}
