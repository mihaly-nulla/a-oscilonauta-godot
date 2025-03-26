shader_type spatial;
uniform float opacity : hint_range(0.0, 1.0) = 1.0;
uniform sampler2D albedo_tex:source_color;
uniform vec4 albedo_color : source_color;
uniform bool use_color = false;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	if(!use_color){
		ALBEDO = texture(albedo_tex, UV).rgb;
	} else {
		ALBEDO = albedo_color.rgb;
	}
	ALPHA = opacity;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
