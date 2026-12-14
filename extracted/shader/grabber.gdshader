shader_type canvas_item;

#include "include/utils.gdshaderinc"
#include "include/geometry.gdshaderinc"
#include "include/grabber_utils.gdshaderinc"


void vertex() {
	v_vertex_color = COLOR;
	screen_matrix = SCREEN_MATRIX;
	model_matrix = MODEL_MATRIX;
	canvas_matrix = CANVAS_MATRIX;
}

vec4 get_grabber(vec2 uv, bool with_shadow) {
	float t = time;
	if (time>1.0){
		t=2.0-t;
	}
	vec4 circle2 = color_accent*(1.0-circle(uv, (0.3125*t)*scale,false));
	t = min(1.0,time);
	vec4 circle1 = color*(1.0-circle(uv, (0.1875+0.25*t)*scale,false));
	vec4 res = mix(circle1,circle2,circle2.a);
	if (with_shadow) {
		vec4 circle_shadow = color_shadow*(1.0-circle(uv, (0.3125+0.3125*t)*scale,true));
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