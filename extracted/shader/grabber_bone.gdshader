shader_type canvas_item;

#include "include/utils.gdshaderinc"
#include "include/geometry.gdshaderinc"
#include "include/grabber_utils.gdshaderinc"

uniform float pos_arrow:hint_range(0,1)=0.1;
uniform float corner_radius:hint_range(0,0.999)=0.1;

void vertex() {
	v_vertex_color = COLOR;
	screen_matrix = SCREEN_MATRIX;
	model_matrix = MODEL_MATRIX;
	canvas_matrix = CANVAS_MATRIX;
}

vec4 get_grabber(vec2 uv, bool with_shadow) {
	//	uv.x = pow(uv.x,0.5);
	if (uv.x>pos_arrow && pos_arrow<0.5){
		uv.x=(uv.x-pos_arrow)/(1.0-pos_arrow)*0.5+0.5;
	}
	if (uv.x<pos_arrow){
		uv.x=uv.x/pos_arrow*0.5;
	}
	if (uv.x>pos_arrow && pos_arrow>=0.5){
		uv.x=(uv.x-pos_arrow)/(1.0-pos_arrow)*0.5+0.5;
	}

	uv.y*=2.0;
	uv.y-=0.5;
	vec2 new_uv = rotate(uv,vec2(0.5),3.1416/4.0);
	vec4 circle2 = color_accent*(1.0-square_rounded(new_uv, 0.6*time,corner_radius,false));
	vec4 circle1 = color*(1.0-square_rounded(new_uv, 0.708,0.9,false));
	vec4 circle_shadow = color_shadow*(1.0-square_rounded(new_uv, 0.708+0.108,corner_radius,true));
	vec4 res = mix(circle1,circle2,circle2.a);
	if (with_shadow) {
		res = mix(circle_shadow,res,res.a);
	}

	return v_vertex_color * res;
}

int outline(vec2 uv, vec2 sps, vec2 ps){
	float a;
	int res = 0;
	bool modified =false;
	vec4 grabber_color = get_grabber(uv, false);
	if (grabber_color.a==0.0){
	for (float o=1.0;o<=line_width;o+=1.0)
	{

		bool ok = false;
		for (int i=0;i<16;i++){
			float angle=PI/8.0*float(i);
			float outline = o;
			if (i%4!=0 && o==1.0){
				outline = max(0,o-1.0);
			}
			vec2 new_uv = uv_to_screen_uv(uv, ps) + vec2(cos(angle),sin(angle)) * -outline * sps;
			vec4 side_color = get_grabber(screen_uv_to_uv(new_uv, ps), false);
			a = side_color.a;
			if (a!=0.0){
				ok = true;
			}
		}

		if (ok){
			res = 1;
			modified = true;
		}
	}
	}
	if (!modified){
		res = 0;
	}
	return res;
}


void fragment(){
	int o = outline(UV, SCREEN_PIXEL_SIZE, 1.0/rect_size);
	if (selected && o == 1) {
		COLOR = color_outline;
	} else {
		COLOR = get_grabber(UV, true);
	}
}