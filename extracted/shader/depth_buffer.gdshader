shader_type spatial;
render_mode unshaded, fog_disabled;

uniform sampler2D DEPTH_TEXTURE : source_color, hint_depth_texture;
#if CURRENT_RENDERER == RENDERER_FORWARD_PLUS
uniform sampler2D NORMAL_TEXTURE : source_color, hint_normal_roughness_texture;
#endif

uniform int mode = 0; // 0:depth, 1:normal
uniform float min_depth = 0.0;
uniform float max_depth = 0.0;

uniform bool normal_world = false;

//-1,1 to 0,1
vec3 rerange(vec3 a){
	return (a+vec3(1.0))*vec3(0.5);
}
//0,1 to -1,1
vec3 unrange(vec3 a){
	return (a*vec3(2.0))-vec3(1.0);
}

void vertex() {
	//POSITION.xyz = (MODEL_MATRIX * vec4(vec3(VERTEX.xy,-0.1), 1.0)).xyz;
}

float get_linear_depth(sampler2D depth_text, vec2 screen_uv, mat4 inv_proj){
	float depth = texture(depth_text, screen_uv).x;
	if (depth==1.0){
		return 0.0;
	}
	vec3 ndc = vec3(screen_uv * 2.0 - 1.0, depth);
	vec4 view = inv_proj * vec4(ndc, 1.0);
	view.xyz /= view.w;
	float linear_depth = view.z;
	linear_depth = (linear_depth-min_depth)*(1.0-0.0)/(max_depth-min_depth)+0.0;
	return clamp(linear_depth,0.0,1.0);
}

void fragment() {
	switch (mode) {
		case 0:
			ALBEDO.rgb=vec3(get_linear_depth(DEPTH_TEXTURE, SCREEN_UV,INV_PROJECTION_MATRIX));
			break;
		case 1:
			#if CURRENT_RENDERER == RENDERER_FORWARD_PLUS
			vec4 normal_rough = texture(NORMAL_TEXTURE, SCREEN_UV);
			vec3 normals_view_raw = normal_rough.xyz; // Normals in view space, in [0.0, 1.0] range
			vec3 normals_view_remapped = unrange(normals_view_raw); // Normals in view space, in [-1.0, 1.0] range
			vec3 normals_world = rerange((INV_VIEW_MATRIX * vec4(normals_view_remapped, 0.0)).xyz); // Normals in world space, [0.0,1.0] range
			float roughness = normal_rough.w;
			ALBEDO = normal_world?normals_world:normals_view_raw;
			//fix SRGB conversion
			ALBEDO = mix(pow((ALBEDO + vec3(0.055)) * (1.0 / (1.0 + 0.055)), vec3(2.4)), ALBEDO * (1.0 / 12.92), lessThan(ALBEDO, vec3(0.04045)));
			#else
			ALBEDO = vec3(0.5, 0.5, 1.0);
			#endif
			break;
	}
	//ALPHA=0.5;
	//ALPHA=ALBEDO.rgb==vec3(0.0)?0.0:1.0;
}