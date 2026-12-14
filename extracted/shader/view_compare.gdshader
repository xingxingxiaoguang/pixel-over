shader_type canvas_item;

#include "include/blending_modes.gdshaderinc"
#include "include/textures_depth_ordered.gdshaderinc"
#include "include/utils.gdshaderinc"

uniform float opacity = 1.0;

uniform bool compare = false;
uniform float position = 0.5;
uniform int left = 0;
uniform int right = 0;
//uniform vec2 canvas_size;
uniform sampler2D vp;
uniform sampler2D vp_normal_buffer;
uniform sampler2D vp_depth_buffer;

uniform bool clipping_mask;
uniform bool clipping_mask_invert;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_nearest;
uniform bool is_disabled;

vec4 fix_edge_color(vec4 color, int mode, int view){

	switch (view) {
		case 3:
			color.a = is_color_equal(color.rgb,vec3(0.0))?0.0:color.a;
			break;
		case 2:
			color.a = is_color_equal(color.rgb,vec3(0.212))?0.0:color.a;
			break;
	}


	return color;
}

void fragment(){
	vec2 uv = UV;
	float pos = position ;//*  canvas_size.x/float(textureSize(TEXTURE,0).x);
	vec4 color = texture(TEXTURE,UV);
	int check=left;
	if (compare) {
		//uv.y = 1.0 - uv.y;

		if (uv.x>pos){
			check=right;
		}


	}

	if (clipping_mask){
		if (clipping_mask_invert){
			color.a = 1.0-color.a;
		}
		color.rgb = vec3(1.0);
	} else {
		switch (check){
			case 0:
				color = get_depth_ordered_color(vp,uv, check);
				color.a *= opacity;
				vec4 screenColor = texture(SCREEN_TEXTURE, SCREEN_UV);
				color = apply_blending(color, screenColor);
				break;
			case 2:
				if (is_disabled){
					color = get_depth_ordered_color(vp_normal_buffer,uv, check);
				} else {
					color = texture(vp_normal_buffer,uv);
				}
				if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				break;
			case 3:
				if (is_disabled){
					color = get_depth_ordered_color(vp_depth_buffer,uv, check);
				} else {
					color = texture(vp_depth_buffer,uv);
				}
				if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				break;
			default:
				if (is_disabled){
					color = get_depth_ordered_color(vp,uv, check);
				}
				else if (color.a>0.0){
					color.rgb/=color.a; //fix darker transparent
				}
				color.a *= opacity;
				vec4 screenColor = texture(SCREEN_TEXTURE, SCREEN_UV);
				color = apply_blending(color, screenColor);
				break;
		}
	}
	if (is_disabled) {
		color = fix_edge_color(color, check, check);
	}
	COLOR = color;
}