shader_type canvas_item;

#include "include/utils.gdshaderinc"

uniform vec4 color1:source_color;
uniform vec4 color2:source_color;
uniform vec2 size = vec2(16.0,16.0);
uniform bool fit_zoom = true;
uniform float zoom_value = 1.0;
uniform vec2 origin = vec2(0,0);

void fragment(){
	vec2 origin_fixed = origin*zoom_value;
	//origin_fixed.y=float(size.y)-origin_fixed.y;
	vec2 pixel_size = TEXTURE_PIXEL_SIZE;
	vec2 uv = UV/pixel_size;
	vec2 pos = uv-origin_fixed;
	vec2 fixed_size = pos / size;
	if (fit_zoom){
		fixed_size /= zoom_value;
	}
	fixed_size=ceil(fixed_size);
	vec4 col=(fposmod(fixed_size.x,2.0)==fposmod(fixed_size.y,2.0))?color1:color2;
	COLOR = col;
}