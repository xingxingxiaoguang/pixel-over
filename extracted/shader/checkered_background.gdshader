shader_type canvas_item;

#include "include/utils.gdshaderinc"

uniform vec4 color1:source_color = vec4(vec3(0.87),1.0);
uniform vec4 color2:source_color = vec4(1.0);

uniform vec2 size = vec2(8.0,8.0);

void fragment(){
	vec4 col = texture(TEXTURE,UV);
	vec2 pixel_size = SCREEN_PIXEL_SIZE;
	vec2 uv = SCREEN_UV/pixel_size;
	vec2 fixed_size = uv / size;
	vec3 col_checker = int(fposmod(fixed_size.x,2.0))==int(fposmod(fixed_size.y,2.0))?color1.rgb:color2.rgb;
	COLOR.rgb = mix(col_checker,col.rgb,col.a);
	COLOR.a = 1.0;
}