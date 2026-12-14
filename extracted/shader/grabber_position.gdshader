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
	vec4 line2 = color_accent* square(uv,0.125*time*scale,vec2(0.15*time,1.0),false);
	if (time==0.0){
		line2.a=0.0;
	}
	vec4 square2 = mix(line2,color_accent* square(uv,0.125*time*scale,vec2(1.0,0.15*time),false),1.0-line2.a);

	vec4 line = color* square(uv,(0.125+0.125*time)*scale,vec2((0.15+0.1*time),1.0),false);
	vec4 s = mix(line,color* square(uv,(0.125+0.125*time)*scale,vec2(1.0,(0.15+0.1*time)),false),1.0-line.a);

	vec4 res = mix(s,square2,square2.a);

	if (with_shadow) {

		vec4 line_shadow = color_shadow* square(uv,(0.125+0.15+0.125*time)*scale,vec2((0.15+0.10+0.075*time),1.0),true);
		vec4 line2_shadow = color_shadow* square(uv,(0.125+0.15+0.125*time)*scale,vec2(1.0,(0.15+0.10+0.075*time)), true);
		vec4 s_shadow = mix(line_shadow,line2_shadow,line_shadow.a>line2_shadow.a?0.0:1.0);

		res = mix(s_shadow,res,res.a);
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