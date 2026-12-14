shader_type canvas_item;

#include "include/colors.gdshaderinc"
#include "include/textures_depth_ordered.gdshaderinc"

//uniform float local_contrast_amount:hint_range(0,1000.0) = 100.0;


void fragment() {
	vec4 c = get_depth_ordered_color(TEXTURE, UV, 1);
	c = apply_color_adjustment(c);
//	if (local_contrast_amount!=100.0){
//		vec3 hsv = rgb2hsv(c.rgb);
//	    float log_factor = log(hsv.z + 1.0);
//	    log_factor = exp(log_factor) - 1.0;
//	    hsv.z = log_factor;
//	    c.rgb = hsv2rgb(hsv);
//	}
//	c.rgb = Uncharted2ToneMapping(c.rgb);
	COLOR = c;
}