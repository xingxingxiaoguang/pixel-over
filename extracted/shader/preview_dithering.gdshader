shader_type canvas_item;

#include "include/utils.gdshaderinc"

uniform float amount=0.75;
uniform bool centered=true;
uniform bool inverted=true;

void fragment(){
	vec3 col = texture(TEXTURE,UV).rgb;
	vec2 p = TEXTURE_PIXEL_SIZE;
	float v = (col.r+col.g+col.b)/3.0;
//	if (inverted){
//		v=1.0-v;
//	}
	if (centered){
		v=(v-0.5)*2.0;
	}
	float uvx = UV.x;

	float mindiff=uvx-fmod(uvx,p.x)+p.x;
	float maxdiff=1.0-mindiff;
	float dist = mindiff+maxdiff>0.0?((inverted?mindiff:maxdiff)/(mindiff+maxdiff)):0.0;
	if (1.0-2.0*dist<=v*amount){
		COLOR.rgb = inverted?vec3(1.0):vec3(0.0);
	}else{
		COLOR.rgb = inverted?vec3(0.0):vec3(1.0);
	}
	COLOR.a = 1.0;
}