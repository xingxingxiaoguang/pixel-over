#include "utils.gdshaderinc"

//indexation
uniform bool enable_palette=false;
uniform sampler2D palette: source_color;
uniform int indexation_type=0;
uniform float indexation_tolerance: hint_range(0.0, 1.0) = 0.0;

//match
uniform int match_shift=0;

//dithering
uniform bool enable_dithering=false;
uniform float dithering_amount: hint_range(0.0, 100.0, 1.0) = 5.0;
uniform bool invert_dithering;
uniform bool center_dithering;
uniform sampler2D dithering_pattern;

vec4 apply_dithering(float dithering,vec4 final_color,vec4 secondary_color,float mindiff,float mindiff_secondary){
	bool apply_dithering = length(secondary_color.rgb)<length(final_color.rgb);

	if (invert_dithering){
		apply_dithering=!apply_dithering;
	}
	if (center_dithering){
		if (apply_dithering){
			dithering=(dithering-0.5)*2.0;
		}else{
			dithering=(-dithering+0.5)*2.0;
		}
		apply_dithering = true;
	}
	float dist = mindiff_secondary+mindiff>0.0?mindiff/(mindiff_secondary+mindiff):0.0;
	if (1.0-2.0*dist<=dithering*(dithering_amount)/100.0 && apply_dithering){
		return secondary_color;
	}
	return final_color;

}


vec4 _match_palettes(vec4 color, sampler2D current_palette, sampler2D match_palette){
	if (color.a>0.0){
		vec2 current_palette_size=vec2(textureSize(current_palette, 0));
		vec2 match_palette_size=vec2(textureSize(match_palette, 0));
		vec2 current_pixel_size = 1.0 / current_palette_size;
		vec2 match_pixel_size = 1.0 / match_palette_size;

		for (int i=0;i<int(min(current_palette_size.x,match_palette_size.x));i++){
			float current_pos = float(i)*current_pixel_size.x+current_pixel_size.x/2.0;
			vec4 acolorpalette=texture(current_palette,vec2(current_pos,0.0));
			if (acolorpalette.a>0.0){
				if (acolorpalette.rgb==color.rgb){
					float match_pos = float(i)*match_pixel_size.x+match_pixel_size.x/2.0;
					return texture(match_palette,vec2(fposmod(match_pos-float(match_shift)/match_palette_size.x,1.0),0.0));
				}
			}
		}
	}
	return color;
}


float _compute_distance(vec3 col1, vec3 col2) {
	float diff=0.0;
	switch (indexation_type){
//					case 1:
//						diff=distance(rgb_to_hsv(colornoa),rgb_to_hsv(colorpalette));
//						break;
//					case 2:
//						diff=distance(rgb_to_lab(colornoa),rgb_to_lab(colorpalette));
//						break;
			default:
				diff=distance(col1,col2);
				break;
		}
	return diff;
}

vec4 _palette(vec4 color, int xoffset,float dithering){
	if (color.a>0.0){
		float mindiff=10.0;
		float maxdiff_between_colors=0.0;
		float mindiff_secondary=10.0;
		vec3 colornoa=(color.rgb);
		vec2 palette_size=vec2(textureSize(palette, 0));
		vec2 pixel_size = 1.0 / palette_size;
		float final_pos = -1.0;
		float final_pos_secondary = -1.0;
		for (int i=0;i<int(palette_size.x);i++){
			float pos = float(i)*pixel_size.x+pixel_size.x/2.0;
			vec4 acolorpalette=texture(palette,vec2(pos,0.0));
			if (acolorpalette.a>0.0){
				vec3 colorpalette=(acolorpalette.rgb);

				float diff=_compute_distance(colornoa,colorpalette);


				if (diff<mindiff){
					if (final_pos>=0.0){
						mindiff_secondary = mindiff;
						final_pos_secondary=final_pos;
					}
					mindiff=diff;
					final_pos = pos;

				}else if (diff < mindiff_secondary){
					mindiff_secondary = diff;
					final_pos_secondary = pos;
				}
			}


		}
		vec4 secondary_color = texture(palette,vec2(final_pos_secondary+float(xoffset)*pixel_size.x,0.0));
		vec4 final_color = texture(palette,vec2(final_pos+float(xoffset)*pixel_size.x,0.0));

		if (enable_dithering){
			color=apply_dithering(dithering,final_color,secondary_color,mindiff,mindiff_secondary);

		}else{
			color=final_color;
		}

	}

	return color;
}

vec4 apply_palette(vec4 color,sampler2D text,vec2 uv, vec2 old_uv){
	vec2 text_size = vec2(textureSize(text, 0));
	vec2 pixel_pos = text_size*uv;
	//ditheting
	float dithering = 0.0;
	if (enable_dithering) {
		vec2 dith_size = vec2(textureSize(dithering_pattern, 0));
		vec2 dith_pos = old_uv*text_size;
		dith_pos.x = fmod(dith_pos.x,dith_size.x);
		dith_pos.y = fmod(dith_pos.y,dith_size.y);
		vec3 dith_col = (texture(dithering_pattern,dith_pos/dith_size).rgb);
		dithering = (dith_col.r+dith_col.g+dith_col.b)/3.0;

	}
	//indexation
	if (enable_palette){
		if (indexation_tolerance==0.0){
			color.rgb=_palette(color,0,dithering).rgb;
		}else{
			vec3 col = _palette(color,0,dithering).rgb;
			float dist = _compute_distance(color.rgb,col);
		}
	}
	return color;
}