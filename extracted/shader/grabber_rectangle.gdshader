shader_type canvas_item;

#include "include/grabber_utils.gdshaderinc"

uniform float width_scale=1.0;
uniform float ratio=1.0;
uniform float corner_radius:hint_range(0,0.999)=0.4;

void vertex() {
	v_vertex_color = COLOR;
}

float square_rounded(vec2 uv, float width, float radius, bool r, bool shadow){
	if (r){
		if (ratio>1.0){
			if (uv.x<0.5){
				uv.x*=ratio;
				uv.x=min(uv.x,0.5);
			}else if (uv.x>0.5){
				uv.x=(1.0-uv.x)*ratio;
				uv.x=1.0-uv.x;
				uv.x=max(uv.x,0.5);
			}

		}
		if (ratio<1.0){
			if (uv.y<0.5){
				uv.y*=1.0/ratio;
				uv.y=min(uv.y,0.5);
			}else if (uv.y>0.5){
				uv.y=(1.0-uv.y)*1.0/ratio;
				uv.y=1.0-uv.y;
				uv.y=max(uv.y,0.5);
			}

		}
	}
	uv = uv * 2.0 - 1.0;
	uv.x*=width_scale;
	//uv.x*=r;
	radius *= width; // make radius go from 0-1 instead of 0-width
	vec2 abs_uv = abs(uv.xy) - radius;
	vec2 dist = vec2(max(abs_uv.xy, 0.0));
	float square = step(width - radius, length(dist));
	if (shadow){
		square=length(dist)<(width-radius)? length(dist)/(width-radius) : 1.0 ;
		square=clamp(square,0.0,1.0);
	}
	return square;
}


void fragment(){
	vec4 circle2 = color_accent*(1.0-square_rounded(UV, (0.3125*time)*scale*2.0, corner_radius, true, false));
	vec4 circle1 = color*(1.0-square_rounded(UV, (0.1875+0.25*time)*scale*2.0, corner_radius, true, false));
	vec4 circle_shadow = color_shadow*(1.0-square_rounded(UV, (0.3125+0.3125*time)*scale*2.0, corner_radius, true, true));
	COLOR = v_vertex_color * mix(circle_shadow,mix(circle1,circle2,circle2.a),circle1.a);
}