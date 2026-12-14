shader_type canvas_item;


uniform vec4 fill_color:source_color;

//lines

uniform bool enable_outline=true;
uniform vec4 outline_color:source_color;
uniform float outline_width: hint_range(0.0, 10.0,1.0)=1.0;
uniform bool crop=true;


int outline(vec4 color,vec2 ps,sampler2D text,vec2 uv){
	float a;
	int res = 0;
//	if (enable_mask && (mask_only_outline || !mask_only_inline)){
//		color.a=_mask(color);
//	}
	bool modified =false;
	vec2 text_size = vec2(textureSize(text, 0));
	if (color.a==0.0){
	for (float o=1.0;o<=outline_width;o+=1.0)
	{

		bool ok = false;
		for (int i=0;i<16;i++){
			float angle=PI/8.0*float(i);
			float outline = o;
			if (crop && i%4!=0 && o==1.0){
				outline = max(0,o-1.0);
			}
			vec2 new_uv = uv + vec2(cos(angle),sin(angle)) * -outline * ps;
			vec4 side_color = texture(text,new_uv);
			a = side_color.a;
			if (a!=0.0){
				ok = true;

			}
		}

		//apply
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

    vec4 color=texture(TEXTURE,UV);

		vec2 ps = TEXTURE_PIXEL_SIZE;
	bool outline_applied=false;
			//contour externe
		if (enable_outline){

			int res=outline(color,ps,TEXTURE,UV);
			if (res==1){
				color=outline_color;
				outline_applied=true;
			}
		}
	if (!outline_applied){
		color.rgb = fill_color.rgb;
	}



	COLOR=color;
}
