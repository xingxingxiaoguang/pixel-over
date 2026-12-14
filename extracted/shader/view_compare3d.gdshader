// NOTE: Shader automatically converted from Godot Engine 4.4.stable's StandardMaterial3D.

shader_type spatial;
render_mode blend_mix, depth_draw_always, cull_disabled, unshaded;

uniform vec4 albedo : source_color;
uniform sampler2D texture_albedo : source_color, filter_nearest, repeat_enable;

#include "include/blending_modes.gdshaderinc"

uniform bool compare = false;
uniform float position = 0.5;
uniform int left = 0;
uniform int right = 0;
//uniform vec2 canvas_size;
uniform sampler2D vp : source_color, filter_nearest, repeat_enable;
uniform sampler2D vp_normal_buffer : source_color, filter_nearest, repeat_enable;
uniform sampler2D vp_depth_buffer : source_color, filter_nearest, repeat_enable;

uniform bool clipping_mask = false;
uniform bool clipping_mask_invert = false;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_nearest;

uniform float min_depth = -10.0; // Match the min/max from your depth generator
uniform float max_depth = 10.0;
uniform float pixel_size = 0.03125;

void vertex() {

	// Billboard Mode: Enabled
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(
			MAIN_CAM_INV_VIEW_MATRIX[0],
			MAIN_CAM_INV_VIEW_MATRIX[1],
			MAIN_CAM_INV_VIEW_MATRIX[2],
			MODEL_MATRIX[3]);
	MODELVIEW_NORMAL_MATRIX = mat3(MODELVIEW_MATRIX);
}

void fragment() {
	vec2 uv = UV;
	vec4 albedo_tex = texture(texture_albedo, uv);
	vec4 color = albedo * albedo_tex;

	int buffer_mode = (compare && uv.x > position) ? right : left;

	if (clipping_mask){
		if (clipping_mask_invert){
			color.a = 1.0-color.a;
		}
		color.rgb = vec3(1.0);
	} else {
		switch (buffer_mode){
			case 0:
				color = texture(vp,uv);
				if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				vec4 screenColor = texture(SCREEN_TEXTURE, SCREEN_UV);
				color = apply_blending(color, screenColor);
				break;
			case 2:
				color = texture(vp_normal_buffer,uv);
				if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				break;
			case 3:
				color = texture(vp_depth_buffer,uv);
				if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				break;
		}
	}
	NORMAL = texture(vp_normal_buffer,uv).rgb;

	float linear_depth = texture(vp_depth_buffer, uv).r;
	linear_depth = linear_depth * (max_depth - min_depth) + min_depth;
	linear_depth *= pixel_size;
	vec4 clip_space = PROJECTION_MATRIX * vec4(0.0, 0.0, linear_depth, 1.0);
	float depth = (clip_space.z / clip_space.w) * 0.5 + 0.5;

	// Set the new depth
	DEPTH = depth;

	ALBEDO = color.rgb;
	ALPHA *= color.a;
}
